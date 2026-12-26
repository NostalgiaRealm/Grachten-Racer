/* GENERATED: output of Ghidra 12.1.4's decompiler for SoftDrv.dll, not hand-written source and not compilable as is.
   Function names come from scripts/names/ (ours, see functions.tsv); variable names and types are the decompiler's.
   Check a detail against disassembly.asm before relying on it. */

// 0x10001080 DDraw_Shutdown

void DDraw_Shutdown(int param_1)

{
  if (DAT_102bc9e8 == (int *)0x0) goto LAB_100010de;
  if ((*(byte *)(param_1 + 0x864 + *(int *)(param_1 + 0x1458) * 0x18) & 0x40) == 0) {
    if (DAT_102bc9e4 != (int *)0x0) {
      (**(code **)(*DAT_102bc9e4 + 8))(DAT_102bc9e4);
      goto LAB_100010b2;
    }
  }
  else {
LAB_100010b2:
    DAT_102bc9e4 = (int *)0x0;
  }
  if (DAT_102bc9f0 != (int *)0x0) {
    (**(code **)(*DAT_102bc9f0 + 8))(DAT_102bc9f0);
    DAT_102bc9f0 = (int *)0x0;
  }
  (**(code **)(*DAT_102bc9e8 + 8))(DAT_102bc9e8);
  DAT_102bc9e8 = (int *)0x0;
LAB_100010de:
  FreeLibrary(DAT_102bc9ec);
  return;
}



// 0x100010f0 DDraw_RestoreAll

undefined4 DDraw_RestoreAll(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = (**(code **)(*DAT_102bc9e8 + 0x50))(DAT_102bc9e8,DAT_10067938,0x11);
  if (iVar1 != 0) {
    uVar2 = DDraw_ErrorText(iVar1);
    Debug_Print(s_Error_During_SetCooperativeLevel_1002c0c0,uVar2);
    return 0;
  }
  iVar1 = (**(code **)(*DAT_102bc9e8 + 0x54))
                    (DAT_102bc9e8,DAT_1006792c,DAT_10067928,DAT_1002f920,0,0);
  if (iVar1 != 0) {
    uVar2 = DDraw_ErrorText(iVar1);
    Debug_Print(s_Error_During_SetDisplayMode___in_1002c08c,uVar2);
    return 0;
  }
  iVar1 = (**(code **)(*DAT_102bc9e8 + 100))(DAT_102bc9e8);
  if (iVar1 != 0) {
    uVar2 = DDraw_ErrorText(iVar1);
    Debug_Print(s_Error_During_RestoreAllSurfaces__1002c054,uVar2);
  }
  return 0;
}



// 0x10001190 sub_10001190

void sub_10001190(undefined4 param_1)

{
  DAT_10067938 = param_1;
  return;
}



// 0x100011a0 LockDDrawBackBuffer

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 LockDDrawBackBuffer(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *unaff_retaddr;
  int local_7c;
  int local_78;
  undefined4 local_74;
  undefined4 local_70;
  undefined4 uStack_60;
  int iStack_4;
  
  if (DAT_1002c030 == 0) {
    return 1;
  }
  local_7c = 0x7c;
  local_78 = 6;
  local_74 = 0;
  local_70 = 0;
  (**(code **)(*DAT_102bc9e4 + 0x58))(DAT_102bc9e4,&local_7c);
  if (((int)unaff_retaddr[2] <= local_78) && ((int)unaff_retaddr[3] <= local_7c)) {
    while( true ) {
      while( true ) {
        iVar1 = (**(code **)(*DAT_102bc9e4 + 100))(DAT_102bc9e4,unaff_retaddr,&stack0xffffff7c,0,0);
        if (iVar1 == 0) {
          *(undefined4 *)(iStack_4 + 4) = uStack_60;
          *(undefined4 *)(iStack_4 + 0x10) = local_74;
          _DAT_10067948 = 1;
          return 1;
        }
        if (iVar1 != -0x7789fe3e) break;
        iVar1 = DDraw_RestoreAll();
        if (iVar1 != 0) {
          Debug_Print(s_Error_During_Lock___in_LockDDraw_1002c1f0);
          uVar2 = DDraw_ErrorText(iVar1);
          Debug_Print(s_DirectDraw_Surfaces_were_lost_an_1002c1b0,uVar2);
          return 0;
        }
        SleepEx(5,0);
      }
      if (iVar1 != -0x7789fde4) break;
      SleepEx(5,0);
    }
    uVar2 = DDraw_ErrorText(iVar1);
    Debug_Print(s_Error_During_Lock___in_LockDDraw_1002c17c,uVar2);
    return 0;
  }
  Debug_Print(s_ERROR__World_render_rect_passed_b_1002c128);
  Debug_Print(s_WorldRect___d___d___d___d_1002c10c,*unaff_retaddr,unaff_retaddr[1],unaff_retaddr[2]
               ,unaff_retaddr[3]);
  Debug_Print(s_Surface___d___d_1002c0f8,local_78,local_7c);
  return 0;
}



// 0x10001310 UnlockDDrawBackBuffer

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 UnlockDDrawBackBuffer(void)

{
  int iVar1;
  undefined4 uVar2;
  
  if (DAT_1002c030 != 0) {
    while (iVar1 = (**(code **)(*DAT_102bc9e4 + 0x80))(DAT_102bc9e4,0), iVar1 != 0) {
      if (iVar1 == -0x7789fe3e) {
        iVar1 = DDraw_RestoreAll();
        if (iVar1 != 0) {
          Debug_Print(s_Error_During_Unlock___in_UnlockD_1002c25c);
          uVar2 = DDraw_ErrorText(iVar1);
          Debug_Print(s_DirectDraw_Surfaces_were_lost_an_1002c1b0,uVar2);
          return 0;
        }
        SleepEx(5,0);
      }
      else {
        if (iVar1 != -0x7789fde4) {
          uVar2 = DDraw_ErrorText(iVar1);
          Debug_Print(s_Error_During_Unlock___in_UnlockD_1002c224,uVar2);
          return 0;
        }
        SleepEx(5,0);
      }
    }
    _DAT_10067948 = 0;
  }
  return 1;
}



// 0x100013b0 RefreshDDraw

undefined4 RefreshDDraw(void)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  undefined4 local_70;
  int iStack_8;
  
  if (DAT_1002c030 != 0) {
    local_74 = 0;
    local_7c = 0x7c;
    local_70 = 0;
    local_78 = 6;
    (**(code **)(*DAT_102bc9e4 + 0x58))(DAT_102bc9e4,&local_7c);
    local_7c = 0;
    local_78 = 0;
    (**(code **)(*DAT_102bc9f0 + 0x58))(DAT_102bc9f0,&stack0xffffff7c);
    uVar1 = *(uint *)(iStack_8 + 0x10);
    if (((uVar1 & 2) == 0) || ((uVar1 & 0x10) == 0)) {
      if ((uVar1 & 0x40) == 0) {
        if ((uVar1 & 0x200) == 0) {
          while (iVar2 = (**(code **)(*DAT_102bc9f0 + 0x14))(DAT_102bc9f0,0,DAT_102bc9e4,0,0,0),
                iVar2 != 0) {
            if (iVar2 == -0x7789fe3e) {
              iVar2 = DDraw_RestoreAll();
              if (iVar2 != 0) {
                pcVar4 = s_Error_During_Blt___in_RefreshDDr_1002c2c0;
                goto LAB_100015df;
              }
              SleepEx(5,0);
            }
            else {
              if (iVar2 != -0x7789fde4) {
                uVar3 = DDraw_ErrorText(iVar2);
                Debug_Print(s_Error_During_Blt___in_RefreshDDr_1002c294,uVar3);
                return 0;
              }
              SleepEx(5,0);
            }
          }
        }
        else {
          while (iVar2 = (**(code **)(*DAT_102bc9f0 + 0x14))(DAT_102bc9f0,0,DAT_102bc9e4,0,0,0),
                iVar2 != 0) {
            if (iVar2 == -0x7789fe3e) {
              iVar2 = DDraw_RestoreAll();
              if (iVar2 != 0) {
                pcVar4 = s_Error_During_StretchMode_Blt___i_1002c324;
                goto LAB_100015df;
              }
              SleepEx(5,0);
            }
            else {
              if (iVar2 != -0x7789fde4) {
                uVar3 = DDraw_ErrorText(iVar2);
                Debug_Print(s_Error_During_StretchMode_Blt___i_1002c2ec,uVar3);
                return 0;
              }
              SleepEx(5,0);
            }
          }
        }
      }
      else {
        while (iVar2 = (**(code **)(*DAT_102bc9f0 + 0x2c))(DAT_102bc9f0,DAT_102bc9e4,8), iVar2 != 0)
        {
          if (iVar2 == -0x7789fe3e) {
            iVar2 = DDraw_RestoreAll();
            if (iVar2 != 0) {
              pcVar4 = s_Error_During_Flip___in_RefreshDD_1002c388;
              goto LAB_100015df;
            }
            SleepEx(5,0);
          }
          else {
            if (iVar2 != -0x7789fde4) {
              uVar3 = DDraw_ErrorText(iVar2);
              Debug_Print(s_Error_During_Flip___in_RefreshDD_1002c35c,uVar3);
              return 0;
            }
            SleepEx(5,0);
          }
        }
      }
    }
    else {
      while (iVar2 = (**(code **)(*DAT_102bc9f0 + 0x1c))(DAT_102bc9f0,0,0,DAT_102bc9e4,0,0),
            iVar2 != 0) {
        if (iVar2 == -0x7789fe3e) {
          iVar2 = DDraw_RestoreAll();
          if (iVar2 != 0) {
            pcVar4 = s_Error_During_BltFast___in_Refres_1002c3e4;
LAB_100015df:
            Debug_Print(pcVar4);
            uVar3 = DDraw_ErrorText(iVar2);
            Debug_Print(s_DirectDraw_Surfaces_were_lost_an_1002c1b0,uVar3);
            return 0;
          }
          SleepEx(5,0);
        }
        else {
          if (iVar2 != -0x7789fde4) {
            uVar3 = DDraw_ErrorText(iVar2);
            Debug_Print(s_Error_During_BltFast___in_Refres_1002c3b4,uVar3);
            return 0;
          }
          SleepEx(5,0);
        }
      }
    }
  }
  return 1;
}



// 0x10001630 sub_10001630

undefined4 sub_10001630(int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  undefined4 *puVar4;
  int *piStack_b4;
  uint uStack_b0;
  uint uStack_ac;
  uint uStack_a8;
  uint auStack_a4 [2];
  undefined4 uStack_84;
  
  iVar1 = param_2 + param_1 * 0x18;
  if ((*(uint *)(param_2 + 0x860 + param_1 * 0x18) & 0x200) == 0) {
    uStack_a8 = *(undefined4 *)(iVar1 + 0x868);
    auStack_a4[1] = 0;
    auStack_a4[0] = 0;
    uStack_ac = *(uint *)(param_2 + (param_1 * 3 + 0x10b) * 8);
    uStack_b0 = *(uint *)(iVar1 + 0x854);
    piStack_b4 = DAT_102bc9e8;
    iVar2 = (**(code **)(*DAT_102bc9e8 + 0x54))();
  }
  else {
    uStack_b0 = *(uint *)(iVar1 + 0x854);
    if ((uStack_b0 < 0x281) &&
       ((uStack_b0 != 0x280 || (*(uint *)(param_2 + (param_1 * 3 + 0x10b) * 8) < 0x1e1)))) {
      uStack_a8 = *(undefined4 *)(iVar1 + 0x868);
      auStack_a4[1] = 0;
      auStack_a4[0] = 0;
      uStack_ac = 0x1e0;
      uStack_b0 = 0x280;
      piStack_b4 = DAT_102bc9e8;
      iVar2 = (**(code **)(*DAT_102bc9e8 + 0x54))();
      *(uint *)(iVar1 + 0x864) = *(uint *)(iVar1 + 0x864) | 0x200;
    }
    else {
      uStack_a8 = *(undefined4 *)(iVar1 + 0x868);
      auStack_a4[1] = 0;
      auStack_a4[0] = 0;
      uStack_ac = *(uint *)(param_2 + (param_1 * 3 + 0x10b) * 8);
      piStack_b4 = DAT_102bc9e8;
      iVar2 = (**(code **)(*DAT_102bc9e8 + 0x54))();
      *(uint *)(iVar1 + 0x864) = *(uint *)(iVar1 + 0x864) | 0x200;
    }
  }
  if (iVar2 != 0) {
    return 0;
  }
  DAT_10067928 = *(undefined4 *)(param_2 + (param_1 * 3 + 0x10b) * 8);
  DAT_1006792c = *(undefined4 *)(iVar1 + 0x854);
  DAT_1002f920 = *(undefined4 *)(iVar1 + 0x868);
  if ((*(uint *)(iVar1 + 0x860) & 0x400) == 0) {
    puVar4 = (undefined4 *)&stack0xffffff6c;
    for (iVar2 = 0x1f; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar4 = 0;
      puVar4 = puVar4 + 1;
    }
    iVar2 = (**(code **)(*DAT_102bc9e8 + 0x18))(DAT_102bc9e8,&stack0xffffff6c,&DAT_102bc9f0,0);
    if (iVar2 == 0) {
      puVar4 = (undefined4 *)&stack0xffffff6c;
      for (iVar2 = 0x1f; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = 0;
        puVar4 = puVar4 + 1;
      }
      iVar2 = (**(code **)(*DAT_102bc9e8 + 0x18))(DAT_102bc9e8,&stack0xffffff6c,&DAT_102bc9e4,0);
      if (iVar2 == 0) {
        (**(code **)(*DAT_102bc9e4 + 0x58))(DAT_102bc9e4,&stack0xffffff6c);
        uStack_ac = 0;
        *(undefined4 *)(iVar1 + 0x85c) = 0;
        uStack_a8 = 0;
        auStack_a4[0] = 0;
        auStack_a4[1] = 0;
        (**(code **)(*DAT_102bc9f0 + 0x38))(DAT_102bc9f0,&uStack_ac);
        if ((auStack_a4[0] & 0x4000) != 0) {
          auStack_a4[0] = 0;
          auStack_a4[1] = 0;
          (**(code **)(*DAT_102bc9e4 + 0x38))(DAT_102bc9e4,auStack_a4);
          if ((auStack_a4[0] & 0x4000) != 0) {
            uVar3 = *(uint *)(iVar1 + 0x864);
            *(uint *)(iVar1 + 0x864) = uVar3 | 2;
            if ((*(uint *)(iVar1 + 0x860) & 0x200) == 0) {
              uVar3 = uVar3 | 0x12;
              goto LAB_100019df;
            }
          }
        }
      }
    }
    else if (((*(uint *)(iVar1 + 0x864) & 2) == 0) && ((*(uint *)(iVar1 + 0x864) & 0x200) == 0)) {
      if (DAT_102bc9e4 != (int *)0x0) {
        (**(code **)(*DAT_102bc9e4 + 8))(DAT_102bc9e4);
      }
      if (DAT_102bc9f0 != (int *)0x0) {
        (**(code **)(*DAT_102bc9f0 + 8))(DAT_102bc9f0);
      }
      puVar4 = (undefined4 *)&stack0xffffff6c;
      for (iVar2 = 0x1f; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = 0;
        puVar4 = puVar4 + 1;
      }
      iVar2 = (**(code **)(*DAT_102bc9e8 + 0x18))(DAT_102bc9e8,&stack0xffffff6c,&DAT_102bc9f0,0);
      if (iVar2 == 0) {
        puVar4 = (undefined4 *)&stack0xffffff6c;
        for (iVar2 = 0x1f; iVar2 != 0; iVar2 = iVar2 + -1) {
          *puVar4 = 0;
          puVar4 = puVar4 + 1;
        }
        iVar2 = (**(code **)(*DAT_102bc9e8 + 0x18))(DAT_102bc9e8,&stack0xffffff6c,&DAT_102bc9e4,0);
        if (iVar2 == 0) {
          (**(code **)(*DAT_102bc9e4 + 0x58))(DAT_102bc9e4,&stack0xffffff6c);
          *(undefined4 *)(iVar1 + 0x85c) = uStack_84;
          uVar3 = *(uint *)(iVar1 + 0x864) | 0x21;
LAB_100019df:
          *(uint *)(iVar1 + 0x864) = uVar3;
        }
      }
    }
    if ((*(uint *)(iVar1 + 0x860) & 0x400) == 0) {
      if (DAT_102bc9e4 != (int *)0x0) {
        return 1;
      }
      goto LAB_10001a0e;
    }
  }
  if (DAT_102bc9e4 != (int *)0x0) {
    (**(code **)(*DAT_102bc9e4 + 8))(DAT_102bc9e4);
  }
LAB_10001a0e:
  if (DAT_102bc9f0 != (int *)0x0) {
    (**(code **)(*DAT_102bc9f0 + 8))(DAT_102bc9f0);
  }
  puVar4 = (undefined4 *)&stack0xffffff6c;
  for (iVar2 = 0x1f; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  uStack_b0 = (**(code **)(*DAT_102bc9e8 + 0x18))(DAT_102bc9e8,&stack0xffffff6c,&DAT_102bc9f0,0);
  if (uStack_b0 == 0) {
    piStack_b4 = (int *)0x4;
    uStack_ac = uStack_b0;
    uStack_a8 = uStack_b0;
    uStack_a8 = (**(code **)(*DAT_102bc9f0 + 0x30))(DAT_102bc9f0,&piStack_b4,&DAT_102bc9e4);
    if (uStack_a8 == 0) {
      uStack_b0 = 0x7c;
      uStack_ac = 6;
      auStack_a4[0] = uStack_a8;
      (**(code **)(*DAT_102bc9e4 + 0x58))(DAT_102bc9e4,&uStack_b0);
      *(uint *)(iVar1 + 0x85c) = uStack_a8;
      *(uint *)(iVar1 + 0x864) = *(uint *)(iVar1 + 0x864) | 0x41;
    }
  }
  return 1;
}



// 0x10001af0 DoDDrawInit

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 DoDDrawInit(undefined4 param_1)

{
  FARPROC pFVar1;
  int iVar2;
  undefined4 uVar3;
  
  DAT_10067930 = 0;
  DAT_102bc9ec = LoadLibraryA(s_ddraw_dll_1002c048);
  if (DAT_102bc9ec != (HMODULE)0x0) {
    sub_10001190(param_1);
    pFVar1 = GetProcAddress(DAT_102bc9ec,s_DirectDrawCreate_1002c034);
    if (pFVar1 != (FARPROC)0x0) {
      iVar2 = (*pFVar1)(0,&DAT_102bc9e0,0);
      if (iVar2 == 0) {
        iVar2 = (**(code **)*DAT_102bc9e0)(DAT_102bc9e0,&DAT_1002a190,&DAT_102bc9e8);
        if (iVar2 != 0) {
          uVar3 = DDraw_ErrorText(iVar2);
          Debug_Print(s_Non_Fatal_Error_During_QueryInte_1002c458,uVar3);
          return 0;
        }
        (**(code **)(*DAT_102bc9e0 + 8))(DAT_102bc9e0);
        DAT_102bc9e0 = (int *)0x0;
        iVar2 = (**(code **)(*DAT_102bc9e8 + 0x50))(DAT_102bc9e8,DAT_10067938,0x11);
        if (iVar2 != 0) {
          uVar3 = DDraw_ErrorText(iVar2);
          Debug_Print(s_Non_Fatal_Error_During_SetCooper_1002c414,uVar3);
          return 0;
        }
        FreeLibrary(DAT_102bc9ec);
        _DAT_1002f924 = 0;
        DAT_10067930 = 1;
        return 1;
      }
      uVar3 = DDraw_ErrorText(iVar2);
      Debug_Print(s_Non_Fatal_Error_During_DirectDra_1002c498,uVar3);
    }
  }
  return 0;
}



// 0x10001bf0 DoEnumeration

undefined4 DoEnumeration(void)

{
  FARPROC pFVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *unaff_ESI;
  int *unaff_EDI;
  undefined4 *puVar4;
  int *piVar5;
  undefined1 local_4 [4];
  
  DAT_10067930 = 0;
  DAT_102bc9ec = LoadLibraryA(s_ddraw_dll_1002c048);
  if ((DAT_102bc9ec != (HMODULE)0x0) &&
     (pFVar1 = GetProcAddress(DAT_102bc9ec,s_DirectDrawCreate_1002c034), pFVar1 != (FARPROC)0x0)) {
    iVar2 = (*pFVar1)(0,local_4);
    uRam00000850 = 0;
    if (iVar2 == 0) {
      puVar4 = (undefined4 *)0x0;
      for (iVar2 = 0x10a; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = 0;
        puVar4 = puVar4 + 1;
      }
      puVar4 = (undefined4 *)0x428;
      for (iVar2 = 0x10a; iVar2 != 0; iVar2 = iVar2 + -1) {
        *puVar4 = 0;
        puVar4 = puVar4 + 1;
      }
      iVar2 = (**(code **)*unaff_ESI)(unaff_ESI,&DAT_1002a190,&stack0xffffffec);
      if (iVar2 != 0) {
        uVar3 = DDraw_ErrorText(iVar2);
        Debug_Print(s_Non_Fatal_Error_During_QueryInte_1002c4d8,uVar3);
        return 0;
      }
      piVar5 = (int *)0x0;
      (**(code **)(*unaff_EDI + 0x6c))(unaff_EDI,0);
      (**(code **)(*piVar5 + 0x6c))(piVar5,0x428);
      (**(code **)(iRam00000001 + 8))(1);
      FreeLibrary(DAT_102bc9ec);
      if (DAT_100851f8 < 0x10) {
        DAT_100851f8 = DAT_100851f8 + 1;
        return 1;
      }
    }
    else {
      uVar3 = DDraw_ErrorText(iVar2);
      Debug_Print(s_Non_Fatal_Error_During_DirectDra_1002c518,uVar3);
    }
  }
  return 0;
}



// 0x10001d10 DoModeEnumeration

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 DoModeEnumeration(void)

{
  FARPROC pFVar1;
  int iVar2;
  int **ppiVar3;
  char *pcVar4;
  uint uVar5;
  int *piStack_19c;
  byte bStack_f8;
  byte bStack_cc;
  byte bStack_a0;
  undefined4 uStack_24;
  
  DAT_10067930 = 0;
  DAT_102bc9ec = LoadLibraryA(s_ddraw_dll_1002c048);
  if (DAT_102bc9ec != (HMODULE)0x0) {
    pFVar1 = GetProcAddress(DAT_102bc9ec,s_DirectDrawCreate_1002c034);
    if (pFVar1 != (FARPROC)0x0) {
      iVar2 = (*pFVar1)();
      if (iVar2 == 0) {
        iVar2 = (**(code **)*DAT_102bc9e0)();
        if (iVar2 != 0) {
          piStack_19c = (int *)0x10001d8e;
          piStack_19c = (int *)DDraw_ErrorText();
          Debug_Print(s_QueryInterface_FAILED___DoModeEn_1002c664);
          return 0;
        }
        piStack_19c = DAT_102bc9e0;
        ppiVar3 = &piStack_19c;
        (**(code **)(*DAT_102bc9e0 + 8))();
        for (iVar2 = 0x5f; ppiVar3 = ppiVar3 + 1, iVar2 != 0; iVar2 = iVar2 + -1) {
          *ppiVar3 = (int *)0x0;
        }
        DAT_102bc9e0 = (int *)0x0;
        uVar5 = 0;
        (**(code **)(*DAT_102bc9e8 + 0x2c))(DAT_102bc9e8,&stack0xfffffe68);
        if ((uVar5 & 0x80000000) != 0) {
          Debug_Print(s_System_to_video_blits_supported_1002c640);
          if ((bStack_cc & 0x80) != 0) {
            Debug_Print(s_DMA_Asynch_Video_to_System_blits_1002c614);
          }
          if ((bStack_a0 & 0x80) != 0) {
            Debug_Print(s_DMA_Asynch_System_to_System_blit_1002c5e4);
          }
          if ((bStack_f8 & 0x80) != 0) {
            _DAT_1006793c = 1;
            Debug_Print(s_DMA_Asynch_System_to_Video_blits_1002c5b8);
            if ((uVar5 & 0x800) == 0) {
              _DAT_10067944 = 1;
              pcVar4 = s_DMA_Asynch_page_lock_required_1002c574;
            }
            else {
              pcVar4 = s_DMA_Asynch_page_lock_not_require_1002c594;
            }
            Debug_Print(pcVar4);
          }
        }
        if (((uint)piStack_19c & 0x40) != 0) {
          Debug_Print(s_Hardware_Blt_supported_1002c55c);
          _DAT_10067940 = 1;
        }
        (**(code **)(*DAT_102bc9e8 + 0x20))(DAT_102bc9e8,0,0,uStack_24,&LAB_10001000);
        (**(code **)(*DAT_102bc9e8 + 8))(DAT_102bc9e8);
        DAT_102bc9e8 = (int *)0x0;
        FreeLibrary(DAT_102bc9ec);
        return 1;
      }
      DDraw_ErrorText();
      Debug_Print();
    }
  }
  return 0;
}



// 0x10001ed0 sub_10001ed0

void sub_10001ed0(void)

{
  uint uVar1;
  uint unaff_ESI;
  int iVar2;
  undefined4 local_20;
  uint uStack_1c;
  uint uStack_18;
  uint uStack_14;
  uint uStack_10;
  int iStack_4;
  
  local_20 = 0x20;
  (**(code **)(*DAT_102bc9f0 + 0x54))(DAT_102bc9f0,&local_20);
  if ((unaff_ESI & 0x40) != 0) {
    iVar2 = 0;
    *(uint *)(iStack_4 + 0x14) = uStack_1c >> 3;
    *(uint *)(iStack_4 + 0x2c) = uStack_10;
    *(uint *)(iStack_4 + 0x24) = uStack_18;
    *(uint *)(iStack_4 + 0x28) = uStack_14;
    for (uVar1 = uStack_18; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      iVar2 = iVar2 + 1;
    }
    *(int *)(iStack_4 + 0x18) = iVar2;
    iVar2 = 0;
    for (uVar1 = uStack_14; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      iVar2 = iVar2 + 1;
    }
    *(int *)(iStack_4 + 0x1c) = iVar2;
    iVar2 = 0;
    for (uVar1 = uStack_10; (uVar1 & 1) == 0; uVar1 = uVar1 >> 1) {
      iVar2 = iVar2 + 1;
    }
    *(int *)(iStack_4 + 0x20) = iVar2;
    uStack_18 = uStack_18 >> ((byte)*(undefined4 *)(iStack_4 + 0x18) & 0x1f);
    *(undefined4 *)(iStack_4 + 0x30) = 0;
    for (; uStack_18 != 0; uStack_18 = uStack_18 >> 1) {
      *(int *)(iStack_4 + 0x30) = *(int *)(iStack_4 + 0x30) + 1;
    }
    uStack_14 = uStack_14 >> ((byte)*(undefined4 *)(iStack_4 + 0x1c) & 0x1f);
    *(undefined4 *)(iStack_4 + 0x34) = 0;
    for (; uStack_14 != 0; uStack_14 = uStack_14 >> 1) {
      *(int *)(iStack_4 + 0x34) = *(int *)(iStack_4 + 0x34) + 1;
    }
    *(undefined4 *)(iStack_4 + 0x38) = 0;
    for (uStack_10 = uStack_10 >> ((byte)iVar2 & 0x1f); uStack_10 != 0; uStack_10 = uStack_10 >> 1)
    {
      *(int *)(iStack_4 + 0x38) = *(int *)(iStack_4 + 0x38) + 1;
    }
  }
  return;
}



// 0x10001fc0 DDraw_ErrorText

char * DDraw_ErrorText(int param_1)

{
  if (param_1 < -0x7789fe7c) {
    if (param_1 == -0x7789fe7d) {
      return s_Access_to_this_palette_is_being_r_1002d3e8;
    }
    if (param_1 < -0x7789ff2b) {
      if (param_1 == -0x7789ff2c) {
        return s_Create_function_called_without_D_1002db68;
      }
      if (param_1 < -0x7789ff9b) {
        if (param_1 == -0x7789ff9c) {
          return s_One_or_more_of_the_caps_bits_pas_1002de1c;
        }
        if (param_1 < -0x7789fff5) {
          if (param_1 == -0x7789fff6) {
            return s_This_surface_can_not_be_attached_1002dfa8;
          }
          if (param_1 < -0x7ff8fff1) {
            if (param_1 == -0x7ff8fff2) goto switchD_10002109_caseD_8876017c;
            if (param_1 == -0x7fffbfff) {
              return s_Action_not_supported__1002e098;
            }
            if (param_1 == -0x7fffbffb) {
              return s_Generic_failure__1002e0b0;
            }
          }
          else {
            if (param_1 == -0x7ff8ffa9) {
              return s_One_or_more_of_the_parameters_pa_1002dfe4;
            }
            if (param_1 == -0x7789fffb) {
              return s_This_object_is_already_initializ_1002e02c;
            }
          }
        }
        else {
          switch(param_1) {
          case -0x7789ffec:
            return s_This_surface_can_not_be_detached_1002df68;
          case -0x7789ffd8:
            return s_Support_is_currently_not_availab_1002df40;
          case -0x7789ffc9:
            return s_An_exception_was_encountered_whi_1002def8;
          case -0x7789ffa6:
            return s_Height_of_rectangle_provided_is_n_1002deb4;
          case -0x7789ffa1:
            return s_Unable_to_match_primary_surface_c_1002de60;
          }
        }
      }
      else {
        switch(param_1) {
        case -0x7789ff92:
          return s_DirectDraw_does_not_support_the_p_1002dde8;
        case -0x7789ff88:
          return s_DirectDraw_does_not_support_the_r_1002ddb4;
        case -0x7789ff7e:
          return s_DirectDraw_received_a_pointer_th_1002dd6c;
        case -0x7789ff6f:
          return s_The_pixel_format_was_invalid_as_s_1002dd40;
        case -0x7789ff6a:
          return s_Rectangle_provided_was_invalid__1002dd1c;
        case -0x7789ff60:
          return s_Operation_could_not_be_carried_o_1002dccc;
        case -0x7789ff56:
          return s_There_is_no_3D_present__1002dcb0;
        case -0x7789ff4c:
          return s_Operation_could_not_be_carried_o_1002dc44;
        case -0x7789ff33:
          return s_No_cliplist_available__1002dc2c;
        case -0x7789ff2e:
          return s_Operation_could_not_be_carried_o_1002dbc4;
        }
      }
    }
    else {
      switch(param_1) {
      case -0x7789ff29:
        return s_Surface_doesn_t_currently_have_a_1002db3c;
      case -0x7789ff24:
        return s_Operation_could_not_be_carried_o_1002dad4;
      case -0x7789ff1f:
        return s_Operation_requires_the_applicati_1002da64;
      case -0x7789ff1a:
        return s_Flipping_visible_surfaces_is_not_1002da34;
      case -0x7789ff10:
        return s_There_is_no_GDI_present__1002da18;
      case -0x7789ff06:
        return s_Operation_could_not_be_carried_o_1002d9c0;
      case -0x7789ff01:
        return s_Requested_item_was_not_found__1002d668;
      case -0x7789fefc:
        return s_Operation_could_not_be_carried_o_1002d960;
      case -0x7789fee8:
        return s_Operation_could_not_be_carried_o_1002d8f0;
      case -0x7789fede:
        return s_Operation_could_not_be_carried_o_1002d890;
      case -0x7789feca:
        return s_Operation_could_not_be_carried_o_1002d834;
      case -0x7789fec4:
        return s_DirectDrawSurface_is_not_in_4_bi_1002d7c8;
      case -0x7789fec3:
        return s_DirectDrawSurface_is_not_in_4_bi_1002d750;
      case -0x7789fec0:
        return s_DirectDrawSurface_is_not_in_8_bi_1002d6f0;
      case -0x7789feb6:
        return s_Operation_could_not_be_carried_o_1002d688;
      case -0x7789feb1:
        return s_Operation_could_not_be_carried_o_1002d5f0;
      case -0x7789feac:
        return s_Operation_could_not_be_carried_o_1002d590;
      case -0x7789fea2:
        return s_Overlay_surfaces_could_not_be_z_l_1002d510;
      case -0x7789fe98:
        return s_The_hardware_needed_for_the_requ_1002d4c0;
      case -0x7789fe84:
switchD_10002109_caseD_8876017c:
        return s_DirectDraw_does_not_have_enough_m_1002e054;
      case -0x7789fe82:
        return s_The_hardware_does_not_support_cl_1002d48c;
      case -0x7789fe80:
        return s_Can_only_have_ony_color_key_acti_1002d44c;
      }
    }
  }
  else if (param_1 < -0x7789fdc7) {
    if (param_1 == -0x7789fdc8) {
      return s_No_clipper_object_attached_to_su_1002cd54;
    }
    switch(param_1) {
    case -0x7789fe70:
      return s_No_src_color_key_specified_for_t_1002d358;
    case -0x7789fe66:
      return s_This_surface_is_already_attached_1002d160;
    case -0x7789fe5c:
      return s_This_surface_is_already_a_depend_1002d108;
    case -0x7789fe52:
      return s_Access_to_this_surface_is_being_r_1002d0a4;
    case -0x7789fe48:
      return s_Access_to_surface_refused_becaus_1002d068;
    case -0x7789fe3e:
      return s_Access_to_this_surface_is_being_r_1002cfc0;
    case -0x7789fe34:
      return s_The_requested_surface_is_not_att_1002cf98;
    case -0x7789fe2a:
      return s_Height_requested_by_DirectDraw_i_1002cf68;
    case -0x7789fe20:
      return s_Size_requested_by_DirectDraw_is_t_1002cf10;
    case -0x7789fe16:
      return s_Width_requested_by_DirectDraw_is_1002cee0;
    case -0x7789fe02:
      return s_FOURCC_format_requested_is_unsup_1002cea8;
    case -0x7789fdf8:
      return s_Bitmask_in_the_pixel_format_requ_1002ce60;
    case -0x7789fde7:
      return s_Vertical_blank_is_in_progress__1002ce40;
    case -0x7789fde4:
      return s_Informs_DirectDraw_that_the_prev_1002cdcc;
    case -0x7789fdd0:
      return s_Rectangle_provided_was_not_horiz_1002cd84;
    case -0x7789fdcf:
      return s_The_GUID_passed_to_DirectDrawCre_1002d2a8;
    case -0x7789fdce:
      return s_A_DirectDraw_object_representing_1002d2fc;
    case -0x7789fdcd:
      return s_A_hardware_only_DirectDraw_objec_1002d240;
    case -0x7789fdcc:
      return s_This_process_already_has_created_1002d1e4;
    case -0x7789fdcb:
      return s_Software_emulation_not_available_1002d21c;
    case -0x7789fdca:
      return s_Region_passed_to_Clipper__GetCli_1002d1ac;
    case -0x7789fdc9:
      return s_An_attempt_was_made_to_set_a_cli_1002d388;
    }
  }
  else if (param_1 < 1) {
    if (param_1 == 0) {
      return s_No_error__1002c6e0;
    }
    switch(param_1) {
    case -0x7789fdc7:
      return s_Clipper_notification_requires_an_1002c9ac;
    case -0x7789fdc6:
      return s_HWND_used_by_DirectDraw_Cooperat_1002cb38;
    case -0x7789fdc5:
      return s_The_CooperativeLevel_HWND_has_al_1002cba8;
    case -0x7789fdc4:
      return s_No_palette_object_attached_to_th_1002c8f8;
    case -0x7789fdc3:
      return s_No_hardware_support_for_16_or_25_1002c8c4;
    case -0x7789fdc2:
      return s_Return_if_a_clipper_object_is_at_1002ccf8;
    case -0x7789fdc1:
      return s_No_blitter_hardware_present__1002ca60;
    case -0x7789fdc0:
      return s_No_DirectDraw_ROP_hardware__1002ca14;
    case -0x7789fdbf:
      return s_Returned_when_GetOverlayPosition_1002c73c;
    case -0x7789fdbe:
      return s_Returned_when_GetOverlayPosition_1002c928;
    case -0x7789fdbd:
      return s_Returned_when_the_position_of_th_1002ca80;
    case -0x7789fdbc:
      return s_Returned_when_an_overlay_member_i_1002c87c;
    case -0x7789fdbb:
      return s_An_attempt_was_made_to_set_the_c_1002cc24;
    case -0x7789fdba:
      return s_An_attempt_has_been_made_to_flip_1002c838;
    case -0x7789fdb9:
      return s_Can_t_duplicate_primary___3D_sur_1002cc7c;
    case -0x7789fdb8:
      return s_Surface_was_not_locked__An_attem_1002c7b8;
    case -0x7789fdb7:
      return s_Windows_can_not_create_any_more_D_1002ccd0;
    case -0x7789fdb6:
      return s_No_DC_was_ever_created_for_this_s_1002ca34;
    case -0x7789fdb5:
      return s_This_surface_can_not_be_restored_1002c6ec;
    case -0x7789fdb4:
      return s_This_surface_can_not_be_restored_1002cae8;
    case -0x7789fdb3:
      return s_The_surface_being_used_is_not_a_p_1002c780;
    }
  }
  return s_Unrecognized_error_value__1002c6c4;
}



// 0x10002660 sub_10002660

void sub_10002660(void)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 local_64 [20];
  undefined4 local_14;
  
  if (DAT_1002c030 != 0) {
    puVar1 = local_64;
    for (iVar2 = 0x19; iVar2 != 0; iVar2 = iVar2 + -1) {
      *puVar1 = 0;
      puVar1 = puVar1 + 1;
    }
    local_14 = 0;
    local_64[0] = 100;
    (**(code **)(*DAT_102bc9e4 + 0x14))(DAT_102bc9e4,0,0,0,0x400,local_64);
  }
  return;
}



// 0x100026b0 DRV_SetActive

undefined4 __fastcall DRV_SetActive(int param_1)

{
  int iVar1;
  
  DAT_1002c030 = param_1;
  if ((DAT_10067930 == 0) || (param_1 == 0)) {
    Debug_Print(s_Lost_Focus_1002e0c4);
    OutputDebugStringA(s_Lost_Focus_1002e0c4);
    return 1;
  }
  Debug_Print(s_Regaining_Focus_1002e148);
  OutputDebugStringA(s_Regaining_Focus_1002e148);
  iVar1 = (**(code **)(*DAT_102bc9f0 + 0x60))(DAT_102bc9f0);
  if (iVar1 != -0x7789fe3e) {
    Debug_Print(s_Regained_focus__no_surfaces_lost_1002e0d0);
    OutputDebugStringA(s_Regained_focus__no_surfaces_lost_1002e0d0);
    return 1;
  }
  iVar1 = DDraw_RestoreAll();
  if (iVar1 == 0) {
    Debug_Print(s_Regained_focus_and_restored_all_D_1002e110);
    OutputDebugStringA(s_Regained_focus_and_restored_all_D_1002e110);
    ShowWindow(DAT_10067938,1);
    return 1;
  }
  Debug_Print(s_Couldn_t_restore_surfaces__1002e0f4);
  OutputDebugStringA(s_Couldn_t_restore_surfaces__1002e0f4);
  return 1;
}



// 0x10002780 THandle_FindFree

int * THandle_FindFree(void)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  
  piVar2 = &DAT_1014e5e0;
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



// 0x100027b0 THandle_Release

undefined4 THandle_Release(int *param_1)

{
  int iVar1;
  int *piVar2;
  
  if (*param_1 != 0) {
    if (param_1[0x16] != 0) {
      THandle_Release(param_1[0x16]);
    }
    if (param_1[0x17] != 0) {
      THandle_Release(param_1[0x17]);
    }
    iVar1 = 0;
    if (0 < param_1[3]) {
      piVar2 = param_1 + 6;
      do {
        if ((DAT_100851f0 == 0) && (*piVar2 != 0)) {
          sub_10018362(*piVar2);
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



// 0x10002830 THandle_ReleaseAll

undefined4 THandle_ReleaseAll(void)

{
  int *piVar1;
  int iVar2;
  
  piVar1 = &DAT_1014e5e0;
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



// 0x10002860 SOFT_CreateTexture

int __fastcall SOFT_CreateTexture(int param_1,int param_2,int param_3,int *param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  void *pvVar4;
  size_t _Size;
  undefined4 *puVar5;
  int local_4;
  
  iVar1 = THandle_FindFree();
  if (iVar1 == 0) {
    SetLastDrvError(7,s_SOFT_CreateTexture__No_more_hand_1002e220);
    return 0;
  }
  if ((*(byte *)(param_4 + 1) & 2) != 0) {
    if (0x100 < param_1) {
      SetLastDrvError(7,s_SOFT_CreateTexture__Width_>_256__1002e1fc);
      return 0;
    }
    if (0x100 < param_2) {
      SetLastDrvError(7,s_SOFT_CreateTexture__Height_>_256_1002e1d8);
      return 0;
    }
    iVar2 = sub_10002b90(param_1);
    iVar3 = sub_10002b90(param_2);
    if (param_1 != iVar2) {
      SetLastDrvError(7,s_SOFT_CreateTexture__Not_a_power_o_1002e1b0);
      return 0;
    }
    if (param_2 != iVar3) {
      SetLastDrvError(7,s_SOFT_CreateTexture__Not_a_power_o_1002e1b0);
      return 0;
    }
  }
  *(int *)(iVar1 + 4) = param_1;
  *(int *)(iVar1 + 0xc) = param_3;
  *(int *)(iVar1 + 8) = param_2;
  *(int *)(iVar1 + 0x10) = *param_4;
  *(int *)(iVar1 + 0x14) = param_4[1];
  *(undefined4 *)(iVar1 + 0x60) = 0;
  local_4 = 0;
  if (0 < param_3) {
    puVar5 = (undefined4 *)(iVar1 + 0x18);
    do {
      iVar2 = *param_4;
      if ((*(byte *)(param_4 + 1) & 8) == 0) {
        switch(iVar2) {
        case 1:
          _Size = param_1 * param_2;
          break;
        default:
          SetLastDrvError(7,s_SOFT_Create3DTexture__Invalid_pi_1002e160);
          return 0;
        case 3:
          _Size = param_1 * param_2 * 2;
          break;
        case 5:
          _Size = param_1 * param_2 * 2;
          break;
        case 9:
          _Size = param_1 * param_2 * 3;
        }
        pvVar4 = _malloc(_Size);
        *puVar5 = pvVar4;
        if ((param_4[1] & 0x20000U) != 0) {
          *(uint *)(iVar1 + 0x60) = *(uint *)(iVar1 + 0x60) | 4;
        }
      }
      else {
        if ((iVar2 != 0x11) && (iVar2 != 0xd)) {
          SetLastDrvError(7,s_SOFT_CreateTexture__Bad_Pal_form_1002e18c);
          return 0;
        }
        pvVar4 = _malloc(param_1 * param_2 * 4);
        *puVar5 = pvVar4;
      }
      local_4 = local_4 + 1;
      puVar5 = puVar5 + 1;
    } while (local_4 < param_3);
  }
  return iVar1;
}



// 0x10002a60 DRV_THandle_Slot54

void __fastcall DRV_THandle_Slot54(int param_1,byte param_2,int *param_3)

{
  int iVar1;
  
  *param_3 = *(int *)(param_1 + 4) >> (param_2 & 0x1f);
  iVar1 = *(int *)(param_1 + 8);
  param_3[4] = 0;
  param_3[2] = *param_3;
  param_3[1] = iVar1 >> (param_2 & 0x1f);
  param_3[5] = *(int *)(param_1 + 0x10);
  param_3[6] = *(int *)(param_1 + 0x14);
  if (DAT_100851f0 == 0) {
    param_3[3] = 1;
  }
  else {
    param_3[3] = 0xff;
  }
  if ((*(byte *)(param_1 + 0x60) & 4) != 0) {
    param_3[4] = 1;
  }
  return;
}



// 0x10002ac0 DRV_THandle_SetPalette

undefined4 __fastcall DRV_THandle_SetPalette(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + 0x58) = param_2;
  return 1;
}



// 0x10002ad0 DRV_THandle_GetPalette

undefined4 __fastcall DRV_THandle_GetPalette(int param_1)

{
  return *(undefined4 *)(param_1 + 0x58);
}



// 0x10002ae0 DRV_THandle_Slot4c

undefined4 __fastcall DRV_THandle_Slot4c(int param_1,int param_2)

{
  if (((*(uint *)(param_1 + 0x14) & 0x10000) != 0) && ((*(byte *)(param_2 + 0x14) & 0x10) != 0)) {
    *(int *)(param_1 + 0x5c) = param_2;
    return 1;
  }
  return 0;
}



// 0x10002b00 DRV_THandle_Slot50

undefined4 __fastcall DRV_THandle_Slot50(int param_1)

{
  return *(undefined4 *)(param_1 + 0x5c);
}



// 0x10002b10 DRV_THandle_Destroy

void __fastcall DRV_THandle_Destroy(undefined4 param_1)

{
  THandle_Release(param_1);
  return;
}



// 0x10002b20 DRV_THandle_Lock

undefined4 __fastcall DRV_THandle_Lock(int param_1,int param_2,undefined4 *param_3)

{
  *(uint *)(param_1 + 0x60) = *(uint *)(param_1 + 0x60) | 8 << ((byte)param_2 & 0x1f);
  *param_3 = *(undefined4 *)(param_1 + 0x18 + param_2 * 4);
  return 1;
}



// 0x10002b50 DRV_THandle_UnLock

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



// 0x10002b80 thunk_FUN_10002830

void thunk_FUN_10002830(void)

{
  THandle_ReleaseAll();
  return;
}



// 0x10002b90 sub_10002b90

int sub_10002b90(int param_1)

{
  if (param_1 < 2) {
    if (2 < param_1) goto LAB_10002ba9;
    if (4 < param_1) goto LAB_10002bb9;
    if (8 < param_1) goto LAB_10002bc9;
    if (0x10 < param_1) goto LAB_10002bd9;
    if (0x20 < param_1) goto LAB_10002be9;
    if (param_1 < 0x41) {
      if (param_1 < 0x81) {
        return param_1;
      }
      goto LAB_10002c0d;
    }
  }
  else {
    if (param_1 < 3) {
      return 2;
    }
LAB_10002ba9:
    if (param_1 < 5) {
      return 4;
    }
LAB_10002bb9:
    if (param_1 < 9) {
      return 8;
    }
LAB_10002bc9:
    if (param_1 < 0x11) {
      return 0x10;
    }
LAB_10002bd9:
    if (param_1 < 0x21) {
      return 0x20;
    }
LAB_10002be9:
    if (param_1 < 0x41) {
      return 0x40;
    }
  }
  if (param_1 < 0x81) {
    return 0x80;
  }
LAB_10002c0d:
  if (param_1 < 0x101) {
    param_1 = 0x100;
  }
  return param_1;
}



// 0x10002c20 DRV_RenderGouraudPoly

undefined4 __fastcall DRV_RenderGouraudPoly(undefined4 *param_1,int param_2,uint param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  undefined4 local_6c [9];
  undefined4 local_48 [9];
  undefined4 local_24 [9];
  
  if (DAT_1002c030 != 0) {
    if (DAT_100851f0 == 0) {
      if (DAT_10085178 == 0x3e0) {
        if ((param_3 & 4) == 0) {
          if ((param_3 & 8) == 0) {
            DAT_10067a00 = sub_1000a250;
          }
          else {
            DAT_10067a00 = sub_1000a4b0;
          }
        }
        else if ((param_3 & 8) == 0) {
          DAT_10067a00 = sub_10009ff0;
        }
        else {
          DAT_10067a00 = sub_10009df0;
        }
      }
      else if ((param_3 & 4) == 0) {
        DAT_10067a00 = sub_10012730;
        if ((param_3 & 8) == 0) {
          DAT_10067a00 = sub_100124d0;
        }
      }
      else if ((param_3 & 8) == 0) {
        DAT_10067a00 = sub_10012270;
      }
      else {
        DAT_10067a00 = sub_10012070;
      }
      if (param_2 == 3) {
        puVar2 = param_1;
        puVar3 = local_24;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        puVar2 = param_1 + 9;
        puVar3 = local_48;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        puVar2 = param_1 + 0x12;
        puVar3 = local_6c;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        sub_10005070(local_6c);
        return 1;
      }
      param_3 = param_2 + -2;
      if (0 < (int)param_3) {
        puVar2 = param_1 + 0x12;
        do {
          puVar3 = param_1;
          puVar4 = local_6c;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          puVar3 = puVar2 + -9;
          puVar4 = local_48;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          puVar3 = puVar2;
          puVar4 = local_24;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          sub_10005070(local_6c);
          puVar2 = puVar2 + 9;
          param_3 = param_3 + -1;
        } while (param_3 != 0);
      }
    }
    else {
      if ((param_3 & 4) == 0) {
        DAT_10067980 = sub_10022087;
        if ((param_3 & 8) == 0) {
          DAT_10067980 = sub_10021fa0;
        }
      }
      else if ((param_3 & 8) == 0) {
        DAT_10067980 = sub_1002216b;
      }
      else {
        DAT_10067980 = sub_10021ef2;
      }
      if (param_2 == 3) {
        puVar2 = param_1;
        puVar3 = local_24;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        puVar2 = param_1 + 9;
        puVar3 = local_48;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        puVar2 = param_1 + 0x12;
        puVar3 = local_6c;
        for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
          *puVar3 = *puVar2;
          puVar2 = puVar2 + 1;
          puVar3 = puVar3 + 1;
        }
        sub_10004dd0(local_6c);
        return 1;
      }
      param_3 = param_2 + -2;
      if (0 < (int)param_3) {
        puVar2 = param_1 + 0x12;
        do {
          puVar3 = param_1;
          puVar4 = local_6c;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          puVar3 = puVar2 + -9;
          puVar4 = local_48;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          puVar3 = puVar2;
          puVar4 = local_24;
          for (iVar1 = 9; iVar1 != 0; iVar1 = iVar1 + -1) {
            *puVar4 = *puVar3;
            puVar3 = puVar3 + 1;
            puVar4 = puVar4 + 1;
          }
          sub_10004dd0(local_6c);
          puVar2 = puVar2 + 9;
          param_3 = param_3 + -1;
        } while (param_3 != 0);
        return 1;
      }
    }
  }
  return 1;
}



// 0x10002e80 sub_10002e80

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10002e80(float *param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  
  fVar1 = param_1[3];
  fVar2 = param_1[4];
  fVar3 = param_1[5];
  fVar4 = param_1[6];
  param_1[4] = fVar2 + param_1[8];
  fVar2 = fVar2 + param_1[8] + DAT_1002e320;
  param_1[6] = fVar4 + param_1[10];
  fVar4 = fVar4 + param_1[10] + DAT_1002e320;
  param_1[5] = fVar3 + param_1[9];
  fVar5 = DAT_1002e320;
  uVar7 = (int)fVar2 - (int)DAT_1002e320;
  uVar6 = (int)(fVar3 + param_1[9] + DAT_1002e320) - (int)DAT_1002e320;
  uVar8 = (int)fVar4 - (int)DAT_1002e320;
  param_1[3] = fVar1 + param_1[7];
  fVar1 = (fVar1 + param_1[7]) - _DAT_1002e324;
  param_1[0xb] = (float)(uVar7 & 0xfc);
  param_1[0xc] = (float)(uVar6 & 0xfc);
  fVar1 = fVar1 + DAT_1002e320;
  param_1[0xd] = (float)(uVar8 & 0xfc);
  *param_1 = fVar1;
  *param_1 = (float)((int)*param_1 - (int)fVar5);
  param_1[1] = (float)((int)param_1[1] + 1);
  param_1[2] = (float)((int)param_1[2] + -1);
  return;
}



// 0x10002f40 sub_10002f40

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10002f40(float *param_1,int param_2,int param_3,int param_4)

{
  float *pfVar1;
  int iVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  uint uVar6;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  
  fVar4 = DAT_1002e320;
  fVar3 = *(float *)(param_2 + 4 + param_3 * 0x24) + _DAT_1002e324 + DAT_1002e320;
  iVar2 = (int)(*(float *)(param_2 + 4 + param_4 * 0x24) + _DAT_1002e324 + DAT_1002e320) -
          (int)DAT_1002e320;
  *param_1 = *(float *)(param_2 + param_3 * 0x24) + DAT_1002e320;
  fVar3 = (float)((int)fVar3 - (int)fVar4);
  *param_1 = (float)((int)*param_1 - (int)fVar4);
  fVar5 = (float)(iVar2 - (int)fVar3);
  param_1[2] = fVar5;
  fVar4 = _DAT_1002a228;
  if (0 < (int)fVar5) {
    fVar4 = _DAT_1002a228 /
            (*(float *)(param_2 + 4 + param_4 * 0x24) - *(float *)(param_2 + 4 + param_3 * 0x24));
  }
  param_1[1] = fVar3;
  fVar3 = *(float *)(param_2 + param_3 * 0x24);
  iVar2 = param_2 + param_3 * 0x24;
  pfVar1 = (float *)(param_2 + param_4 * 0x24);
  param_1[3] = fVar3;
  param_1[7] = (*pfVar1 - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x14);
  param_1[4] = fVar3;
  param_1[8] = (pfVar1[5] - fVar3) * fVar4;
  uVar6 = __ftol();
  param_1[0xb] = (float)(uVar6 & 0xfc);
  fVar3 = *(float *)(iVar2 + 0x18);
  param_1[5] = fVar3;
  param_1[9] = (float)(((float10)pfVar1[6] - (float10)fVar3) * extraout_ST0);
  uVar6 = __ftol();
  param_1[0xc] = (float)(uVar6 & 0xfc);
  fVar3 = *(float *)(iVar2 + 0x1c);
  param_1[6] = fVar3;
  param_1[10] = (float)(((float10)pfVar1[7] - (float10)fVar3) * extraout_ST0_00);
  uVar6 = __ftol();
  param_1[0xd] = (float)(uVar6 & 0xfc);
  return;
}



// 0x10003080 sub_10003080

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10003080(int param_1,uint param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = param_2;
  iVar4 = param_1;
  uVar1 = *(uint *)(param_1 + 4);
  iVar2 = *(int *)(param_1 + 0x38);
  iVar3 = *(int *)(param_2 + 0x38);
  param_2 = uVar1;
  if (DAT_1014e5c8 == 0) {
    DAT_1014e5c8 = 1;
    DAT_1014e4d0 = DAT_1014e4d0 + 1;
    if (DAT_1014e594 == 0) {
      _DAT_1014e52c = 0;
    }
    else {
      if (DAT_100851f0 == 0) {
        (*DAT_1002e44c)(DAT_1014e594,&param_1);
      }
      else {
        sub_1002940e();
        (*DAT_1002e44c)(DAT_1014e594,&param_1);
        sub_1002940e();
      }
      _DAT_1014e52c = *(undefined4 *)(DAT_1014e594 + 0xc);
    }
  }
  if ((DAT_1014e554 == 0) || ((param_2 & 1) != 0)) {
    DAT_1014e580 = DAT_1014e580 + 1 + (iVar3 - iVar2);
    if (DAT_100851f0 == 0) {
      DAT_10067a04 = DAT_1014e538;
      if (DAT_10085178 == 0x3e0) {
        switch(DAT_1014e4e0) {
        case 0:
          sub_1000b9d0(iVar2,iVar3,param_2);
          return;
        case 1:
          sub_1000dd40(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x2c),
                       *(undefined4 *)(iVar4 + 0x30),*(undefined4 *)(iVar4 + 0x34),
                       *(undefined4 *)(iVar5 + 0x2c),*(undefined4 *)(iVar5 + 0x30),
                       *(undefined4 *)(iVar5 + 0x34));
          return;
        case 2:
          sub_1000a710(iVar2,iVar3,param_2);
          return;
        case 3:
          sub_1000cc50(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x2c),
                       *(undefined4 *)(iVar4 + 0x30),*(undefined4 *)(iVar4 + 0x34),
                       *(undefined4 *)(iVar5 + 0x2c),*(undefined4 *)(iVar5 + 0x30),
                       *(undefined4 *)(iVar5 + 0x34));
          return;
        }
      }
      else {
        switch(DAT_1014e4e0) {
        case 0:
          sub_10013c50(iVar2,iVar3,param_2);
          return;
        case 1:
          sub_10015fe0(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x2c),
                       *(undefined4 *)(iVar4 + 0x30),*(undefined4 *)(iVar4 + 0x34),
                       *(undefined4 *)(iVar5 + 0x2c),*(undefined4 *)(iVar5 + 0x30),
                       *(undefined4 *)(iVar5 + 0x34));
          return;
        case 2:
          sub_10012990(iVar2,iVar3,param_2);
          return;
        case 3:
          sub_10014ed0(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x2c),
                       *(undefined4 *)(iVar4 + 0x30),*(undefined4 *)(iVar4 + 0x34),
                       *(undefined4 *)(iVar5 + 0x2c),*(undefined4 *)(iVar5 + 0x30),
                       *(undefined4 *)(iVar5 + 0x34));
        }
      }
    }
    else {
      switch(DAT_1014e4e0) {
      case 0:
        sub_10023eac(iVar2,iVar3,param_2);
        return;
      case 1:
        sub_10024def(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x10),*(undefined4 *)(iVar4 + 0x14)
                     ,*(undefined4 *)(iVar4 + 0x18),*(undefined4 *)(iVar5 + 0x10),
                     *(undefined4 *)(iVar5 + 0x14),*(undefined4 *)(iVar5 + 0x18));
        return;
      case 2:
        sub_10022dbe(iVar2,iVar3,param_2);
        return;
      case 3:
        sub_10025a35(iVar2,iVar3,param_2,*(undefined4 *)(iVar4 + 0x10),*(undefined4 *)(iVar4 + 0x14)
                     ,*(undefined4 *)(iVar4 + 0x18),*(undefined4 *)(iVar5 + 0x10),
                     *(undefined4 *)(iVar5 + 0x14),*(undefined4 *)(iVar5 + 0x18));
        return;
      }
    }
  }
  return;
}



// 0x10003330 sub_10003330

void sub_10003330(int *param_1,int *param_2)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int local_4;
  
  iVar7 = *param_1;
  iVar6 = param_1[1];
  param_1[0xe] = iVar7;
  iVar1 = *param_2;
  param_2[0xe] = iVar1;
  local_4 = 0;
  if (DAT_10067b28 == 3) {
    sub_10003080(param_1,param_2);
    return;
  }
  iVar4 = (&DAT_1014cb40)[iVar6 * 2];
  if ((&DAT_1014cb40)[iVar6 * 2] == 0) {
    iVar4 = sub_10006ef0();
    (&DAT_1014cb40)[iVar6 * 2] = iVar4;
    *(undefined4 *)(iVar4 + 0x18) = 0;
    *(undefined4 *)((&DAT_1014cb40)[iVar6 * 2] + 0x1c) = 0;
    *(int *)((&DAT_1014cb40)[iVar6 * 2] + 4) = iVar7;
    *(int *)((&DAT_1014cb40)[iVar6 * 2] + 8) = iVar1;
    sub_10003080(param_1,param_2);
    return;
  }
  do {
    iVar5 = *(int *)(iVar4 + 4);
    if ((iVar5 <= iVar7) && (iVar1 <= *(int *)(iVar4 + 8))) {
      return;
    }
    if (local_4 == 0) {
      if ((iVar4 == (&DAT_1014cb40)[iVar6 * 2]) && (iVar1 < iVar5)) {
        iVar5 = sub_10006ef0();
        *(int *)(iVar5 + 0x1c) = iVar4;
        *(undefined4 *)(iVar5 + 0x18) = 0;
        *(int *)(iVar4 + 0x18) = iVar5;
        (&DAT_1014cb40)[iVar6 * 2] = iVar5;
        *(int *)(iVar5 + 4) = iVar7;
        *(int *)(iVar5 + 8) = iVar1;
        sub_10003080(param_1,param_2);
        return;
      }
      iVar2 = *(int *)(iVar4 + 0x1c);
      if (iVar2 != 0) {
        if ((*(int *)(iVar4 + 8) < iVar7) && (iVar1 < *(int *)(iVar2 + 4))) {
          iVar6 = sub_10006ef0();
          uVar3 = *(undefined4 *)(iVar4 + 0x1c);
          *(int *)(iVar6 + 0x18) = iVar4;
          *(undefined4 *)(iVar6 + 0x1c) = uVar3;
          *(int *)(*(int *)(iVar4 + 0x1c) + 0x18) = iVar6;
          *(int *)(iVar4 + 0x1c) = iVar6;
          *(int *)(iVar6 + 4) = iVar7;
          *(int *)(iVar6 + 8) = iVar1;
          sub_10003080(param_1,param_2);
          return;
        }
        if (iVar2 != 0) goto LAB_10003419;
      }
      if (*(int *)(iVar4 + 8) < iVar7) {
        iVar6 = sub_10006ef0();
        *(int *)(iVar4 + 0x1c) = iVar6;
        *(undefined4 *)(iVar6 + 0x1c) = 0;
        *(int *)(iVar6 + 0x18) = iVar4;
        *(int *)(iVar6 + 4) = iVar7;
        *(int *)(iVar6 + 8) = iVar1;
        sub_10003080(param_1,param_2);
        return;
      }
    }
    else if (iVar1 < iVar5) goto LAB_1000356a;
LAB_10003419:
    if ((iVar7 < iVar5) && (*(int *)(iVar4 + 8) < iVar1)) {
      param_2[0xe] = *(int *)(iVar4 + 4);
      param_1[0xe] = iVar7;
      *(int *)(iVar4 + 4) = iVar7;
      sub_10003080(param_1,param_2);
      iVar7 = *(int *)(iVar4 + 8);
      param_1[0xe] = iVar7;
      param_2[0xe] = iVar1;
      *(int *)(iVar4 + 8) = iVar1;
      if (local_4 == 0) {
        iVar5 = *(int *)(iVar4 + 0x1c);
        local_4 = iVar4;
      }
      else {
        *(int *)(local_4 + 8) = iVar1;
        iVar5 = *(int *)(iVar4 + 0x1c);
      }
    }
    else {
      iVar2 = *(int *)(iVar4 + 8);
      if ((iVar2 < iVar7) || (iVar1 <= iVar2)) {
        if ((iVar7 < iVar5) && (iVar5 <= iVar1)) {
          param_2[0xe] = *(int *)(iVar4 + 4);
          *(int *)(iVar4 + 4) = iVar7;
          param_1[0xe] = iVar7;
          if (local_4 != 0) {
            *(undefined4 *)(local_4 + 8) = *(undefined4 *)(iVar4 + 8);
          }
LAB_1000356a:
          sub_10003080(param_1,param_2);
          return;
        }
      }
      else {
        param_1[0xe] = iVar2;
        param_2[0xe] = iVar1;
        *(int *)(iVar4 + 8) = iVar1;
        iVar7 = iVar2;
        local_4 = iVar4;
      }
      iVar5 = *(int *)(iVar4 + 0x1c);
    }
    iVar4 = iVar5;
    if (iVar5 == 0) {
      sub_10003080(param_1,param_2);
      return;
    }
  } while( true );
}



// 0x10003580 sub_10003580

void sub_10003580(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  byte *pbVar8;
  undefined4 uVar9;
  byte *pbVar10;
  undefined4 local_cc;
  byte local_c0 [4];
  byte local_bc [68];
  int local_78;
  byte local_40 [8];
  int local_38;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_cc = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_1000365c;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_cc = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_cc = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_cc = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_1000365c:
  sub_10002f40(local_c0,param_1,local_cc,uVar9);
  sub_10002f40(local_bc + 0x3c,param_1,local_cc,uVar7);
  sub_10002f40(local_40,param_1,uVar7,uVar9);
  if (uVar4 <= uVar6) {
    pbVar8 = local_bc + 0x3c;
    pbVar10 = local_c0;
  }
  else {
    pbVar8 = local_c0;
    pbVar10 = local_bc + 0x3c;
  }
  DAT_1014e54c = *(int *)(pbVar8 + 4) * DAT_10085160 + DAT_10085154;
  DAT_10067a04 = DAT_1014e4f8 + *(int *)(pbVar8 + 4) * DAT_10085158 * 2;
  for (iVar5 = local_78; iVar5 != 0; iVar5 = iVar5 + -1) {
    DAT_1014e538 = DAT_10067a04;
    if ((DAT_1014e4f0 == 0) || ((pbVar8[4] & 1) != 0)) {
      sub_10003330(pbVar8,pbVar10);
    }
    sub_10002e80(pbVar8);
    sub_10002e80(pbVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
  }
  iVar5 = local_38;
  if (uVar4 <= uVar6) {
    pbVar10 = local_40;
    pbVar8 = local_c0;
  }
  else {
    pbVar10 = local_c0;
    pbVar8 = local_40;
  }
  for (; iVar5 != 0; iVar5 = iVar5 + -1) {
    DAT_1014e538 = DAT_10067a04;
    if ((DAT_1014e4f0 == 0) || ((pbVar10[4] & 1) != 0)) {
      sub_10003330(pbVar10,pbVar8);
    }
    sub_10002e80(pbVar10);
    sub_10002e80(pbVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
  }
  DAT_1014e538 = DAT_10067a04;
  DAT_10067a04 = DAT_1014e538;
  return;
}



// 0x100037f0 sub_100037f0

void sub_100037f0(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  undefined1 *puVar8;
  undefined4 uVar9;
  undefined1 *puVar10;
  undefined4 local_cc;
  undefined1 local_c0 [64];
  undefined1 local_80 [8];
  int local_78;
  undefined1 local_40 [8];
  int local_38;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_cc = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_100038cc;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_cc = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_cc = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_cc = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_100038cc:
  sub_10002f40(local_c0,param_1,local_cc,uVar9);
  sub_10002f40(local_80,param_1,local_cc,uVar7);
  sub_10002f40(local_40,param_1,uVar7,uVar9);
  sub_1002940e();
  if (uVar4 <= uVar6) {
    puVar8 = local_80;
    puVar10 = local_c0;
  }
  else {
    puVar8 = local_c0;
    puVar10 = local_80;
  }
  DAT_1014e54c = *(int *)(puVar8 + 4) * DAT_10085160 + DAT_10085154;
  for (iVar5 = local_78; iVar5 != 0; iVar5 = iVar5 + -1) {
    sub_10003330(puVar8,puVar10);
    sub_10029411(puVar8);
    sub_10029411(puVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
  }
  iVar5 = local_38;
  if (uVar4 <= uVar6) {
    puVar10 = local_40;
    puVar8 = local_c0;
  }
  else {
    puVar10 = local_c0;
    puVar8 = local_40;
  }
  for (; iVar5 != 0; iVar5 = iVar5 + -1) {
    sub_10003330(puVar10,puVar8);
    sub_10029411(puVar10);
    sub_10029411(puVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
  }
  sub_1002940e();
  return;
}



// 0x100039f0 sub_100039f0

void sub_100039f0(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  undefined4 *puVar8;
  undefined4 uVar9;
  undefined4 *puVar10;
  uint uVar11;
  undefined4 uVar12;
  undefined4 uVar13;
  undefined4 uVar14;
  undefined4 uVar15;
  undefined4 local_cc;
  undefined4 local_c0 [16];
  undefined4 local_80 [2];
  int local_78;
  undefined4 local_40 [2];
  int iStack_38;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_cc = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_10003acc;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_cc = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_cc = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_cc = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_10003acc:
  sub_10002f40(local_c0,param_1,local_cc,uVar9);
  sub_10002f40(local_80,param_1,local_cc,uVar7);
  sub_10002f40(local_40,param_1,uVar7,uVar9);
  if (uVar4 <= uVar6) {
    puVar8 = local_80;
    puVar10 = local_c0;
  }
  else {
    puVar8 = local_c0;
    puVar10 = local_80;
  }
  DAT_1014e54c = puVar8[1] * DAT_10085160 + DAT_10085154;
  DAT_10067a04 = DAT_1014e4f8 + puVar8[1] * DAT_10085158 * 2;
  for (iVar5 = local_78; iVar5 != 0; iVar5 = iVar5 + -1) {
    DAT_1014e538 = DAT_10067a04;
    if (DAT_1014e4f0 == 0) {
      uVar7 = puVar10[0xd];
      uVar9 = puVar10[0xc];
      uVar15 = puVar10[0xb];
      uVar14 = puVar8[0xd];
      uVar13 = puVar8[0xc];
      uVar12 = puVar8[0xb];
      uVar11 = puVar8[1];
LAB_10003bb5:
      (*DAT_100679ac)(*puVar8,*puVar10,uVar11,uVar12,uVar13,uVar14,uVar15,uVar9,uVar7);
    }
    else {
      uVar11 = puVar8[1];
      if ((uVar11 & 1) != 0) {
        uVar7 = puVar10[0xd];
        uVar9 = puVar10[0xc];
        uVar15 = puVar10[0xb];
        uVar14 = puVar8[0xd];
        uVar13 = puVar8[0xc];
        uVar12 = puVar8[0xb];
        goto LAB_10003bb5;
      }
    }
    sub_10002e80(puVar8);
    sub_10002e80(puVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
  }
  iVar5 = iStack_38;
  if (uVar4 <= uVar6) {
    puVar10 = local_40;
    puVar8 = local_c0;
  }
  else {
    puVar10 = local_c0;
    puVar8 = local_40;
  }
  do {
    if (iVar5 == 0) {
      DAT_1014e538 = DAT_10067a04;
      DAT_10067a04 = DAT_1014e538;
      return;
    }
    DAT_1014e538 = DAT_10067a04;
    if (DAT_1014e4f0 == 0) {
      uVar7 = puVar8[0xd];
      uVar9 = puVar8[0xc];
      uVar15 = puVar8[0xb];
      uVar14 = puVar10[0xd];
      uVar13 = puVar10[0xc];
      uVar12 = puVar10[0xb];
      uVar4 = puVar10[1];
LAB_10003c7f:
      (*DAT_100679ac)(*puVar10,*puVar8,uVar4,uVar12,uVar13,uVar14,uVar15,uVar9,uVar7);
    }
    else {
      uVar4 = puVar10[1];
      if ((uVar4 & 1) != 0) {
        uVar7 = puVar8[0xd];
        uVar9 = puVar8[0xc];
        uVar15 = puVar8[0xb];
        uVar14 = puVar10[0xd];
        uVar13 = puVar10[0xc];
        uVar12 = puVar10[0xb];
        goto LAB_10003c7f;
      }
    }
    sub_10002e80(puVar10);
    sub_10002e80(puVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
    iVar5 = iVar5 + -1;
  } while( true );
}



// 0x10003ce0 sub_10003ce0

void sub_10003ce0(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  undefined4 *puVar8;
  undefined4 uVar9;
  undefined4 *puVar10;
  undefined4 local_cc;
  undefined4 local_c0 [16];
  undefined4 local_80 [2];
  int local_78;
  undefined4 local_40 [2];
  int iStack_38;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_cc = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_10003dbc;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_cc = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_cc = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_cc = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_10003dbc:
  sub_10002f40(local_c0,param_1,local_cc,uVar9);
  sub_10002f40(local_80,param_1,local_cc,uVar7);
  sub_10002f40(local_40,param_1,uVar7,uVar9);
  sub_1002940e();
  if (uVar4 <= uVar6) {
    puVar8 = local_80;
    puVar10 = local_c0;
  }
  else {
    puVar8 = local_c0;
    puVar10 = local_80;
  }
  DAT_1014e54c = puVar8[1] * DAT_10085160 + DAT_10085154;
  for (iVar5 = local_78; iVar5 != 0; iVar5 = iVar5 + -1) {
    (*DAT_100679bc)(*puVar8,*puVar10,puVar8[1],puVar8[4],puVar8[5],puVar8[6],puVar10[4],puVar10[5],
                    puVar10[6]);
    sub_10029411(puVar8);
    sub_10029411(puVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
  }
  iVar5 = iStack_38;
  if (uVar4 <= uVar6) {
    puVar10 = local_40;
    puVar8 = local_c0;
  }
  else {
    puVar10 = local_c0;
    puVar8 = local_40;
  }
  for (; iVar5 != 0; iVar5 = iVar5 + -1) {
    (*DAT_100679bc)(*puVar10,*puVar8,puVar10[1],puVar10[4],puVar10[5],puVar10[6],puVar8[4],puVar8[5]
                    ,puVar8[6]);
    sub_10029411(puVar10);
    sub_10029411(puVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
  }
  sub_1002940e();
  return;
}



// 0x10003f30 DRV_RenderWorldPoly

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall
DRV_RenderWorldPoly(float *param_1,int param_2,int param_3,int param_4,short *param_5,uint param_6)

{
  float fVar1;
  float fVar2;
  byte bVar3;
  int iVar4;
  float *pfVar5;
  uint uVar6;
  float *pfVar7;
  float *pfVar8;
  int local_70;
  float local_6c [9];
  float local_48 [9];
  float local_24 [9];
  
  if (DAT_1002c030 == 0) {
    return 1;
  }
  DAT_1014e528 = DAT_1002e450;
  fVar2 = (param_1[0xc] - param_1[3]) / *(float *)(param_4 + 8);
  fVar1 = (param_1[0xd] - param_1[4]) / *(float *)(param_4 + 0xc);
  fVar1 = (fVar2 * fVar2 + fVar1 * fVar1) /
          ((param_1[9] - *param_1) * (param_1[9] - *param_1) +
          (param_1[10] - param_1[1]) * (param_1[10] - param_1[1]));
  if (_DAT_1002a23c < fVar1) {
    if (_DAT_1002a238 < fVar1) {
      bVar3 = 2;
      if (_DAT_1002a234 < fVar1) {
        bVar3 = 3;
      }
    }
    else {
      bVar3 = 1;
    }
  }
  else {
    bVar3 = 0;
  }
  if (*(int *)(param_3 + 0xc) <= (int)(uint)bVar3) {
    bVar3 = (char)*(int *)(param_3 + 0xc) - 1;
  }
  uVar6 = (uint)bVar3;
  DAT_1014e4f4 = *(int *)(param_3 + 4) >> (bVar3 & 0x1f);
  _DAT_1014e4e4 = *(int *)(param_3 + 8) >> (bVar3 & 0x1f);
  DAT_1014e5ac = DAT_1014e4f4 + -1;
  DAT_1014e5b0 = _DAT_1014e4e4 + -1;
  sub_10004490(uVar6,*(undefined4 *)(param_4 + 8),*(undefined4 *)(param_4 + 0xc));
  _DAT_1014e55c = param_3;
  DAT_1014e594 = param_5;
  if (DAT_100851f0 == 0) {
    DAT_1014e508 = *(undefined4 *)(param_3 + 0x18 + uVar6 * 4);
    _DAT_1014e4e8 = DAT_1014e5ac << 0x10 | 0xffff;
  }
  else {
    DAT_1014e5a0 = *(undefined4 *)(param_3 + 0x18 + uVar6 * 4);
    DAT_1014e4c4 = *(undefined4 *)(*(int *)(param_3 + 0x58) + 0x18);
  }
  _DAT_1014e4a0 = -uVar6 + 4;
  _DAT_10067ab8 = -uVar6 + 0xc;
  _DAT_10067ab0 = 0x14 - uVar6;
  _DAT_10067ab4 = _DAT_10067ab0 >> 0x1f;
  _DAT_10067abc = _DAT_10067ab8 >> 0x1f;
  if (param_5 == (short *)0x0) {
    DAT_1014e4e0 = (-(uint)(DAT_10067b28 != 3) & 0xfffffffe) + 3;
  }
  else {
    _DAT_1014e5a4 = (*param_5 + -2) * 3;
    DAT_1014e5bc = (int)*param_5;
    _DAT_1014e52c = *(undefined4 *)(param_5 + 6);
    DAT_1014e4e0 = (DAT_10067b28 != 3) - 1 & 2;
  }
  DAT_1014e5c8 = 0;
  DAT_1014e554 = param_6 & 1;
  DAT_1014e4ac = _DAT_10067ab0;
  DAT_1014e4b8 = _DAT_10067ab8;
  DAT_1014e568 = bVar3;
  if ((DAT_10067b28 != 1) && (DAT_10067b28 != 3)) {
    DAT_1014e4f0 = 0;
    if (DAT_100851f0 == 0) {
      if (DAT_10085178 == 0x3e0) {
        DAT_100679ac = sub_1000ee00;
        if (param_1[8] <= _DAT_1002a22c) {
          DAT_100679ac = sub_1000cc50;
        }
      }
      else {
        DAT_100679ac = sub_100170a0;
        if (param_1[8] <= _DAT_1002a22c) {
          DAT_100679ac = sub_10014ed0;
        }
      }
      DAT_1014e4f0 = 1;
      if (param_2 == 3) {
        pfVar5 = param_1;
        pfVar7 = local_6c;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        pfVar5 = param_1 + 9;
        pfVar7 = local_48;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        pfVar5 = param_1 + 0x12;
        pfVar7 = local_24;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        sub_100039f0(local_6c);
        DAT_1014e4f0 = 0;
        return 1;
      }
      local_70 = param_2 + -2;
      if (0 < local_70) {
        pfVar5 = param_1 + 0x12;
        do {
          pfVar7 = param_1;
          pfVar8 = local_6c;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          pfVar7 = pfVar5 + -9;
          pfVar8 = local_48;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          pfVar7 = pfVar5;
          pfVar8 = local_24;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          sub_100039f0(local_6c);
          pfVar5 = pfVar5 + 9;
          local_70 = local_70 + -1;
        } while (local_70 != 0);
      }
    }
    else {
      if (_DAT_1002a230 <= param_1[8]) {
        DAT_100679bc = sub_10026c40;
        if (*(int *)(*(int *)(param_3 + 0x58) + 0x10) != 0x11) {
          DAT_100679bc = sub_10025a35;
        }
      }
      else {
        uVar6 = __ftol();
        DAT_100679bc = sub_1002808d;
        DAT_10067ad0._0_4_ = uVar6 << 0x10 | uVar6;
        DAT_10067ad0._4_4_ = (uint)DAT_10067ad0;
      }
      if (param_2 == 3) {
        pfVar5 = param_1;
        pfVar7 = local_6c;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        pfVar5 = param_1 + 9;
        pfVar7 = local_48;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        pfVar5 = param_1 + 0x12;
        pfVar7 = local_24;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar7 = *pfVar5;
          pfVar5 = pfVar5 + 1;
          pfVar7 = pfVar7 + 1;
        }
        sub_10003ce0(local_6c);
        DAT_1014e4f0 = 0;
        return 1;
      }
      local_70 = param_2 + -2;
      if (0 < local_70) {
        pfVar5 = param_1 + 0x12;
        do {
          pfVar7 = param_1;
          pfVar8 = local_6c;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          pfVar7 = pfVar5 + -9;
          pfVar8 = local_48;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          pfVar7 = pfVar5;
          pfVar8 = local_24;
          for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
            *pfVar8 = *pfVar7;
            pfVar7 = pfVar7 + 1;
            pfVar8 = pfVar8 + 1;
          }
          sub_10003ce0(local_6c);
          pfVar5 = pfVar5 + 9;
          local_70 = local_70 + -1;
        } while (local_70 != 0);
        DAT_1014e4f0 = 0;
        return 1;
      }
    }
    DAT_1014e4f0 = 0;
    return 1;
  }
  if (param_2 != 3) {
    local_70 = param_2 + -2;
    if (0 < local_70) {
      pfVar5 = param_1 + 0x12;
      do {
        pfVar7 = param_1;
        pfVar8 = local_6c;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar8 = *pfVar7;
          pfVar7 = pfVar7 + 1;
          pfVar8 = pfVar8 + 1;
        }
        pfVar7 = pfVar5 + -9;
        pfVar8 = local_48;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar8 = *pfVar7;
          pfVar7 = pfVar7 + 1;
          pfVar8 = pfVar8 + 1;
        }
        pfVar7 = pfVar5;
        pfVar8 = local_24;
        for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
          *pfVar8 = *pfVar7;
          pfVar7 = pfVar7 + 1;
          pfVar8 = pfVar8 + 1;
        }
        if (DAT_100851f0 == 0) {
          sub_10003580(local_6c);
        }
        else {
          sub_100037f0(local_6c);
        }
        pfVar5 = pfVar5 + 9;
        local_70 = local_70 + -1;
      } while (local_70 != 0);
    }
    return 1;
  }
  pfVar5 = param_1;
  pfVar7 = local_6c;
  for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pfVar7 = *pfVar5;
    pfVar5 = pfVar5 + 1;
    pfVar7 = pfVar7 + 1;
  }
  pfVar5 = param_1 + 9;
  pfVar7 = local_48;
  for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pfVar7 = *pfVar5;
    pfVar5 = pfVar5 + 1;
    pfVar7 = pfVar7 + 1;
  }
  pfVar5 = param_1 + 0x12;
  pfVar7 = local_24;
  for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
    *pfVar7 = *pfVar5;
    pfVar5 = pfVar5 + 1;
    pfVar7 = pfVar7 + 1;
  }
  if (DAT_100851f0 != 0) {
    sub_100037f0(local_6c);
    return 1;
  }
  sub_10003580(local_6c);
  return 1;
}



// 0x10004490 sub_10004490

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10004490(byte param_1,float param_2,float param_3)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  float10 fVar13;
  float10 extraout_ST0;
  
  pfVar1 = (float *)(DAT_1014e528 + 0x94);
  pfVar2 = (float *)(DAT_1014e528 + 0x84);
  fVar13 = (float10)sub_10006fd0();
  fVar3 = (float)((float10)_DAT_1002a228 / (((float10)*pfVar1 - fVar13) * (float10)*pfVar2));
  fVar4 = _DAT_1002a228 / *pfVar2;
  fVar5 = _DAT_1002a228 / param_2;
  fVar6 = _DAT_1002a228 / param_3;
  fVar7 = _DAT_1002a228 / (float)(1 << (param_1 & 0x1f));
  sub_10018290(&DAT_100679e0);
  sub_10018290(&DAT_100679f0);
  sub_10006ff0(fVar5);
  sub_10006ff0(fVar6);
  fVar5 = fVar7 * *(float *)(DAT_1014e528 + 0x7c) * fVar4;
  DAT_1014e530 = _DAT_100679a0 * fVar5;
  DAT_1014e598 = _DAT_10067990 * fVar5;
  fVar5 = fVar7 * *(float *)(DAT_1014e528 + 0x80) * fVar4;
  DAT_1014e534 = -(_DAT_100679a4 * fVar5);
  DAT_1014e590 = -(_DAT_10067994 * fVar5);
  _DAT_1014e5c4 = param_2;
  _DAT_1014e5b8 = param_3;
  DAT_10067a88._0_4_ = param_3;
  DAT_10067a88._4_4_ = param_2;
  DAT_1014e584 = (_DAT_100679a8 * fVar7 * fVar4 - DAT_1014e530 * *(float *)(DAT_1014e528 + 0x6c)) -
                 DAT_1014e534 * *(float *)(DAT_1014e528 + 0x70);
  DAT_1014e570 = (_DAT_10067998 * fVar7 * fVar4 - DAT_1014e598 * *(float *)(DAT_1014e528 + 0x6c)) -
                 DAT_1014e590 * *(float *)(DAT_1014e528 + 0x70);
  sub_10006ff0(fVar7);
  sub_10006fd0();
  DAT_1014e4d8 = __ftol();
  sub_10006fd0();
  iVar9 = __ftol();
  DAT_1014e4dc = (*(int *)(DAT_1014e528 + 0x18) << 0x10) >> (param_1 & 0x1f);
  sub_10006fd0();
  DAT_1014e558 = __ftol();
  sub_10006fd0();
  iVar10 = __ftol();
  iVar8 = DAT_1014e528;
  DAT_1014e4ec = iVar9 - DAT_1014e4dc;
  _DAT_1014e550 = (*(int *)(DAT_1014e528 + 0x1c) << 0x10) >> (param_1 & 0x1f);
  DAT_1014e560 = iVar10 - _DAT_1014e550;
  iVar9 = __ftol();
  DAT_1014e4dc = iVar9;
  iVar10 = __ftol();
  DAT_10067a80._0_4_ = DAT_1014e560;
  DAT_10067aa0._4_4_ = DAT_1014e4d8 - iVar9;
  DAT_10067aa0._0_4_ = DAT_1014e558 - iVar10;
  DAT_10067a80._4_4_ = DAT_1014e4ec;
  _DAT_1014e4a8 = (int)DAT_10067aa0;
  _DAT_1014e550 = iVar10;
  _DAT_1014e59c = DAT_10067aa0._4_4_;
  iVar11 = __ftol();
  DAT_1014e4d8 = DAT_1014e4d8 + iVar11;
  iVar11 = __ftol();
  DAT_1014e558 = DAT_1014e558 + iVar11;
  iVar11 = __ftol();
  DAT_1014e4dc = iVar9 + iVar11;
  iVar12 = __ftol();
  DAT_10067aa8._0_4_ = iVar10 + iVar12;
  DAT_10067aa8._4_4_ = iVar9 + iVar11;
  _DAT_1014e550 = (int)DAT_10067aa8;
  iVar9 = __ftol();
  DAT_1014e4bc = iVar9 >> (param_1 & 0x1f);
  iVar9 = __ftol();
  DAT_1014e4c0 = iVar9 >> (param_1 & 0x1f);
  DAT_1014e5b4 = 1;
  _DAT_10067a38 = DAT_1014e5ac << 0x10;
  if (2 < DAT_1014e4f4) {
    do {
      DAT_1014e5b4 = DAT_1014e5b4 + 1;
    } while (1 << ((byte)DAT_1014e5b4 & 0x1f) < DAT_1014e4f4);
  }
  DAT_1014e564 = DAT_1014e5b0 << ((byte)DAT_1014e5b4 & 0x1f);
  _DAT_1014e5a8 = DAT_1014e564 << 0x10;
  _DAT_10067b10 = 0x10 - DAT_1014e5b4;
  _DAT_10067b14 = _DAT_10067b10 >> 0x1f;
  DAT_1014e53c = *(float *)(iVar8 + 0x98) * *(float *)(iVar8 + 0x7c) * fVar3;
  DAT_1014e540 = -(*(float *)(iVar8 + 0x9c) * *(float *)(iVar8 + 0x80) * fVar3);
  DAT_1014e518 = (fVar3 * *(float *)(iVar8 + 0xa0) - DAT_1014e53c * *(float *)(iVar8 + 0x6c)) -
                 DAT_1014e540 * *(float *)(iVar8 + 0x70);
  _DAT_1014e4cc = DAT_1014e530 * _DAT_1002a244;
  DAT_1014e578 = DAT_1014e598 * _DAT_1002a244;
  DAT_1014e4a4 = DAT_1014e53c * _DAT_1002a244;
  _DAT_10067a3c = _DAT_10067a38;
  DAT_10067af0._0_4_ = __ftol();
  DAT_10067af0._4_4_ = (undefined4)DAT_10067af0;
  DAT_10067a68._4_4_ = DAT_1014e530;
  _DAT_10067a20 = DAT_1014e578;
  DAT_10067a68._0_4_ = DAT_1014e598;
  DAT_1014e520._4_4_ = DAT_1014e534;
  _DAT_10067a24 = (float)extraout_ST0;
  DAT_1014e520._0_4_ = DAT_1014e590;
  DAT_10067a48._4_4_ = DAT_1014e584;
  DAT_10067a48._0_4_ = DAT_1014e570;
  return;
}



// 0x100049a0 sub_100049a0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100049a0(float *param_1)

{
  float fVar1;
  
  fVar1 = param_1[3];
  param_1[7] = param_1[7] + param_1[0xe];
  param_1[8] = param_1[8] + param_1[0xf];
  param_1[9] = param_1[9] + param_1[0x10];
  param_1[6] = param_1[6] + param_1[0xd];
  param_1[5] = param_1[5] + param_1[0xc];
  param_1[4] = param_1[4] + param_1[0xb];
  param_1[3] = fVar1 + param_1[10];
  *param_1 = ((fVar1 + param_1[10]) - _DAT_1002e324) + DAT_1002e320;
  *param_1 = (float)((int)*param_1 - (int)DAT_1002e320);
  param_1[1] = (float)((int)param_1[1] + 1);
  param_1[2] = (float)((int)param_1[2] + -1);
  return;
}



// 0x10004a10 sub_10004a10

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10004a10(float *param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  
  fVar1 = param_1[3];
  fVar2 = param_1[7];
  fVar3 = param_1[8];
  fVar4 = param_1[9];
  param_1[7] = fVar2 + param_1[0xe];
  fVar2 = fVar2 + param_1[0xe] + DAT_1002e320;
  param_1[9] = fVar4 + param_1[0x10];
  fVar4 = fVar4 + param_1[0x10] + DAT_1002e320;
  param_1[8] = fVar3 + param_1[0xf];
  fVar5 = DAT_1002e320;
  fVar3 = fVar3 + param_1[0xf] + DAT_1002e320;
  param_1[6] = param_1[6] + param_1[0xd];
  param_1[5] = param_1[5] + param_1[0xc];
  param_1[4] = param_1[4] + param_1[0xb];
  param_1[3] = fVar1 + param_1[10];
  fVar1 = (fVar1 + param_1[10]) - _DAT_1002e324;
  param_1[0x11] = (float)((int)fVar2 - (int)fVar5 & 0xfc);
  param_1[0x12] = (float)((int)fVar3 - (int)fVar5 & 0xfc);
  fVar1 = fVar1 + DAT_1002e320;
  param_1[0x13] = (float)((int)fVar4 - (int)fVar5 & 0xfc);
  *param_1 = fVar1;
  *param_1 = (float)((int)*param_1 - (int)fVar5);
  param_1[1] = (float)((int)param_1[1] + 1);
  param_1[2] = (float)((int)param_1[2] + -1);
  return;
}



// 0x10004ae0 sub_10004ae0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10004ae0(float *param_1,int param_2,int param_3,int param_4)

{
  float *pfVar1;
  int iVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  
  fVar4 = DAT_1002e320;
  fVar3 = (*(float *)(param_2 + 4 + param_3 * 0x24) - _DAT_1002e324) + DAT_1002e320;
  iVar2 = (int)((*(float *)(param_2 + 4 + param_4 * 0x24) - _DAT_1002e324) + DAT_1002e320) -
          (int)DAT_1002e320;
  *param_1 = (*(float *)(param_2 + param_3 * 0x24) - _DAT_1002e324) + DAT_1002e320;
  fVar3 = (float)((int)fVar3 - (int)fVar4);
  *param_1 = (float)((int)*param_1 - (int)fVar4);
  fVar5 = (float)(iVar2 - (int)fVar3);
  param_1[2] = fVar5;
  fVar4 = _DAT_1002a228;
  if (0 < (int)fVar5) {
    fVar4 = _DAT_1002a228 / (float)(int)fVar5;
  }
  param_1[1] = fVar3;
  fVar3 = *(float *)(param_2 + param_3 * 0x24);
  iVar2 = param_2 + param_3 * 0x24;
  pfVar1 = (float *)(param_2 + param_4 * 0x24);
  param_1[3] = fVar3;
  param_1[10] = (*pfVar1 - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0xc);
  param_1[4] = fVar3;
  param_1[0xb] = (pfVar1[3] - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x10);
  param_1[5] = fVar3;
  param_1[0xc] = (pfVar1[4] - fVar3) * fVar4;
  fVar3 = (_DAT_1002a228 / *(float *)(iVar2 + 8)) * _DAT_1002a250;
  param_1[6] = fVar3;
  param_1[0xd] = ((_DAT_1002a228 / pfVar1[2]) * _DAT_1002a250 - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x14);
  param_1[7] = fVar3;
  param_1[0xe] = (pfVar1[5] - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x18);
  param_1[8] = fVar3;
  param_1[0xf] = (pfVar1[6] - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x1c);
  param_1[9] = fVar3;
  param_1[0x10] = (pfVar1[7] - fVar3) * fVar4;
  return;
}



// 0x10004c40 sub_10004c40

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10004c40(float *param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  int iVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  uint uVar6;
  float10 extraout_ST0;
  float10 extraout_ST0_00;
  
  fVar4 = DAT_1002e320;
  fVar3 = (*(float *)(param_2 + 4 + param_3 * 0x24) - _DAT_1002e324) + DAT_1002e320;
  iVar2 = (int)((*(float *)(param_2 + 4 + param_4 * 0x24) - _DAT_1002e324) + DAT_1002e320) -
          (int)DAT_1002e320;
  *param_1 = (*(float *)(param_2 + param_3 * 0x24) - _DAT_1002e324) + DAT_1002e320;
  fVar3 = (float)((int)fVar3 - (int)fVar4);
  *param_1 = (float)((int)*param_1 - (int)fVar4);
  fVar5 = (float)(iVar2 - (int)fVar3);
  param_1[2] = fVar5;
  fVar4 = _DAT_1002a228;
  if (0 < (int)fVar5) {
    fVar4 = _DAT_1002a228 / (float)(int)fVar5;
  }
  param_1[1] = fVar3;
  fVar3 = *(float *)(param_2 + param_3 * 0x24);
  iVar2 = param_2 + param_3 * 0x24;
  param_1[3] = fVar3;
  iVar1 = param_2 + param_4 * 0x24;
  param_1[10] = (*(float *)(param_2 + param_4 * 0x24) - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0xc);
  param_1[4] = fVar3;
  param_1[0xb] = (*(float *)(iVar1 + 0xc) - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x10);
  param_1[5] = fVar3;
  param_1[0xc] = (*(float *)(iVar1 + 0x10) - fVar3) * fVar4;
  fVar3 = (_DAT_1002a228 / *(float *)(iVar2 + 8)) * _DAT_1002a250;
  param_1[6] = fVar3;
  param_1[0xd] = ((_DAT_1002a228 / *(float *)(iVar1 + 8)) * _DAT_1002a250 - fVar3) * fVar4;
  fVar3 = *(float *)(iVar2 + 0x14);
  param_1[7] = fVar3;
  param_1[0xe] = (*(float *)(iVar1 + 0x14) - fVar3) * fVar4;
  uVar6 = __ftol();
  param_1[0x11] = (float)(uVar6 & 0xfc);
  fVar3 = *(float *)(iVar2 + 0x18);
  param_1[8] = fVar3;
  param_1[0xf] = (float)(((float10)*(float *)(iVar1 + 0x18) - (float10)fVar3) * extraout_ST0);
  uVar6 = __ftol();
  param_1[0x12] = (float)(uVar6 & 0xfc);
  fVar3 = *(float *)(iVar2 + 0x1c);
  param_1[9] = fVar3;
  param_1[0x10] = (float)(((float10)*(float *)(iVar1 + 0x1c) - (float10)fVar3) * extraout_ST0_00);
  uVar6 = __ftol();
  param_1[0x13] = (float)(uVar6 & 0xfc);
  return;
}



// 0x10004dd0 sub_10004dd0

void sub_10004dd0(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  byte *pbVar8;
  undefined4 uVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  undefined4 local_d8;
  byte local_cc [4];
  byte local_c8 [72];
  int local_80;
  byte local_44 [8];
  int iStack_3c;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_d8 = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_10004eac;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_d8 = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_d8 = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_d8 = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_10004eac:
  sub_10004ae0(local_cc,param_1,local_d8,uVar9);
  sub_10004ae0(local_c8 + 0x40,param_1,local_d8,uVar7);
  sub_10004ae0(local_44,param_1,uVar7,uVar9);
  if (uVar4 <= uVar6) {
    pbVar8 = local_c8 + 0x40;
    pbVar10 = local_cc;
  }
  else {
    pbVar8 = local_cc;
    pbVar10 = local_c8 + 0x40;
  }
  DAT_1014e54c = *(int *)(pbVar8 + 4) * DAT_10085160 + DAT_10085154;
  DAT_10067a04 = DAT_1014e4f8 + *(int *)(pbVar8 + 4) * DAT_10085158 * 2;
  for (iVar5 = local_80; iVar5 != 0; iVar5 = iVar5 + -1) {
    DAT_1014e538 = DAT_10067a04;
    pbVar11 = pbVar8;
    pbVar12 = pbVar10;
    if (DAT_1014e4f0 == 0) {
      if (*(int *)pbVar10 < *(int *)pbVar8) {
LAB_10004f71:
        pbVar11 = pbVar10;
        pbVar12 = pbVar8;
      }
LAB_10004f73:
      (*DAT_10067980)(pbVar11,pbVar12);
    }
    else if ((pbVar8[4] & 1) != 0) {
      if (*(int *)pbVar10 < *(int *)pbVar8) goto LAB_10004f71;
      goto LAB_10004f73;
    }
    sub_100049a0(pbVar8);
    sub_100049a0(pbVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
  }
  iVar5 = iStack_3c;
  if (uVar4 <= uVar6) {
    pbVar10 = local_44;
    pbVar8 = local_cc;
  }
  else {
    pbVar10 = local_cc;
    pbVar8 = local_44;
  }
  do {
    if (iVar5 == 0) {
      DAT_1014e538 = DAT_10067a04;
      DAT_10067a04 = DAT_1014e538;
      return;
    }
    DAT_1014e538 = DAT_10067a04;
    pbVar11 = pbVar10;
    pbVar12 = pbVar8;
    if (DAT_1014e4f0 == 0) {
      if (*(int *)pbVar8 < *(int *)pbVar10) {
LAB_1000500f:
        pbVar11 = pbVar8;
        pbVar12 = pbVar10;
      }
LAB_10005011:
      (*DAT_10067980)(pbVar11,pbVar12);
    }
    else if ((pbVar10[4] & 1) != 0) {
      if (*(int *)pbVar8 < *(int *)pbVar10) goto LAB_1000500f;
      goto LAB_10005011;
    }
    sub_100049a0(pbVar10);
    sub_100049a0(pbVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
    iVar5 = iVar5 + -1;
  } while( true );
}



// 0x10005070 sub_10005070

void sub_10005070(int param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined4 uVar7;
  byte *pbVar8;
  undefined4 uVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  undefined4 local_fc;
  byte local_f0 [4];
  byte local_ec [84];
  int local_98;
  byte local_50 [8];
  int iStack_48;
  
  fVar2 = *(float *)(param_1 + 0x28);
  fVar3 = *(float *)(param_1 + 0x4c);
  fVar1 = *(float *)(param_1 + 4);
  if (fVar2 <= fVar1) {
    if (fVar2 <= fVar3) {
      local_fc = 1;
      if (fVar1 < fVar3) {
        uVar4 = 2;
        uVar7 = 0;
        uVar9 = 2;
        uVar6 = 3;
        goto LAB_1000514c;
      }
      uVar6 = 2;
      uVar4 = 3;
      uVar7 = 2;
    }
    else {
      uVar6 = 1;
      local_fc = 2;
      uVar7 = 1;
      uVar4 = 0;
    }
    uVar9 = 0;
  }
  else if (fVar1 <= fVar3) {
    local_fc = 0;
    if (fVar3 <= fVar2) {
      uVar6 = 2;
      uVar4 = 1;
      uVar7 = 2;
      uVar9 = 1;
    }
    else {
      uVar6 = 1;
      uVar4 = 2;
      uVar7 = 1;
      uVar9 = 2;
    }
  }
  else {
    uVar4 = 1;
    uVar6 = 0;
    local_fc = 2;
    uVar7 = 0;
    uVar9 = 1;
  }
LAB_1000514c:
  sub_10004c40(local_f0,param_1,local_fc,uVar9);
  sub_10004c40(local_ec + 0x4c,param_1,local_fc,uVar7);
  sub_10004c40(local_50,param_1,uVar7,uVar9);
  if (uVar4 <= uVar6) {
    pbVar8 = local_ec + 0x4c;
    pbVar10 = local_f0;
  }
  else {
    pbVar8 = local_f0;
    pbVar10 = local_ec + 0x4c;
  }
  DAT_1014e54c = *(int *)(pbVar8 + 4) * DAT_10085160 + DAT_10085154;
  DAT_10067a04 = DAT_1014e4f8 + *(int *)(pbVar8 + 4) * DAT_10085158 * 2;
  for (iVar5 = local_98; iVar5 != 0; iVar5 = iVar5 + -1) {
    DAT_1014e538 = DAT_10067a04;
    pbVar11 = pbVar8;
    pbVar12 = pbVar10;
    if (DAT_1014e4f0 == 0) {
      if (*(int *)pbVar10 < *(int *)pbVar8) {
LAB_10005214:
        pbVar11 = pbVar10;
        pbVar12 = pbVar8;
      }
LAB_10005216:
      (*DAT_10067a00)(pbVar11,pbVar12);
    }
    else if ((pbVar8[4] & 1) != 0) {
      if (*(int *)pbVar10 < *(int *)pbVar8) goto LAB_10005214;
      goto LAB_10005216;
    }
    sub_10004a10(pbVar8);
    sub_10004a10(pbVar10);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
  }
  iVar5 = iStack_48;
  if (uVar4 <= uVar6) {
    pbVar10 = local_50;
    pbVar8 = local_f0;
  }
  else {
    pbVar10 = local_f0;
    pbVar8 = local_50;
  }
  do {
    if (iVar5 == 0) {
      DAT_1014e538 = DAT_10067a04;
      DAT_10067a04 = DAT_1014e538;
      return;
    }
    DAT_1014e538 = DAT_10067a04;
    pbVar11 = pbVar10;
    pbVar12 = pbVar8;
    if (DAT_1014e4f0 == 0) {
      if (*(int *)pbVar8 < *(int *)pbVar10) {
LAB_100052b2:
        pbVar11 = pbVar8;
        pbVar12 = pbVar10;
      }
LAB_100052b4:
      (*DAT_10067a00)(pbVar11,pbVar12);
    }
    else if ((pbVar10[4] & 1) != 0) {
      if (*(int *)pbVar8 < *(int *)pbVar10) goto LAB_100052b2;
      goto LAB_100052b4;
    }
    sub_10004a10(pbVar10);
    sub_10004a10(pbVar8);
    DAT_1014e54c = DAT_1014e54c + (DAT_10085160 / 2) * 2;
    DAT_10067a04 = DAT_1014e538 + DAT_10085158 * 2;
    iVar5 = iVar5 + -1;
  } while( true );
}



// 0x10005310 DRV_RenderMiscTexturePoly

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_RenderMiscTexturePoly(float *param_1,int param_2,int param_3,byte param_4)

{
  float fVar1;
  float fVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  float *pfVar6;
  float local_6c [4];
  float local_5c;
  float local_48 [4];
  float local_38;
  float local_24 [4];
  float local_14;
  
  if (DAT_1002c030 == 0) {
    return 1;
  }
  DAT_1014e568 = 0;
  DAT_1014e4f4 = *(int *)(param_3 + 4);
  _DAT_1014e4e4 = *(int *)(param_3 + 8);
  DAT_1014e5ac = DAT_1014e4f4 + -1;
  DAT_1014e5b0 = _DAT_1014e4e4 + -1;
  _DAT_1014e574 = (*(uint *)(param_3 + 0x60) & 0xff) >> 2 & 1;
  if (DAT_100851f0 != 0) {
    DAT_10067a30._0_4_ = (float)_DAT_1014e4e4;
    _DAT_10067a3c = DAT_1014e5ac * 0x10000;
    _DAT_10067a38 = DAT_1014e5b0 * 0x10000;
    DAT_10067a30._4_4_ = (float)DAT_1014e4f4;
    _DAT_10067b10 = 1;
    if (2 < DAT_1014e4f4) {
      do {
        _DAT_10067b10 = _DAT_10067b10 + 1;
      } while (1 << ((byte)_DAT_10067b10 & 0x1f) < DAT_1014e4f4);
    }
    _DAT_10067b10 = 0x10 - _DAT_10067b10;
    _DAT_10067b14 = _DAT_10067b10 >> 0x1f;
    DAT_1014e4c4 = *(undefined4 *)(*(int *)(param_3 + 0x58) + 0x18);
    DAT_1014e5a0 = *(undefined4 *)(param_3 + 0x18);
    DAT_1014e4f0 = 0;
    if ((*(uint *)(param_3 + 0x14) & 0x10000) == 0) {
      if ((param_4 & 4) == 0) {
        if ((param_4 & 8) == 0) {
          DAT_10067980 = sub_100228b2;
          if (_DAT_1014e574 == 0) {
            DAT_10067980 = sub_100223bf;
          }
        }
        else if (_DAT_1014e574 == 0) {
          DAT_10067980 = sub_10022568;
        }
        else {
          DAT_10067980 = sub_10022c14;
        }
      }
      else if ((param_4 & 8) == 0) {
        if (_DAT_1014e574 == 0) {
          DAT_10067980 = sub_1002270e;
        }
        else {
          DAT_10067980 = sub_10022a63;
        }
      }
      else if (_DAT_1014e574 == 0) {
        DAT_10067980 = sub_100215dc;
      }
      else {
        DAT_10067980 = sub_10022252;
      }
    }
    else if (*(int *)(param_3 + 0x5c) == 0) {
      DAT_10067980 = sub_10026a9b;
    }
    else {
      _DAT_1014e57c = *(undefined4 *)(*(int *)(param_3 + 0x5c) + 0x18);
      DAT_1014e4d4 = *(undefined4 *)(*(int *)(*(int *)(param_3 + 0x5c) + 0x58) + 0x18);
      if ((param_4 & 4) == 0) {
        if ((param_4 & 8) == 0) {
          DAT_10067980 = sub_100218eb;
        }
        else {
          DAT_10067980 = sub_10021cf0;
        }
      }
      else if ((param_4 & 8) == 0) {
        DAT_10067980 = sub_10021af0;
      }
      else {
        DAT_10067980 = sub_10021742;
      }
    }
    if (param_2 == 3) {
      pfVar4 = param_1;
      pfVar5 = local_24;
      for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      pfVar4 = param_1 + 9;
      pfVar5 = local_48;
      for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      pfVar4 = param_1 + 0x12;
      pfVar5 = local_6c;
      for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
        *pfVar5 = *pfVar4;
        pfVar4 = pfVar4 + 1;
        pfVar5 = pfVar5 + 1;
      }
      sub_10004dd0(local_6c);
      DAT_1014e4f0 = 0;
      return 1;
    }
    param_2 = param_2 + -2;
    if (param_2 < 1) {
      DAT_1014e4f0 = 0;
      DAT_1014e568 = 0;
      return 1;
    }
    pfVar4 = param_1 + 0x12;
    do {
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
      sub_10004dd0(local_6c);
      pfVar4 = pfVar4 + 9;
      param_2 = param_2 + -1;
    } while (param_2 != 0);
    DAT_1014e4f0 = 0;
    return 1;
  }
  iVar3 = 1;
  if (2 < DAT_1014e4f4) {
    do {
      iVar3 = iVar3 + 1;
    } while (1 << ((byte)iVar3 & 0x1f) < DAT_1014e4f4);
  }
  DAT_1014e564 = DAT_1014e5b0 << ((byte)iVar3 & 0x1f);
  DAT_1014e5b4 = 0x10 - iVar3;
  DAT_1014e56c = *(uint *)(param_3 + 0x18) >> 1;
  DAT_1014e4f0 = 0;
  if (DAT_10085178 != 0x3e0) {
    if (*(int *)(param_3 + 0x5c) == 0) {
      if ((param_4 & 4) == 0) {
        if ((param_4 & 8) == 0) {
          DAT_10067a00 = sub_100113b0;
          if (_DAT_1014e574 == 0) {
            DAT_10067a00 = sub_10010750;
          }
        }
        else if (_DAT_1014e574 == 0) {
          DAT_10067a00 = sub_10010b70;
        }
        else {
          DAT_10067a00 = sub_100117f0;
        }
        goto LAB_10005785;
      }
      if ((param_4 & 8) != 0) {
        if (_DAT_1014e574 == 0) {
          DAT_10067a00 = sub_1000fff0;
        }
        else {
          DAT_10067a00 = sub_10010390;
        }
        goto LAB_10005785;
      }
      if (_DAT_1014e574 == 0) {
        DAT_10067a00 = sub_10010f90;
        goto LAB_10005785;
      }
    }
    else {
      DAT_1014e4f0 = 1;
      if ((param_4 & 4) == 0) {
        if ((param_4 & 8) == 0) {
          DAT_10067a00 = sub_100113b0;
        }
        else {
          DAT_10067a00 = sub_100117f0;
        }
        goto LAB_10005785;
      }
      if ((param_4 & 8) != 0) {
        DAT_10067a00 = sub_10010390;
        goto LAB_10005785;
      }
    }
    DAT_10067a00 = sub_10011c30;
    goto LAB_10005785;
  }
  if (*(int *)(param_3 + 0x5c) == 0) {
    if ((param_4 & 4) == 0) {
      if ((param_4 & 8) != 0) {
        if (_DAT_1014e574 == 0) {
          DAT_10067a00 = sub_100088f0;
        }
        else {
          DAT_10067a00 = sub_10009570;
        }
        goto LAB_10005785;
      }
      if (_DAT_1014e574 == 0) {
        DAT_10067a00 = sub_100084d0;
        goto LAB_10005785;
      }
      goto LAB_1000569d;
    }
    if ((param_4 & 8) != 0) {
      if (_DAT_1014e574 == 0) {
        DAT_10067a00 = sub_10007d70;
      }
      else {
        DAT_10067a00 = sub_10008110;
      }
      goto LAB_10005785;
    }
    if (_DAT_1014e574 == 0) {
      DAT_10067a00 = sub_10008d10;
      goto LAB_10005785;
    }
  }
  else {
    DAT_1014e4f0 = 1;
    if ((param_4 & 4) == 0) {
      if ((param_4 & 8) != 0) {
        DAT_10067a00 = sub_10009570;
        goto LAB_10005785;
      }
LAB_1000569d:
      DAT_10067a00 = sub_10009130;
      goto LAB_10005785;
    }
    if ((param_4 & 8) != 0) {
      DAT_10067a00 = sub_10008110;
      goto LAB_10005785;
    }
  }
  DAT_10067a00 = sub_100099b0;
LAB_10005785:
  if (param_2 == 3) {
    fVar1 = (float)DAT_1014e5ac;
    pfVar4 = param_1;
    pfVar5 = local_6c;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    pfVar4 = param_1 + 9;
    pfVar5 = local_48;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    pfVar4 = param_1 + 0x12;
    pfVar5 = local_24;
    for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
      *pfVar5 = *pfVar4;
      pfVar4 = pfVar4 + 1;
      pfVar5 = pfVar5 + 1;
    }
    local_6c[3] = fVar1 * local_6c[3];
    fVar2 = (float)DAT_1014e5b0;
    local_5c = fVar2 * local_5c;
    local_48[3] = fVar1 * local_48[3];
    local_38 = fVar2 * local_38;
    local_24[3] = fVar1 * local_24[3];
    local_14 = fVar2 * local_14;
    sub_10005070(local_6c);
  }
  else {
    param_2 = param_2 + -2;
    if (0 < param_2) {
      pfVar4 = param_1 + 0x12;
      do {
        fVar1 = (float)DAT_1014e5ac;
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
        local_6c[3] = fVar1 * local_6c[3];
        fVar2 = (float)DAT_1014e5b0;
        local_5c = fVar2 * local_5c;
        local_48[3] = fVar1 * local_48[3];
        local_38 = fVar2 * local_38;
        local_24[3] = fVar1 * local_24[3];
        local_14 = fVar2 * local_14;
        sub_10005070(local_6c);
        pfVar4 = pfVar4 + 9;
        param_2 = param_2 + -1;
      } while (param_2 != 0);
    }
  }
  DAT_1014e4f0 = 0;
  return 1;
}



// 0x100058d0 DRV_DrawDecal

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_DrawDecal(int param_1,int *param_2,int param_3,int param_4)

{
  byte bVar1;
  short sVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  
  if (DAT_1002c030 != 0) {
    DAT_100679c4 = *(int *)(param_1 + 4);
    _DAT_10067988 = *(undefined4 *)(param_1 + 8);
    iVar5 = *(int *)(param_1 + 4);
    DAT_10067978 = iVar5;
    iVar3 = *(int *)(param_1 + 8);
    DAT_100679d8 = iVar3;
    if (DAT_100851f0 == 0) {
      DAT_100679cc = *(int *)(param_1 + 0x18);
      if (param_2 != (int *)0x0) {
        DAT_100679cc = DAT_100679cc + (param_2[1] * iVar5 + *param_2) * 2;
        iVar3 = param_2[3] - param_2[1];
        iVar5 = param_2[2] - *param_2;
      }
      DAT_10067978 = iVar5;
      if (param_3 < 0) {
        DAT_10067978 = iVar5 + param_3;
        if (DAT_10067978 < 1) {
          DAT_10067978 = iVar5;
          DAT_100679d8 = iVar3;
          return 1;
        }
        DAT_100679cc = DAT_100679cc + param_3 * -2;
        param_3 = 0;
      }
      DAT_100679d8 = iVar3;
      if (param_4 < 0) {
        DAT_100679d8 = iVar3 + param_4;
        if (DAT_100679d8 < 1) {
          DAT_100679d8 = iVar3;
          return 1;
        }
        iVar5 = DAT_100679c4 * param_4;
        param_4 = 0;
        DAT_100679cc = DAT_100679cc + iVar5 * -2;
      }
      if ((param_3 < DAT_10085158) && (param_4 < DAT_1008515c)) {
        if (DAT_10085158 + -1 <= DAT_10067978 + param_3) {
          DAT_10067978 = (DAT_10085158 - param_3) + -1;
        }
        if (DAT_1008515c + -1 <= DAT_100679d8 + param_4) {
          DAT_100679d8 = (DAT_1008515c - param_4) + -1;
        }
        if ((0 < DAT_10067978) && (0 < DAT_100679d8)) {
          iVar5 = DAT_10085154 + ((DAT_10085160 >> 1) * param_4 + param_3) * 2;
          _DAT_100679b4 = DAT_10085160 + DAT_10067978 * -2;
          _DAT_100679c0 = DAT_100679c4 * 2 + DAT_10067978 * -2;
          iVar3 = DAT_100679d8;
          iVar7 = DAT_100679cc;
          DAT_1014e4c8 = iVar5;
          do {
            iVar5 = iVar5 + DAT_10067978 * 2;
            iVar7 = iVar7 + DAT_10067978 * 2;
            iVar6 = DAT_10067978 * -2;
            do {
              sVar2 = *(short *)(iVar7 + iVar6);
              if (sVar2 != 1) {
                *(short *)(iVar5 + iVar6) = sVar2;
              }
              iVar6 = iVar6 + 2;
            } while (iVar6 != 0);
            iVar5 = iVar5 + _DAT_100679b4;
            iVar7 = iVar7 + _DAT_100679c0;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
    }
    else {
      DAT_1006797c = *(int *)(param_1 + 0x18);
      if (*(int *)(param_1 + 0x58) == 0) {
        return 0;
      }
      iVar7 = *(int *)(*(int *)(param_1 + 0x58) + 0x18);
      if (param_2 != (int *)0x0) {
        DAT_1006797c = DAT_1006797c + param_2[1] * iVar5 + *param_2;
        iVar3 = param_2[3] - param_2[1];
        iVar5 = param_2[2] - *param_2;
      }
      DAT_10067978 = iVar5;
      if (param_3 < 0) {
        DAT_10067978 = iVar5 + param_3;
        if (DAT_10067978 < 1) {
          DAT_10067978 = iVar5;
          DAT_100679d8 = iVar3;
          return 1;
        }
        DAT_1006797c = DAT_1006797c - param_3;
        param_3 = 0;
      }
      DAT_100679d8 = iVar3;
      if (param_4 < 0) {
        DAT_100679d8 = iVar3 + param_4;
        if (DAT_100679d8 < 1) {
          DAT_100679d8 = iVar3;
          return 1;
        }
        DAT_1006797c = DAT_1006797c - DAT_100679c4 * param_4;
        param_4 = 0;
      }
      if ((param_3 < DAT_10085158) && (param_4 < DAT_1008515c)) {
        if (DAT_10085158 + -1 <= DAT_10067978 + param_3) {
          DAT_10067978 = (DAT_10085158 - param_3) + -1;
        }
        if (DAT_1008515c + -1 <= DAT_100679d8 + param_4) {
          DAT_100679d8 = (DAT_1008515c - param_4) + -1;
        }
        if ((0 < DAT_10067978) && (0 < DAT_100679d8)) {
          iVar5 = DAT_10085154 + (DAT_10085158 * param_4 + param_3) * 4;
          _DAT_100679b4 = DAT_10085160 + DAT_10067978 * -4;
          _DAT_100679c0 = DAT_100679c4 - DAT_10067978;
          iVar3 = DAT_100679d8;
          iVar6 = DAT_1006797c;
          DAT_1014e5c0 = iVar5;
          do {
            iVar5 = iVar5 + DAT_10067978 * 4;
            iVar6 = iVar6 + DAT_10067978;
            iVar4 = -DAT_10067978;
            do {
              bVar1 = *(byte *)(iVar6 + iVar4);
              if (bVar1 != 0xff) {
                *(undefined4 *)(iVar5 + iVar4 * 4) = *(undefined4 *)(iVar7 + (uint)bVar1 * 4);
              }
              iVar4 = iVar4 + 1;
            } while (iVar4 != 0);
            iVar5 = iVar5 + _DAT_100679b4;
            iVar6 = iVar6 + _DAT_100679c0;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
          return 1;
        }
      }
    }
  }
  return 1;
}



// 0x10005c40 sub_10005c40

void sub_10005c40(int param_1)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  
  uVar1 = *(int *)(param_1 + 0xc) * *(int *)(param_1 + 8);
  puVar3 = DAT_1014e4f8;
  for (uVar2 = (uVar1 & 0x7fffffff) >> 1; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
  }
  for (uVar1 = uVar1 * 2 & 3; uVar1 != 0; uVar1 = uVar1 - 1) {
    *(undefined1 *)puVar3 = 0;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  return;
}



// 0x10005c70 SOFT_RenderInit

undefined4 SOFT_RenderInit(void)

{
  DAT_1014e4f8 = _malloc(DAT_1008515c * DAT_10085158 * 2);
  if (DAT_1014e4f8 == (void *)0x0) {
    SetLastDrvError(5,s__SOFT_RenderInit__Not_enough_mem_1002e327 + 1);
    return 0;
  }
  return 1;
}



// 0x10005cb0 ZBuffer_Free

undefined4 ZBuffer_Free(void)

{
  if (DAT_1014e4f8 != 0) {
    sub_10018362(DAT_1014e4f8);
    DAT_1014e4f8 = 0;
  }
  return 1;
}



// 0x10005ce0 sub_10005ce0

void sub_10005ce0(void)

{
  ushort in_FPUControlWord;
  
  DAT_1014e430 = in_FPUControlWord;
  DAT_1014e432 = in_FPUControlWord & 0xfcff;
  return;
}



// 0x10005d00 sub_10005d00

void sub_10005d00(void)

{
  return;
}



// 0x10005d10 DRV_BeginScene

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 __fastcall DRV_BeginScene(int param_1,int param_2)

{
  int iVar1;
  
  if (DAT_100851f0 != 0) {
    sub_10005ce0();
  }
  if (DAT_10067b28 != 0) {
    SetLastDrvError(7,s_Still_in_some_other_render_mode__1002e37c);
    return 0;
  }
  _DAT_1014e428 = DAT_10085158 + -1;
  _DAT_1014e42c = DAT_1008515c + -1;
  _DAT_1014e424 = 0;
  _DAT_1014e420 = 0;
  if ((DAT_10067934 == 0) && ((*(uint *)(DAT_10067b2c + 0xc) & 0x200) != 0)) {
    _DAT_1014e440 = 0;
    _DAT_1014e448 = __ftol();
    _DAT_1014e44c = __ftol();
    _DAT_1014e444 = 0;
  }
  DAT_1014e580 = 0;
  if (param_2 != 0) {
    sub_10005c40(&DAT_10085150);
  }
  if (param_1 != 0) {
    if (DAT_10067934 == 0) {
      sub_10002660(&DAT_10085150);
    }
    else {
      sub_10007b70(1,0);
    }
  }
  if (DAT_10067934 == 0) {
    iVar1 = LockDDrawBackBuffer(&DAT_10085150,&DAT_1014e420);
    if (iVar1 == 0) {
      SetLastDrvError(1,s_World_rect_invalid__1002e368);
      Log_WriteTimestamp(s_softdrv_log_1002e35c);
      return 0;
    }
  }
  else {
    sub_10007b90(1,&DAT_10085154,&DAT_10085160);
  }
  return 1;
}



// 0x10005e70 DRV_EndScene

undefined4 DRV_EndScene(void)

{
  if (DAT_10067b28 != 0) {
    SetLastDrvError(7,s_Still_in_some_other_render_mode__1002e37c);
    return 0;
  }
  if (DAT_10067934 == 0) {
    UnlockDDrawBackBuffer(&DAT_10085150,&DAT_1014e420);
    RefreshDDraw(&DAT_10085150,DAT_10067b2c,&DAT_1014e420,&DAT_1014e440);
  }
  else {
    sub_10007bc0(1,0);
    thunk_FUN_10007650();
    sub_10007ae0();
  }
  if (DAT_100851f0 != 0) {
    sub_10005d00();
  }
  return 1;
}



// 0x10005ef0 DRV_BeginWorld

undefined4 DRV_BeginWorld(void)

{
  if ((DAT_10067b28 != 0) && (DAT_10067b28 != 1)) {
    SetLastDrvError(7,s_Still_in_some_other_render_mode__1002e37c);
    return 0;
  }
  sub_10006f10(DAT_1008515c);
  DAT_10067b28 = 1;
  return 1;
}



// 0x10005f30 DRV_BeginMeshes

undefined4 DRV_BeginMeshes(void)

{
  if (DAT_10067b28 != 0) {
    SetLastDrvError(7,s_Still_in_some_other_render_mode__1002e37c);
    return 0;
  }
  sub_10006f10(DAT_1008515c);
  DAT_1014e580 = 0;
  DAT_10067b28 = 2;
  return 1;
}



// 0x10005f80 DRV_EndWorldMeshesModels

undefined4 DRV_EndWorldMeshesModels(void)

{
  DAT_10067b28 = 0;
  return 1;
}



// 0x10005f90 DRV_BeginModels

undefined4 DRV_BeginModels(void)

{
  if (DAT_10067b28 != 0) {
    SetLastDrvError(7,s_Still_in_some_other_render_mode__1002e37c);
    return 0;
  }
  sub_10006f10(DAT_1008515c);
  DAT_1014e580 = 0;
  DAT_10067b28 = 3;
  return 1;
}



// 0x10005fe0 SOFT_DrvInit

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void SOFT_DrvInit(void)

{
  float10 fVar1;
  
  _DAT_10085204 = 0xcf800000;
  _DAT_10085200 = 0xcf800000;
  _DAT_10085214 = 0x45800000;
  _DAT_10085210 = 0x45800000;
  _DAT_1008520c = 0x47800000;
  _DAT_10085208 = 0x47800000;
  _DAT_10085218 = 0x43000000;
  _DAT_1008521c = 0x43000000;
  fVar1 = (float10)sub_100184af(0,0x3ff80000,0x3c);
  _DAT_1014e5d0 = (double)fVar1;
  fVar1 = (float10)sub_100184af(0,0x3ff80000,0x24);
  _DAT_102bc980 = (double)fVar1;
  fVar1 = (float10)sub_100184af(0,0x3ff80000,0x28);
  _DAT_102bc950 = (double)fVar1;
  return;
}



// 0x10006070 DRV_Init

undefined4 __fastcall DRV_Init(int param_1)

{
  int iVar1;
  BOOL BVar2;
  tagRECT local_10;
  
  iVar1 = *(int *)(param_1 + 0x200) * 0x1460;
  DAT_1008514c = &DAT_10067b38 + iVar1;
  *(undefined4 *)(&DAT_10068f94 + iVar1) = 0x10;
  Cpu_Detect();
  local_10.left = -1;
  local_10.top = -1;
  local_10.right = -1;
  local_10.bottom = -1;
  SetLastError(0);
  DoEnumeration(DAT_1008514c);
  DoModeEnumeration(DAT_1008514c);
  if (*(int *)(param_1 + 0x404) == *(int *)(DAT_1008514c + 0x1454)) {
    DAT_10067934 = 1;
    iVar1 = SAL_Startup(0);
    if (iVar1 == 0) {
      SetLastDrvError(3,s_SOFT_DrvInit__Could_not_initiali_1002e4ec);
      Log_WriteTimestamp(s_softdrv_log_1002e35c);
      return 0;
    }
    BVar2 = GetClientRect(*(HWND *)(param_1 + 0x610),&local_10);
    if (((BVar2 == 0) || (local_10.right == -1)) || (local_10.bottom == -1)) {
      GetLastError();
      Log_WriteTimestamp(s_softdrv_log_1002e35c);
      return 0;
    }
    sub_10007a00(*(undefined4 *)(param_1 + 0x610));
    DAT_10085158 = local_10.right - local_10.left;
    DAT_1008515c = local_10.bottom - local_10.top;
    if (DAT_100851f0 == 0) {
      iVar1 = SAL_TrySetDisplayMode(DAT_10085158,DAT_1008515c,0x10,1,1);
      if (iVar1 == 0) {
        SetLastDrvError(3,s_SOFT_DrvInit__Could_not_set_disp_1002e4c0);
        Log_WriteTimestamp(s_softdrv_log_1002e35c);
        return 0;
      }
    }
    else {
      iVar1 = SAL_TrySetDisplayMode(DAT_10085158,DAT_1008515c,0x20,1,1);
      if (iVar1 == 0) {
        SetLastDrvError(3,s_SOFT_DrvInit__Could_not_set_disp_1002e4c0);
        Log_WriteTimestamp(s_softdrv_log_1002e35c);
        return 0;
      }
    }
  }
  else {
    iVar1 = DoDDrawInit(*(undefined4 *)(param_1 + 0x610),DAT_1008514c);
    if (iVar1 == 0) {
      Log_WriteTimestamp(s_softdrv_log_1002e35c);
      return 0;
    }
    DAT_10085158 = *(int *)(param_1 + 0x608);
    DAT_1008515c = *(int *)(param_1 + 0x60c);
    iVar1 = sub_10001630(*(undefined4 *)(param_1 + 0x404),DAT_1008514c);
    if (iVar1 == 0) {
      return 0;
    }
    DAT_10085160 = *(uint *)(DAT_1008514c + *(int *)(param_1 + 0x404) * 0x18 + 0x85c) >> 2;
    DAT_10067b2c = DAT_1008514c + *(int *)(param_1 + 0x404) * 0x18 + 0x854;
  }
  iVar1 = sub_10006f40();
  if (iVar1 == 0) {
    Log_WriteTimestamp(s_softdrv_log_1002e35c);
    return 0;
  }
  SetLastDrvError(0,s_SOFT_DrvInit__No_error__1002e4a4);
  SOFT_DrvInit();
  return 1;
}



// 0x100062e0 DRV_Shutdown

undefined4 DRV_Shutdown(void)

{
  sub_10006fc0();
  if (DAT_10067934 != 0) {
    SAL_Shutdown();
    Log_WriteTimestamp(s_softdrv_log_1002e35c);
    return 1;
  }
  DDraw_Shutdown(DAT_1008514c);
  Log_WriteTimestamp(s_softdrv_log_1002e35c);
  return 1;
}



// 0x10006330 DRV_SetGamma

undefined4 DRV_SetGamma(void)

{
  return 1;
}



// 0x10006340 DRV_GetGamma

undefined4 __fastcall DRV_GetGamma(undefined4 *param_1)

{
  *param_1 = 0x3f800000;
  return 1;
}



// 0x10006350 DRV_UpdateWindow

undefined4 DRV_UpdateWindow(void)

{
  return 1;
}



// 0x10006360 DRV_SetFogEnable

undefined4 DRV_SetFogEnable(void)

{
  return 0;
}



// 0x10006370 DriverHook

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 DriverHook(undefined4 *param_1)

{
                    /* 0x6370  1  DriverHook */
  _DAT_1014e410 = 3;
  _DAT_1014e414 = 9;
  _DAT_1002e448 = &DAT_1014e410;
  *param_1 = &PTR_s_Software_driver__v100_3__Copyrig_1002e3a0;
  _DAT_1002e3b0 = &DAT_1014e340;
  SetLastDrvError(0,s_SOFT_DRV__No_error__1002e518);
  return 1;
}



// 0x100063c0 SetLastDrvError

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void SetLastDrvError(undefined4 param_1,char *param_2)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  char *pcVar4;
  char *pcVar5;
  
  _DAT_1014e408 = param_1;
  if (param_2 == (char *)0x0) {
    DAT_1014e340._0_1_ = 0;
    _DAT_1002e3b0 = &DAT_1014e340;
    _DAT_1002e3ac = param_1;
    return;
  }
  uVar2 = 0xffffffff;
  do {
    pcVar4 = param_2;
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar4 = param_2 + 1;
    cVar1 = *param_2;
    param_2 = pcVar4;
  } while (cVar1 != '\0');
  uVar2 = ~uVar2;
  pcVar4 = pcVar4 + -uVar2;
  pcVar5 = (char *)&DAT_1014e340;
  for (uVar3 = uVar2 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
    *(undefined4 *)pcVar5 = *(undefined4 *)pcVar4;
    pcVar4 = pcVar4 + 4;
    pcVar5 = pcVar5 + 4;
  }
  for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *pcVar5 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    pcVar5 = pcVar5 + 1;
  }
  _DAT_1002e3b0 = &DAT_1014e340;
  _DAT_1002e3ac = param_1;
  return;
}



// 0x10006420 DRV_ScreenShot

undefined4 DRV_ScreenShot(void)

{
  return 0;
}



// 0x10006430 DRV_EnumSubDrivers

undefined4 __fastcall DRV_EnumSubDrivers(code *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined1 local_100 [256];
  
  DAT_100851f8 = 0;
  Cpu_Detect();
  if (DAT_100851f0 != 0) {
    DoEnumeration(&DAT_10067b38);
    iVar2 = 0;
    if (0 < DAT_100851f8) {
      do {
        sub_10018310(local_100,s_Software_AMD_3DNow__tm__v100_3__1002e530);
        iVar1 = (*param_1)(iVar2,local_100,param_2);
        if (iVar1 == 0) {
          return 1;
        }
        iVar2 = iVar2 + 1;
      } while (iVar2 < DAT_100851f8);
    }
    if (DAT_100851f8 == 0) {
      sub_10018310(local_100,s_Software_AMD_3DNow__tm__v100_3__1002e530);
      (*param_1)(iVar2,local_100,param_2);
    }
  }
  return 1;
}



// 0x100064d0 DRV_EnumModes

undefined4 __thiscall DRV_EnumModes(int param_1,code *param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  char *pcVar5;
  undefined4 uVar6;
  undefined1 local_100 [256];
  
  SetLastError(0);
  DAT_1008514c = &DAT_10067b38 + param_1 * 0x1460;
  *(undefined4 *)(&DAT_10068f94 + param_1 * 0x1460) = 0x10;
  Cpu_Detect();
  if (DAT_100851f0 == 0) {
    return 1;
  }
  if (DAT_100851f8 != 0) {
    DoModeEnumeration(DAT_1008514c);
  }
  iVar2 = 0;
  if (0 < *(int *)(DAT_1008514c + 0x1454)) {
    iVar1 = 0;
    do {
      if ((*(uint *)(DAT_1008514c + iVar1 + 0x860) & 0x400) == 0) {
        if ((*(uint *)(DAT_1008514c + iVar1 + 0x860) & 0x200) == 0) {
          uVar4 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x868);
          uVar3 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x858);
          uVar6 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x854);
          pcVar5 = s__dx_dx_d_1002e55c;
          goto LAB_100065ef;
        }
        sub_10018310(local_100,s__dx_dx_d_Stretched_1002e568,
                     *(undefined4 *)(DAT_1008514c + iVar1 + 0x854),
                     *(undefined4 *)(DAT_1008514c + iVar1 + 0x858),
                     *(undefined4 *)(DAT_1008514c + iVar1 + 0x868));
        uVar4 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x858);
        uVar3 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x854);
      }
      else {
        uVar4 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x868);
        uVar3 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x858);
        uVar6 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x854);
        pcVar5 = s__dx_dx_d_ModeX_1002e57c;
LAB_100065ef:
        sub_10018310(local_100,pcVar5,uVar6,uVar3,uVar4);
        uVar4 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x858);
        uVar3 = *(undefined4 *)(DAT_1008514c + iVar1 + 0x854);
      }
      (*param_2)(iVar2,local_100,uVar3,uVar4,param_3);
      iVar2 = iVar2 + 1;
      iVar1 = iVar1 + 0x18;
    } while (iVar2 < *(int *)(DAT_1008514c + 0x1454));
  }
  (*param_2)(iVar2,s_Window_Mode_1002e550,0xffffffff,0xffffffff,param_3);
  SetLastError(0);
  return 1;
}



// 0x10006660 DRV_EnumPixelFormats

undefined4 __fastcall DRV_EnumPixelFormats(code *param_1,undefined4 param_2)

{
  int iVar1;
  int local_8 [2];
  
  if ((DAT_10067b2c == 0) && (DAT_10067934 == 0)) {
    return 0;
  }
  if (DAT_100851f0 == 0) {
    local_8[1] = 0x40002;
    local_8[0] = (-(uint)(DAT_10085178 != 0x3e0) & 2) + 3;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 2;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 1;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x60002;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x20002;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x20001;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
  }
  else {
    local_8[0] = 1;
    local_8[1] = 0x40002;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x20001;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 2;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x12;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[1] = 0x10002;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[0] = 0xd;
    local_8[1] = 8;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
    local_8[0] = 0x11;
    local_8[1] = 8;
    iVar1 = (*param_1)(local_8,param_2);
    if (iVar1 == 0) {
      return 1;
    }
  }
  local_8[0] = 9;
  local_8[1] = 4;
  (*param_1)(local_8,param_2);
  return 1;
}



// 0x10006840 sub_10006840

/* WARNING: Removing unreachable block (ram,0x10006869) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

longlong __fastcall sub_10006840(undefined4 param_1,uint param_2)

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
  
  DAT_10085220 = 0;
  _DAT_10085224 = 0;
  uVar2 = (uint)(in_NT & 1) * 0x4000 | (uint)(in_IF & 1) * 0x200 | (uint)(in_TF & 1) * 0x100 | 0x40
          | (uint)(in_AF & 1) * 0x10 | 4 | (uint)(in_ID & 1) * 0x200000 |
          (uint)(in_VIP & 1) * 0x100000 | (uint)(in_VIF & 1) * 0x80000 | (uint)(in_AC & 1) * 0x40000
  ;
  if ((uVar2 ^ 0x200000) != uVar2) {
    DAT_10085220 = 1;
    iVar1 = cpuid_Version_info(1);
    if ((*(uint *)(iVar1 + 8) & 0x10) != 0) {
      _DAT_10085224 = 1;
    }
  }
  return (ulonglong)param_2 << 0x20;
}



// 0x10006890 Debug_Print

void Debug_Print(undefined4 param_1)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  char *pcVar7;
  
  sub_10018695(&DAT_1007c14c,param_1,&stack0x00000008);
  uVar2 = 0xffffffff;
  pcVar5 = &DAT_1007c14c;
  do {
    pcVar7 = pcVar5;
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar7 = pcVar5 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar7;
  } while (cVar1 != '\0');
  uVar2 = ~uVar2;
  iVar3 = -1;
  pcVar5 = &DAT_1007d14c;
  do {
    pcVar6 = pcVar5;
    if (iVar3 == 0) break;
    iVar3 = iVar3 + -1;
    pcVar6 = pcVar5 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar6;
  } while (cVar1 != '\0');
  pcVar5 = pcVar7 + -uVar2;
  pcVar7 = pcVar6 + -1;
  for (uVar4 = uVar2 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(undefined4 *)pcVar7 = *(undefined4 *)pcVar5;
    pcVar5 = pcVar5 + 4;
    pcVar7 = pcVar7 + 4;
  }
  for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *pcVar7 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar7 = pcVar7 + 1;
  }
  return;
}



// 0x100068e0 Log_WriteTimestamp

void Log_WriteTimestamp(undefined4 param_1)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  _SYSTEMTIME local_10;
  
  iVar2 = sub_10018909(param_1,&DAT_1002e5f8);
  if (iVar2 != 0) {
    GetSystemTime(&local_10);
    sub_1001889c(iVar2,s__________________________________1002e5b4);
    sub_1001889c(iVar2,s_Time___2i__2i__2i_1002e5a0,local_10.wHour,local_10.wMinute,local_10.wSecond
                );
    sub_1001889c(iVar2,s_Date___2i__2i__4i_1002e58c,local_10.wMonth,local_10.wDay,local_10.wYear);
    uVar3 = 0xffffffff;
    pcVar4 = &DAT_1007d14c;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      cVar1 = *pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (cVar1 != '\0');
    sub_10018763(&DAT_1007d14c,1,~uVar3 - 1,iVar2);
    sub_100186e6(iVar2);
  }
  return;
}



// 0x100069a0 Cpu_Detect

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void Cpu_Detect(void)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  
  puVar3 = &DAT_10085190;
  for (iVar2 = 0x1a; iVar2 != 0; iVar2 = iVar2 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
  }
  DAT_10085190 = sub_10006dd0(0,&DAT_10085194);
  DAT_100851a1 = 0;
  iVar2 = _strncmp((char *)&DAT_10085194,s_AuthenticAMD_1002e700,0xc);
  if (iVar2 == 0) {
    iVar2 = Cpu_VendorString(0x80000000);
    if (iVar2 == 0) {
LAB_10006bb6:
      uVar1 = sub_10006d50(1);
      DAT_100851ec = uVar1 & 0x800000;
      DAT_100851f4 = (uint)((uVar1 & 0x8001) == 0x8001);
      DAT_100851e8 = uVar1 & 0x10;
    }
    else {
      uVar1 = sub_10006d50(0x80000001);
      sub_10006e60(0x80000002,&DAT_100851a4);
      sub_10006e60(0x80000003,&DAT_100851b4);
      sub_10006e60(0x80000004,&DAT_100851c4);
      Debug_Print(s_CPU_Family___s_1002e6ec,&DAT_100851a4);
      DAT_100851ec = uVar1 & 0x800000;
      DAT_100851f0 = uVar1 & 0x80000000;
      DAT_100851f4 = uVar1 & 0x10000;
      DAT_100851e8 = uVar1 & 0x10;
    }
  }
  else {
    iVar2 = _strncmp((char *)&DAT_10085194,s_GenuineIntel_1002e6dc,0xc);
    if (iVar2 == 0) {
      uVar1 = sub_10006d50(1);
      DAT_100851ec = uVar1 & 0x800000;
      DAT_100851f4 = (uint)((uVar1 & 0x8001) == 0x8001);
      DAT_100851e8 = uVar1 & 0x10;
      uVar1 = Cpu_VendorString(1);
      _DAT_100851d4 = uVar1 >> 0xc & 3;
      _DAT_100851d8 = uVar1 >> 8 & 0xf;
      DAT_100851e0 = uVar1 & 7;
      DAT_100851dc = uVar1 >> 4 & 0xf;
      Debug_Print(s_CPU_Family___d_1002e6c8,_DAT_100851d8);
      Debug_Print(s_CPU_Model___d_1002e6b8,DAT_100851dc);
      goto LAB_10006c2b;
    }
    iVar2 = Cpu_VendorString(0x80000000);
    if (iVar2 == 0) goto LAB_10006bb6;
    uVar1 = sub_10006d50(0x80000001);
    sub_10006e60(0x80000002,&DAT_100851a4);
    sub_10006e60(0x80000003,&DAT_100851b4);
    sub_10006e60(0x80000004,&DAT_100851c4);
    Debug_Print(s_CPU_Family___s_1002e6ec,&DAT_100851a4);
    DAT_100851ec = uVar1 & 0x800000;
    DAT_100851f0 = uVar1 & 0x80000000;
    DAT_100851f4 = uVar1 & 0x10000;
    DAT_100851e8 = uVar1 & 0x10;
  }
  uVar1 = Cpu_VendorString(1);
  _DAT_100851d4 = uVar1 >> 0xc & 3;
  _DAT_100851d8 = uVar1 >> 8 & 0xf;
  DAT_100851dc = uVar1 >> 4 & 0xf;
  DAT_100851e0 = uVar1 & 7;
LAB_10006c2b:
  Debug_Print(s_CPU_Vendor_String___s_1002e6a0,&DAT_10085194);
  Debug_Print(s_Processor_Speed___d_1002e688,DAT_100851e4);
  Debug_Print(s_Stepping___d_1002e678,DAT_100851e0);
  if (DAT_100851ec != 0) {
    Debug_Print(s_MMX_instructions_detected_1002e65c);
  }
  if ((DAT_100851f0 != 0) && (DAT_1008514c != 0)) {
    *(undefined4 *)(DAT_1008514c + 0x145c) = 0x20;
    Debug_Print(s_3DNow_instructions_detected_1002e63c);
  }
  if (DAT_100851f4 != 0) {
    Debug_Print(s_FCMOV_feature_detected_1002e624);
  }
  if (DAT_100851e8 != 0) {
    Debug_Print(s_Time_Stamp_Counter_feature_detec_1002e5fc);
  }
  return;
}



// 0x10006cd0 Cpu_VendorString

longlong Cpu_VendorString(int param_1)

{
  undefined4 *puVar1;
  uint extraout_EDX;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_1002a260;
  puStack_10 = &LAB_10018a50;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  sub_10006840();
  if (DAT_10085220 != 0) {
    if (param_1 == 0) {
      puVar1 = (undefined4 *)cpuid_basic_info(0);
    }
    else if (param_1 == 1) {
      puVar1 = (undefined4 *)cpuid_Version_info(1);
    }
    else if (param_1 == 2) {
      puVar1 = (undefined4 *)cpuid_cache_tlb_info(2);
    }
    else if (param_1 == 3) {
      puVar1 = (undefined4 *)cpuid_serial_info(3);
    }
    else if (param_1 == 4) {
      puVar1 = (undefined4 *)cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_1 == 5) {
      puVar1 = (undefined4 *)cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_1 == 6) {
      puVar1 = (undefined4 *)cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_1 == 7) {
      puVar1 = (undefined4 *)cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_1 == 9) {
      puVar1 = (undefined4 *)cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_1 == 10) {
      puVar1 = (undefined4 *)cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_1 == 0xb) {
      puVar1 = (undefined4 *)cpuid_Extended_Topology_info(0xb);
    }
    else if (param_1 == 0xd) {
      puVar1 = (undefined4 *)cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_1 == 0xf) {
      puVar1 = (undefined4 *)cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_1 == -0x7ffffffe) {
      puVar1 = (undefined4 *)cpuid_brand_part1_info(0x80000002);
    }
    else if (param_1 == -0x7ffffffd) {
      puVar1 = (undefined4 *)cpuid_brand_part2_info(0x80000003);
    }
    else if (param_1 == -0x7ffffffc) {
      puVar1 = (undefined4 *)cpuid_brand_part3_info(0x80000004);
    }
    else {
      puVar1 = (undefined4 *)cpuid(param_1);
    }
    ExceptionList = local_14;
    return CONCAT44(puVar1[2],*puVar1);
  }
  ExceptionList = local_14;
  return (ulonglong)extraout_EDX << 0x20;
}



// 0x10006d50 sub_10006d50

undefined4 sub_10006d50(int param_1)

{
  int iVar1;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_1002a270;
  puStack_10 = &LAB_10018a50;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  sub_10006840();
  if (DAT_10085220 != 0) {
    if (param_1 == 0) {
      iVar1 = cpuid_basic_info(0);
    }
    else if (param_1 == 1) {
      iVar1 = cpuid_Version_info(1);
    }
    else if (param_1 == 2) {
      iVar1 = cpuid_cache_tlb_info(2);
    }
    else if (param_1 == 3) {
      iVar1 = cpuid_serial_info(3);
    }
    else if (param_1 == 4) {
      iVar1 = cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_1 == 5) {
      iVar1 = cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_1 == 6) {
      iVar1 = cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_1 == 7) {
      iVar1 = cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_1 == 9) {
      iVar1 = cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_1 == 10) {
      iVar1 = cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_1 == 0xb) {
      iVar1 = cpuid_Extended_Topology_info(0xb);
    }
    else if (param_1 == 0xd) {
      iVar1 = cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_1 == 0xf) {
      iVar1 = cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_1 == -0x7ffffffe) {
      iVar1 = cpuid_brand_part1_info(0x80000002);
    }
    else if (param_1 == -0x7ffffffd) {
      iVar1 = cpuid_brand_part2_info(0x80000003);
    }
    else if (param_1 == -0x7ffffffc) {
      iVar1 = cpuid_brand_part3_info(0x80000004);
    }
    else {
      iVar1 = cpuid(param_1);
    }
    ExceptionList = local_14;
    return *(undefined4 *)(iVar1 + 8);
  }
  ExceptionList = local_14;
  return 0;
}



// 0x10006dd0 sub_10006dd0

undefined4 sub_10006dd0(int param_1,undefined4 *param_2)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_1002a280;
  puStack_10 = &LAB_10018a50;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  sub_10006840();
  if (DAT_10085220 != 0) {
    if (param_1 == 0) {
      puVar1 = (undefined4 *)cpuid_basic_info(0);
    }
    else if (param_1 == 1) {
      puVar1 = (undefined4 *)cpuid_Version_info(1);
    }
    else if (param_1 == 2) {
      puVar1 = (undefined4 *)cpuid_cache_tlb_info(2);
    }
    else if (param_1 == 3) {
      puVar1 = (undefined4 *)cpuid_serial_info(3);
    }
    else if (param_1 == 4) {
      puVar1 = (undefined4 *)cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_1 == 5) {
      puVar1 = (undefined4 *)cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_1 == 6) {
      puVar1 = (undefined4 *)cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_1 == 7) {
      puVar1 = (undefined4 *)cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_1 == 9) {
      puVar1 = (undefined4 *)cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_1 == 10) {
      puVar1 = (undefined4 *)cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_1 == 0xb) {
      puVar1 = (undefined4 *)cpuid_Extended_Topology_info(0xb);
    }
    else if (param_1 == 0xd) {
      puVar1 = (undefined4 *)cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_1 == 0xf) {
      puVar1 = (undefined4 *)cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_1 == -0x7ffffffe) {
      puVar1 = (undefined4 *)cpuid_brand_part1_info(0x80000002);
    }
    else if (param_1 == -0x7ffffffd) {
      puVar1 = (undefined4 *)cpuid_brand_part2_info(0x80000003);
    }
    else if (param_1 == -0x7ffffffc) {
      puVar1 = (undefined4 *)cpuid_brand_part3_info(0x80000004);
    }
    else {
      puVar1 = (undefined4 *)cpuid(param_1);
    }
    uVar2 = *puVar1;
    uVar4 = puVar1[2];
    uVar3 = puVar1[3];
    *param_2 = puVar1[1];
    param_2[1] = uVar4;
    param_2[2] = uVar3;
    ExceptionList = local_14;
    return uVar2;
  }
  ExceptionList = local_14;
  return 0;
}



// 0x10006e60 sub_10006e60

void sub_10006e60(int param_1,undefined4 *param_2)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  void *local_14;
  undefined1 *puStack_10;
  undefined *puStack_c;
  undefined4 local_8;
  
  local_8 = 0xffffffff;
  puStack_c = &DAT_1002a290;
  puStack_10 = &LAB_10018a50;
  local_14 = ExceptionList;
  ExceptionList = &local_14;
  sub_10006840();
  if (DAT_10085220 != 0) {
    if (param_1 == 0) {
      puVar1 = (undefined4 *)cpuid_basic_info(0);
    }
    else if (param_1 == 1) {
      puVar1 = (undefined4 *)cpuid_Version_info(1);
    }
    else if (param_1 == 2) {
      puVar1 = (undefined4 *)cpuid_cache_tlb_info(2);
    }
    else if (param_1 == 3) {
      puVar1 = (undefined4 *)cpuid_serial_info(3);
    }
    else if (param_1 == 4) {
      puVar1 = (undefined4 *)cpuid_Deterministic_Cache_Parameters_info(4);
    }
    else if (param_1 == 5) {
      puVar1 = (undefined4 *)cpuid_MONITOR_MWAIT_Features_info(5);
    }
    else if (param_1 == 6) {
      puVar1 = (undefined4 *)cpuid_Thermal_Power_Management_info(6);
    }
    else if (param_1 == 7) {
      puVar1 = (undefined4 *)cpuid_Extended_Feature_Enumeration_info(7);
    }
    else if (param_1 == 9) {
      puVar1 = (undefined4 *)cpuid_Direct_Cache_Access_info(9);
    }
    else if (param_1 == 10) {
      puVar1 = (undefined4 *)cpuid_Architectural_Performance_Monitoring_info(10);
    }
    else if (param_1 == 0xb) {
      puVar1 = (undefined4 *)cpuid_Extended_Topology_info(0xb);
    }
    else if (param_1 == 0xd) {
      puVar1 = (undefined4 *)cpuid_Processor_Extended_States_info(0xd);
    }
    else if (param_1 == 0xf) {
      puVar1 = (undefined4 *)cpuid_Quality_of_Service_info(0xf);
    }
    else if (param_1 == -0x7ffffffe) {
      puVar1 = (undefined4 *)cpuid_brand_part1_info(0x80000002);
    }
    else if (param_1 == -0x7ffffffd) {
      puVar1 = (undefined4 *)cpuid_brand_part2_info(0x80000003);
    }
    else if (param_1 == -0x7ffffffc) {
      puVar1 = (undefined4 *)cpuid_brand_part3_info(0x80000004);
    }
    else {
      puVar1 = (undefined4 *)cpuid(param_1);
    }
    uVar2 = *puVar1;
    uVar4 = puVar1[2];
    uVar3 = puVar1[3];
    param_2[1] = puVar1[1];
    param_2[2] = uVar3;
    param_2[3] = uVar4;
    *param_2 = uVar2;
  }
  ExceptionList = local_14;
  return;
}



// 0x10006ee0 sub_10006ee0

void sub_10006ee0(void)

{
  DAT_10088a20 = 0;
  return;
}



// 0x10006ef0 sub_10006ef0

undefined4 * sub_10006ef0(void)

{
  DAT_10088a20 = DAT_10088a20 + 1;
  return &DAT_10088a20 + DAT_10088a20 * 8;
}



// 0x10006f10 sub_10006f10

void sub_10006f10(int param_1)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  if (param_1 != 0) {
    puVar2 = &DAT_1014cb40;
    puVar3 = &DAT_1014bf40;
    for (iVar1 = param_1; iVar1 != 0; iVar1 = iVar1 + -1) {
      *puVar3 = 0;
      puVar3 = puVar3 + 1;
    }
    do {
      *puVar2 = 0;
      puVar2 = puVar2 + 2;
      param_1 = param_1 + -1;
    } while (param_1 != 0);
  }
  sub_10006ee0();
  return;
}



// 0x10006f40 sub_10006f40

bool sub_10006f40(void)

{
  int iVar1;
  
  if (DAT_10067934 != 0) {
    sub_10007be0(&DAT_10085160,&DAT_10085164,&DAT_10085168,&DAT_10085174,&DAT_10085180,&DAT_1008516c
                 ,&DAT_10085178,&DAT_10085184,&DAT_10085170,&DAT_1008517c,&DAT_10085188);
    iVar1 = SOFT_RenderInit(&DAT_10085150);
    return iVar1 != 0;
  }
  sub_10001ed0(&DAT_10085150);
  iVar1 = SOFT_RenderInit(&DAT_10085150);
  return iVar1 != 0;
}



// 0x10006fc0 sub_10006fc0

undefined4 sub_10006fc0(void)

{
  ZBuffer_Free();
  return 1;
}



// 0x10006fd0 sub_10006fd0

float10 __fastcall sub_10006fd0(float *param_1,float *param_2)

{
  return (float10)*param_1 * (float10)*param_2 +
         (float10)param_1[1] * (float10)param_2[1] + (float10)param_1[2] * (float10)param_2[2];
}



// 0x10006ff0 sub_10006ff0

void __fastcall sub_10006ff0(float *param_1,float *param_2,float param_3)

{
  *param_2 = param_3 * *param_1;
  param_2[1] = param_3 * param_1[1];
  param_2[2] = param_3 * param_1[2];
  return;
}



// 0x10007010 sub_10007010

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10007010(undefined4 param_1,int param_2)

{
  if (param_2 == 1) {
    _DAT_1008548c = param_1;
  }
  return;
}



// 0x10007030 sub_10007030

void sub_10007030(void)

{
  return;
}



// 0x10007040 sub_10007040

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10007040(void)

{
  int iVar1;
  
  if (DAT_100855d4 != 0) {
    _DAT_10087638 = 0;
  }
  if (DAT_10085238 != 0) {
    iVar1 = sub_10007ad0();
    if (iVar1 != 0) {
      sub_10007b70(1,0);
      sub_10007b60();
    }
  }
  if (DAT_10085484 != (HGDIOBJ)0x0) {
    DeleteObject(DAT_10085484);
    DAT_10085484 = (HGDIOBJ)0x0;
  }
  if (DAT_1008662c != (HGDIOBJ)0x0) {
    DeleteObject(DAT_1008662c);
    DAT_1008662c = (HGDIOBJ)0x0;
  }
  DAT_10085238 = 0;
  return;
}



// 0x100070b0 SAL_SetDisplayMode

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 SAL_SetDisplayMode(undefined4 param_1,int param_2,int param_3)

{
  BITMAPINFO *pBVar1;
  BYTE BVar2;
  BYTE BVar3;
  BYTE BVar4;
  undefined4 uVar5;
  HDC pHVar6;
  int iVar7;
  int iVar8;
  HBITMAP hbm;
  COLORREF color;
  COLORREF CVar9;
  _OSVERSIONINFOA *p_Var10;
  tagBITMAPINFO *ptVar11;
  uint uVar12;
  tagRECT local_d4;
  tagBITMAPINFO local_c4;
  DWORD local_98;
  _OSVERSIONINFOA local_94;
  
  _DAT_100865e0 = 0;
  _DAT_10088658 = 0;
  _DAT_100865e4 = 0;
  _DAT_1008865c = 0;
  DAT_100865e8 = param_1;
  DAT_100865ec = param_2;
  _DAT_10088660 = param_1;
  _DAT_10088664 = param_2;
  GetWindowRect(DAT_10086620,&local_d4);
  _DAT_10086614 = local_d4.top;
  _DAT_10086610 = local_d4.left;
  _DAT_10086618 = local_d4.right;
  _DAT_1008661c = local_d4.bottom;
  _DAT_100854a0 = GetWindowLongA(DAT_10086620,-0x10);
  _DAT_1008763c = GetWindowLongA(DAT_10086620,-0x14);
  iVar7 = DAT_100865ec;
  uVar5 = DAT_100865e8;
  if (DAT_100855d4 != 0) {
    _DAT_10087638 = 1;
  }
  DAT_10085484 = (HBITMAP)0x0;
  DAT_10087640 = 0;
  DAT_1008662c = (HPALETTE)0x0;
  *DAT_100854ac = 0x28;
  DAT_100854ac[1] = uVar5;
  DAT_100854ac[2] = -iVar7;
  *(undefined2 *)(DAT_100854ac + 3) = 1;
  *(undefined2 *)((int)DAT_100854ac + 0xe) = (undefined2)param_3;
  DAT_100854ac[5] = 0;
  DAT_100854ac[6] = 0;
  DAT_100854ac[7] = 0;
  DAT_100854ac[8] = 0;
  DAT_100854ac[9] = 0;
  pHVar6 = GetDC(DAT_10086620);
  iVar7 = GetDeviceCaps(pHVar6,0xe);
  iVar8 = GetDeviceCaps(pHVar6,0xc);
  DAT_10086628 = iVar7 * iVar8;
  SAL_DebugPrint(s_SAL__Desktop____dx_d___d_BPP_1002e79c,DAT_100854b8,DAT_100854bc,DAT_10086628);
  if (DAT_10086628 < 9) goto LAB_10007403;
  p_Var10 = &local_94;
  for (iVar7 = 0x25; iVar7 != 0; iVar7 = iVar7 + -1) {
    p_Var10->dwOSVersionInfoSize = 0;
    p_Var10 = (_OSVERSIONINFOA *)&p_Var10->dwMajorVersion;
  }
  local_94.dwOSVersionInfoSize = 0x94;
  GetVersionExA(&local_94);
  if (local_94.dwPlatformId == 2) {
    hbm = CreateCompatibleBitmap(pHVar6,8,8);
    if (hbm != (HBITMAP)0x0) {
      ptVar11 = &local_c4;
      for (iVar7 = 0xb; iVar7 != 0; iVar7 = iVar7 + -1) {
        (ptVar11->bmiHeader).biSize = 0;
        ptVar11 = (tagBITMAPINFO *)&(ptVar11->bmiHeader).biWidth;
      }
      local_c4.bmiHeader.biSize = 0x2c;
      local_c4.bmiHeader.biBitCount = (WORD)DAT_10086628;
      local_c4.bmiHeader.biCompression = 3;
      iVar7 = GetDIBits(pHVar6,hbm,0,0,(LPVOID)0x0,&local_c4,0);
      if (iVar7 != 0) {
        DAT_10085234 = local_c4.bmiColors[0];
        DAT_10085230 = local_98;
        DAT_100865f0 = local_94.dwOSVersionInfoSize;
        SAL_DebugPrint(s___x__x__x__1002e790,local_c4.bmiColors[0],local_98,
                     local_94.dwOSVersionInfoSize);
      }
      DeleteObject(hbm);
    }
    goto LAB_10007403;
  }
  color = GetPixel(pHVar6,0,0);
  SetPixel(pHVar6,0,0,0x80808);
  CVar9 = GetPixel(pHVar6,0,0);
  uVar12 = CVar9 & 0xffffff;
  SAL_DebugPrint(s_SAL__Desktop_pixel_format___0x_X_1002e76c,uVar12);
  if (uVar12 == 0) {
    SAL_DebugPrint(s__5_5_5__1002e72c);
    DAT_10085234.rgbBlue = '\0';
    DAT_10085234.rgbGreen = '|';
    DAT_10085234.rgbRed = '\0';
    DAT_10085234.rgbReserved = '\0';
    DAT_10085230 = 0x3e0;
LAB_100073ef:
    DAT_100865f0 = 0x1f;
  }
  else {
    if (uVar12 == 0x800) {
      SAL_DebugPrint(s__5_6_5__1002e738);
      DAT_10085234.rgbBlue = '\0';
      DAT_10085234.rgbGreen = 0xf8;
      DAT_10085234.rgbRed = '\0';
      DAT_10085234.rgbReserved = '\0';
      DAT_10085230 = 0x7e0;
      goto LAB_100073ef;
    }
    if (uVar12 == 0x80808) {
      SAL_DebugPrint(s__8_8_8__1002e744);
      DAT_10085234.rgbBlue = '\0';
      DAT_10085234.rgbGreen = '\0';
      DAT_10085234.rgbRed = 0xff;
      DAT_10085234.rgbReserved = '\0';
      DAT_10085230 = 0xff00;
      DAT_100865f0 = 0xff;
    }
    else {
      SAL_DebugPrint(s__Unsupported__using_5_6_5__1002e750);
      if ((DAT_10086628 == 0xf) || (DAT_10086628 == 0x10)) {
        DAT_10085234.rgbBlue = '\0';
        DAT_10085234.rgbGreen = 0xf8;
        DAT_10085234.rgbRed = '\0';
        DAT_10085234.rgbReserved = '\0';
        DAT_10085230 = 0x7e0;
        goto LAB_100073ef;
      }
    }
  }
  SetPixel(pHVar6,0,0,color);
LAB_10007403:
  ReleaseDC(DAT_10086620,pHVar6);
  if (param_3 == 8) {
    DAT_100854ac[4] = 0;
    DAT_1008662c = CreatePalette(DAT_10086624);
    DAT_10085490 = 1;
  }
  else if (param_3 == 0x10) {
    DAT_100854ac[4] = 3;
    pBVar1 = DAT_100854a4;
    if ((DAT_10086628 == 0xf) || (DAT_10086628 == 0x10)) {
      BVar2 = DAT_10085234.rgbGreen;
      BVar3 = DAT_10085234.rgbRed;
      BVar4 = DAT_10085234.rgbReserved;
      pBVar1->bmiColors[0].rgbBlue = DAT_10085234.rgbBlue;
      pBVar1->bmiColors[0].rgbGreen = BVar2;
      pBVar1->bmiColors[0].rgbRed = BVar3;
      pBVar1->bmiColors[0].rgbReserved = BVar4;
      DAT_100854a4[1].bmiHeader.biSize = DAT_10085230;
      DAT_100854a4[1].bmiHeader.biWidth = DAT_100865f0;
      DAT_10085480 = DAT_10085234;
      DAT_100854a8 = DAT_10085230;
      DAT_10086608 = DAT_100865f0;
    }
    else {
      pBVar1->bmiColors[0].rgbBlue = '\0';
      pBVar1->bmiColors[0].rgbGreen = 0xf8;
      pBVar1->bmiColors[0].rgbRed = '\0';
      pBVar1->bmiColors[0].rgbReserved = '\0';
      DAT_100854a4[1].bmiHeader.biSize = 0x7e0;
      DAT_100854a4[1].bmiHeader.biWidth = 0x1f;
      DAT_10085480.rgbBlue = '\0';
      DAT_10085480.rgbGreen = 0xf8;
      DAT_10085480.rgbRed = '\0';
      DAT_10085480.rgbReserved = '\0';
      DAT_100854a8 = 0x7e0;
      DAT_10086608 = 0x1f;
    }
  }
  else if (param_3 == 0x18) {
    DAT_100854ac[4] = 3;
    pBVar1 = DAT_100854a4;
    pBVar1->bmiColors[0].rgbBlue = '\0';
    pBVar1->bmiColors[0].rgbGreen = '\0';
    pBVar1->bmiColors[0].rgbRed = 0xff;
    pBVar1->bmiColors[0].rgbReserved = '\0';
    DAT_100854a4[1].bmiHeader.biSize = 0xff00;
    DAT_100854a4[1].bmiHeader.biWidth = 0xff;
    DAT_10085480.rgbBlue = '\0';
    DAT_10085480.rgbGreen = '\0';
    DAT_10085480.rgbRed = 0xff;
    DAT_10085480.rgbReserved = '\0';
    DAT_100854a8 = 0xff00;
    DAT_10086608 = 0xff;
  }
  pHVar6 = GetDC(DAT_10086620);
  DAT_10085484 = CreateDIBSection(pHVar6,DAT_100854a4,0,(void **)&DAT_10087640,(HANDLE)0x0,0);
  ReleaseDC(DAT_10086620,pHVar6);
  if (DAT_10085484 == (HBITMAP)0x0) {
    SAL_ErrorBox(0,s_CreateDIBSection___failed_1002e710);
    sub_10007040();
    return 0;
  }
  DAT_10085238 = 1;
  return 1;
}



// 0x100075c0 SAL_BlitWindow

void SAL_BlitWindow(void)

{
  HDC hdc;
  
  hdc = GetDC(DAT_10086620);
  if (DAT_10086628 == 8) {
    SelectPalette(hdc,DAT_1008662c,0);
    if (DAT_10085490 != 0) {
      DAT_10085490 = 0;
      RealizePalette(hdc);
    }
  }
  SetStretchBltMode(hdc,3);
  StretchDIBits(hdc,0,0,DAT_10085478,DAT_1008547c,0,0,DAT_10085478,DAT_1008547c,DAT_10087640,
                DAT_100854a4,0,0xcc0020);
  ReleaseDC(DAT_10086620,hdc);
  return;
}



// 0x10007650 SAL_Unused_Sleep

void SAL_Unused_Sleep(void)

{
  int iVar1;
  
  iVar1 = sub_10007ad0();
  if (iVar1 == 0) {
    Sleep(10);
    return;
  }
  SAL_BlitWindow();
  return;
}



// 0x10007670 thunk_FUN_10007650

void thunk_FUN_10007650(void)

{
  int iVar1;
  
  iVar1 = sub_10007ad0();
  if (iVar1 == 0) {
    Sleep(10);
    return;
  }
  SAL_BlitWindow();
  return;
}



// 0x10007680 sub_10007680

void sub_10007680(undefined4 param_1,undefined1 param_2)

{
  uint uVar1;
  uint uVar2;
  undefined4 *puVar3;
  
  uVar1 = ((int)(DAT_100865d8 + (DAT_100865d8 >> 0x1f & 7U)) >> 3) * DAT_1008547c * DAT_10085478;
  puVar3 = DAT_10087640;
  for (uVar2 = uVar1 >> 2; uVar2 != 0; uVar2 = uVar2 - 1) {
    *puVar3 = CONCAT22(CONCAT11(param_2,param_2),CONCAT11(param_2,param_2));
    puVar3 = puVar3 + 1;
  }
  for (uVar1 = uVar1 & 3; uVar1 != 0; uVar1 = uVar1 - 1) {
    *(undefined1 *)puVar3 = param_2;
    puVar3 = (undefined4 *)((int)puVar3 + 1);
  }
  return;
}



// 0x100076d0 sub_100076d0

void sub_100076d0(undefined4 param_1,undefined4 *param_2,int *param_3)

{
  if (param_2 != (undefined4 *)0x0) {
    *param_2 = DAT_10087640;
  }
  if (param_3 != (int *)0x0) {
    *param_3 = ((int)(DAT_100865d8 + (DAT_100865d8 >> 0x1f & 7U)) >> 3) * DAT_10085478;
  }
  return;
}



// 0x10007700 sub_10007700

void sub_10007700(undefined4 param_1,int param_2)

{
  if (param_2 != 0) {
    sub_10007b60();
    return;
  }
  return;
}



// 0x10007710 SAL_Startup

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 SAL_Startup(undefined4 param_1)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  char *pcVar5;
  char *pcVar6;
  undefined4 *puVar7;
  
  DAT_10086630 = param_1;
  uVar2 = 0xffffffff;
  pcVar5 = s_debug_txt_1002e7bc;
  do {
    pcVar6 = pcVar5;
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar6 = pcVar5 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar6;
  } while (cVar1 != '\0');
  uVar2 = ~uVar2;
  DAT_10087634 = 1;
  DAT_100865e8 = 0xffffffff;
  pcVar5 = pcVar6 + -uVar2;
  pcVar6 = (char *)&DAT_100854c8;
  for (uVar3 = uVar2 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
    *(undefined4 *)pcVar6 = *(undefined4 *)pcVar5;
    pcVar5 = pcVar5 + 4;
    pcVar6 = pcVar6 + 4;
  }
  for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *pcVar6 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar6 = pcVar6 + 1;
  }
  DAT_1008522c = 0;
  _DAT_100855c8 = 0;
  _DAT_100854c0 = 0;
  DAT_10085498 = 0;
  DAT_100855d4 = 0;
  _DAT_10087638 = 0;
  _DAT_10085488 = 0;
  _DAT_1008864c = 0;
  DAT_10086620 = 0;
  _DAT_100855d0 = 0;
  DAT_10088648 = 0;
  _DAT_100855cc = 0;
  DAT_10085238 = 0;
  DAT_100854b0 = 0;
  DAT_1008549c = 0;
  DAT_100865d8 = 0;
  DAT_10085478 = 0;
  DAT_1008547c = 0;
  DAT_10085490 = 0;
  DAT_10086624 = _malloc(0x408);
  if (DAT_10086624 == (undefined4 *)0x0) {
    return 0;
  }
  puVar7 = DAT_10086624;
  for (iVar4 = 0x102; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar7 = 0;
    puVar7 = puVar7 + 1;
  }
  *(undefined2 *)DAT_10086624 = 0x300;
  *(undefined2 *)((int)DAT_10086624 + 2) = 0x100;
  DAT_100854a4 = _malloc(0x428);
  if (DAT_100854a4 == (undefined4 *)0x0) {
    sub_10018362(DAT_10086624);
    return 0;
  }
  puVar7 = DAT_100854a4;
  for (iVar4 = 0x10a; iVar4 != 0; iVar4 = iVar4 + -1) {
    *puVar7 = 0;
    puVar7 = puVar7 + 1;
  }
  DAT_100854ac = DAT_100854a4;
  return 1;
}



// 0x10007860 SAL_Shutdown

void SAL_Shutdown(void)

{
  if (DAT_10085238 != 0) {
    sub_10007040();
  }
  if (DAT_100854a4 != 0) {
    sub_10018362(DAT_100854a4);
    DAT_100854a4 = 0;
  }
  if (DAT_10086624 != 0) {
    sub_10018362(DAT_10086624);
    DAT_10086624 = 0;
  }
  return;
}



// 0x100078b0 SAL_DebugPrint

void SAL_DebugPrint(char *param_1)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  
  if (param_1 != (char *)0x0) {
    uVar3 = 0xffffffff;
    pcVar5 = param_1;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      cVar1 = *pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (cVar1 != '\0');
    if (~uVar3 - 1 < 0x1001) {
      sub_10018695(&DAT_10086634,param_1,&stack0x00000008);
      goto LAB_10007908;
    }
  }
  uVar3 = 0xffffffff;
  pcVar5 = s__String_missing_or_too_large__1002e7cc;
  do {
    pcVar6 = pcVar5;
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar6 = pcVar5 + 1;
    cVar1 = *pcVar5;
    pcVar5 = pcVar6;
  } while (cVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar6 + -uVar3;
  pcVar6 = (char *)&DAT_10086634;
  for (uVar4 = uVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 1) {
    *(undefined4 *)pcVar6 = *(undefined4 *)pcVar5;
    pcVar5 = pcVar5 + 4;
    pcVar6 = pcVar6 + 4;
  }
  for (uVar3 = uVar3 & 3; uVar3 != 0; uVar3 = uVar3 - 1) {
    *pcVar6 = *pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar6 = pcVar6 + 1;
  }
LAB_10007908:
  if (DAT_10086630 != 0) {
    iVar2 = sub_10018909(&DAT_100854c8,&DAT_1002e5f8);
    if (iVar2 != 0) {
      sub_1001889c(iVar2,&DAT_1002e7c8,&DAT_10086634);
      sub_100186e6(iVar2);
    }
  }
  OutputDebugStringA((LPCSTR)&DAT_10086634);
  return;
}



// 0x10007950 SAL_ErrorBox

void SAL_ErrorBox(LPCSTR param_1,char *param_2)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  char *pcVar4;
  char *pcVar5;
  
  if (param_2 != (char *)0x0) {
    uVar2 = 0xffffffff;
    pcVar4 = param_2;
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      cVar1 = *pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (cVar1 != '\0');
    if (~uVar2 - 1 < 0x1001) {
      sub_10018695(&DAT_100855d8,param_2,&stack0x0000000c);
      goto LAB_100079a9;
    }
  }
  uVar2 = 0xffffffff;
  pcVar4 = s__String_missing_or_too_large__1002e7cc;
  do {
    pcVar5 = pcVar4;
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar5 = pcVar4 + 1;
    cVar1 = *pcVar4;
    pcVar4 = pcVar5;
  } while (cVar1 != '\0');
  uVar2 = ~uVar2;
  pcVar4 = pcVar5 + -uVar2;
  pcVar5 = (char *)&DAT_100855d8;
  for (uVar3 = uVar2 >> 2; uVar3 != 0; uVar3 = uVar3 - 1) {
    *(undefined4 *)pcVar5 = *(undefined4 *)pcVar4;
    pcVar4 = pcVar4 + 4;
    pcVar5 = pcVar5 + 4;
  }
  for (uVar2 = uVar2 & 3; uVar2 != 0; uVar2 = uVar2 - 1) {
    *pcVar5 = *pcVar4;
    pcVar4 = pcVar4 + 1;
    pcVar5 = pcVar5 + 1;
  }
LAB_100079a9:
  SAL_DebugPrint(&DAT_1002e7c8,&DAT_100855d8);
  if (param_1 != (LPCSTR)0x0) {
    MessageBoxA(DAT_10086620,(LPCSTR)&DAT_100855d8,param_1,0);
    return;
  }
  MessageBoxA(DAT_10086620,(LPCSTR)&DAT_100855d8,s_SAL_Error_1002e7ec,0);
  return;
}



// 0x10007a00 sub_10007a00

void sub_10007a00(undefined4 param_1)

{
  DAT_10086620 = param_1;
  DAT_1008522c = 1;
  return;
}



// 0x10007a20 SAL_TrySetDisplayMode

int SAL_TrySetDisplayMode(undefined4 param_1,undefined4 param_2,undefined4 param_3,int param_4,
                undefined4 param_5)

{
  int iVar1;
  
  if (DAT_10085238 != 0) {
    sub_10007040();
  }
  if (DAT_10085498 < 1) {
    if (DAT_10087634 != 0) {
      DAT_10087634 = 0;
    }
  }
  else if (DAT_10087634 == 0) {
    DAT_10087634 = 1;
  }
  iVar1 = param_4;
  if (param_4 != 0) {
    if (param_4 == 1) {
      iVar1 = SAL_SetDisplayMode(param_1,param_2,param_3);
    }
    else if (param_4 != 2) {
      return 0;
    }
  }
  if (iVar1 == 0) {
    return 0;
  }
  DAT_100865d8 = param_3;
  DAT_1008549c = param_4;
  DAT_10085478 = param_1;
  DAT_1008547c = param_2;
  DAT_100854b0 = param_5;
  return iVar1;
}



// 0x10007ad0 sub_10007ad0

undefined4 sub_10007ad0(void)

{
  return DAT_1008522c;
}



// 0x10007ae0 sub_10007ae0

void sub_10007ae0(void)

{
  int iVar1;
  
  sub_10007030();
  if ((DAT_10088648 != 0) && (DAT_100854b0 != 0)) {
    DAT_10088648 = 0;
    iVar1 = SAL_TrySetDisplayMode(DAT_10085478,DAT_1008547c,DAT_100865d8,DAT_1008549c ^ 1,1);
    if (iVar1 == 0) {
      SAL_DebugPrint(s_SAL__SAL_set_display_mode___fail_1002e7f8);
      SAL_TrySetDisplayMode(DAT_10085478,DAT_1008547c,DAT_100865d8,DAT_1008549c,1);
    }
  }
  return;
}



// 0x10007b60 sub_10007b60

void sub_10007b60(void)

{
  if (DAT_10085238 != 0) {
    SAL_Unused_Sleep();
    return;
  }
  return;
}



// 0x10007b70 sub_10007b70

void sub_10007b70(undefined4 param_1,undefined4 param_2)

{
  if (DAT_10085238 != 0) {
    sub_10007680(param_1,param_2);
  }
  return;
}



// 0x10007b90 sub_10007b90

void sub_10007b90(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  if (DAT_10085238 != 0) {
    sub_100076d0(param_1,param_2,param_3);
  }
  return;
}



// 0x10007bc0 sub_10007bc0

void sub_10007bc0(undefined4 param_1,undefined4 param_2)

{
  if (DAT_10085238 != 0) {
    sub_10007700(param_1,param_2);
  }
  return;
}



// 0x10007be0 sub_10007be0

void sub_10007be0(int *param_1,int *param_2,undefined4 *param_3,undefined4 *param_4,
                 undefined4 *param_5,undefined4 *param_6,undefined4 *param_7,undefined4 *param_8,
                 undefined4 *param_9,uint *param_10,undefined4 *param_11)

{
  uint uVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int *piVar5;
  int *piVar6;
  uint local_c;
  int *local_8;
  int *local_4;
  
  if (DAT_100865d8 == 8) {
    if (param_1 != (int *)0x0) {
      *param_1 = 1;
    }
    if (param_2 != (int *)0x0) {
      *param_2 = 1;
      return;
    }
  }
  else {
    piVar4 = param_1;
    if (DAT_10085238 != 0) {
      if (param_1 != (int *)0x0) {
        *param_1 = (int)(DAT_100865d8 + (DAT_100865d8 >> 0x1f & 7U)) >> 3;
      }
      if (param_2 != (int *)0x0) {
        *param_2 = (int)(DAT_100865d8 + (DAT_100865d8 >> 0x1f & 7U)) >> 3;
      }
      param_2 = DAT_100854a8;
      local_c = DAT_10086608;
      piVar4 = DAT_10085480;
    }
    piVar2 = (int *)0x1f;
    do {
      uVar1 = 1 << ((byte)piVar2 & 0x1f);
      if (((uint)piVar4 & uVar1) != 0) {
        param_1 = piVar2;
      }
      if (((uint)param_2 & uVar1) != 0) {
        local_8 = piVar2;
      }
      if ((local_c & uVar1) != 0) {
        local_4 = piVar2;
      }
      piVar2 = (int *)((int)piVar2 + -1);
    } while (-1 < (int)piVar2);
    iVar3 = 0;
    piVar2 = param_1;
    piVar5 = param_1;
    piVar6 = param_1;
    do {
      uVar1 = 1 << ((byte)iVar3 & 0x1f);
      if (((uint)piVar4 & uVar1) != 0) {
        piVar2 = (int *)((iVar3 - (int)param_1) + 1);
      }
      if (((uint)param_2 & uVar1) != 0) {
        piVar5 = (int *)((iVar3 - (int)local_8) + 1);
      }
      if ((local_c & uVar1) != 0) {
        piVar6 = (int *)((iVar3 - (int)local_4) + 1);
      }
      iVar3 = iVar3 + 1;
    } while (iVar3 < 0x20);
    if (param_3 != (undefined4 *)0x0) {
      *param_3 = param_1;
    }
    if (param_6 != (undefined4 *)0x0) {
      *param_6 = local_8;
    }
    if (param_9 != (undefined4 *)0x0) {
      *param_9 = local_4;
    }
    if (param_4 != (undefined4 *)0x0) {
      *param_4 = piVar4;
    }
    if (param_7 != (undefined4 *)0x0) {
      *param_7 = param_2;
    }
    if (param_10 != (uint *)0x0) {
      *param_10 = local_c;
    }
    if (param_5 != (undefined4 *)0x0) {
      *param_5 = piVar2;
    }
    if (param_8 != (undefined4 *)0x0) {
      *param_8 = piVar5;
    }
    if (param_11 != (undefined4 *)0x0) {
      *param_11 = piVar6;
    }
  }
  return;
}



// 0x10007d70 sub_10007d70

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10007d70(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088668;
  fVar11 = DAT_1008866c;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    if ((uVar12 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e4b0 = (double)((float)param_1[7] * (float)_DAT_1014e588 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)param_1[8] * (float)_DAT_1014e510 + (float)_DAT_1014e5d0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)param_1[9] * (float)_DAT_1014e548 + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      *(ushort *)puVar9 =
           uVar1 & 0x7c00 | SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar4 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar5 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar4) * fVar3);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    do {
      puVar9 = DAT_1014e5d8;
      uVar16 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_1008866c + _DAT_10088678;
      uVar14 = (uint)DAT_10088668 >> 0x10;
      uVar12 = (int)DAT_10088668 + _DAT_10088674;
      DAT_10088668 = (float)(uVar12 + _DAT_10088674);
      DAT_1008866c = (float)(uVar15 + _DAT_10088678);
      uVar12 = CONCAT22(*(undefined2 *)
                         (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                          (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar12 & 0x7c007c00;
      _DAT_1014e510 = uVar12 & 0x3e003e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      fVar6 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar4;
      fVar10 = fVar10 + fVar5;
      fVar4 = fVar4 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar6 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar3 * fVar8);
      uVar14 = DAT_1014e4b0 & 0x3e003e0;
      uVar12 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar5;
      uVar12 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar11;
  DAT_10088668 = fVar10;
  return;
}



// 0x10008110 sub_10008110

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10008110(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088668;
  fVar11 = DAT_1008866c;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    if ((uVar12 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      uVar1 = *(ushort *)
               ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      if (uVar1 != 1) {
        *(ushort *)puVar9 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0x7c00 |
             SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar4 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar5 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar4) * fVar3);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    do {
      puVar9 = DAT_1014e5d8;
      uVar16 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_1008866c + _DAT_10088678;
      uVar14 = (uint)DAT_10088668 >> 0x10;
      uVar12 = (int)DAT_10088668 + _DAT_10088674;
      DAT_10088668 = (float)(uVar12 + _DAT_10088674);
      DAT_1008866c = (float)(uVar15 + _DAT_10088678);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                                    (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0x7c007c00;
      _DAT_1014e510 = DAT_1014e544 & 0x3e003e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar6 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xffffffff7c007c00) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff03e003e0) * fVar4;
      fVar10 = fVar10 + fVar5;
      fVar4 = fVar4 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar6 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar3 * fVar8);
      uVar14 = DAT_1014e4b0 & 0x3e003e0;
      uVar12 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar5;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      if (DAT_1014e544 != 0x10001) {
        *puVar9 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      }
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar11;
  DAT_10088668 = fVar10;
  return;
}



// 0x100084d0 sub_100084d0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100084d0(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  double dVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  short *psVar11;
  uint *puVar12;
  float fVar13;
  float fVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  short sVar18;
  uint uVar19;
  uint uVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar15 = *param_1;
  iVar16 = *param_2 - uVar15;
  fVar13 = DAT_10088668;
  fVar14 = DAT_1008866c;
  if (iVar16 != 0 && (int)uVar15 <= *param_2) {
    uVar17 = iVar16 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar15 * 2);
    puVar12 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar15;
    if ((uVar15 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar3 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar2 = SUB82(_DAT_1014e500,0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      sVar18 = (short)((uint)DAT_10088670 >> 0x10);
      DAT_1014e4fc = uVar17;
      if (*DAT_10067a04 <= sVar18) {
        *DAT_10067a04 = sVar18;
        *(ushort *)puVar12 = SUB82(dVar3,0) & 0x7c00 | uVar2 & 0x3e0 | uVar1 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar17 = DAT_1014e4fc - 1;
      if (uVar17 == 0) {
        return;
      }
      uVar17 = uVar17 - (uVar17 & 1);
      if (uVar17 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar17 >> 1;
    fVar13 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar4 = 1.0 / (float)(int)uVar17;
    fVar8 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar4);
    fVar6 = (float)(int)param_1[0x13];
    fVar7 = (float)param_2[0x13] - fVar6;
    fVar5 = fVar4 * _DAT_1002a224;
    fVar9 = ROUND(((float)param_2[0x11] - fVar13) * fVar5);
    fVar14 = ROUND(((float)param_2[0x12] - fVar8) * fVar5);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar4);
    DAT_10088680 = (int)ROUND(fVar5 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar12 = DAT_1014e5d8;
      psVar11 = DAT_10067a04;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      sVar18 = (short)((uint)DAT_10088670 >> 0x10);
      uVar17 = (uint)DAT_10088668 >> 0x10;
      uVar15 = (int)DAT_10088668 + _DAT_10088674;
      uVar20 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar19 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar15 + _DAT_10088674);
      DAT_1008866c = (float)(uVar19 + _DAT_10088678);
      uVar15 = CONCAT22(*(undefined2 *)
                         (((uVar20 & DAT_1014e564) + (uVar17 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar15 >> 0x10 & DAT_1014e5ac) +
                          (uVar19 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar15 & 0x7c007c00;
      _DAT_1014e510 = uVar15 & 0x3e003e0;
      _DAT_1014e548 = uVar15 & 0x1f001f;
      fVar10 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xffffffff7c007c00) * fVar13;
      fVar4 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff03e003e0) * fVar8;
      fVar13 = fVar13 + fVar9;
      fVar8 = fVar8 + fVar14;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar10 + (float)_DAT_1014e5d0);
      fVar4 = (float)_DAT_1014e548 * fVar6;
      fVar6 = fVar6 + ROUND(fVar7 * fVar5);
      uVar17 = DAT_1014e4b0 & 0x3e003e0;
      uVar15 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar9;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar15 = uVar17 | uVar15 | DAT_1014e4b0 & 0x1f001f;
      DAT_1008867c = sVar18;
      if (*DAT_10067a04 <= sVar18) {
        *DAT_10067a04 = sVar18;
        *puVar12 = uVar15 << 0x10 | uVar15 >> 0x10;
        psVar11[1] = sVar18;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar14;
  DAT_10088668 = fVar13;
  return;
}



// 0x100088f0 sub_100088f0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100088f0(uint *param_1,int *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  uint *puVar8;
  float fVar9;
  float fVar10;
  uint uVar11;
  int iVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar11 = *param_1;
  iVar12 = *param_2 - uVar11;
  fVar9 = DAT_10088668;
  fVar10 = DAT_1008866c;
  if (iVar12 != 0 && (int)uVar11 <= *param_2) {
    uVar13 = iVar12 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar11 * 2);
    puVar8 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar11;
    if ((uVar11 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar13;
      if (*DAT_10067a04 <= (short)((uint)DAT_10088670 >> 0x10)) {
        *(ushort *)puVar8 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0x7c00 |
             SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar13 = DAT_1014e4fc - 1;
      if (uVar13 == 0) {
        return;
      }
      uVar13 = uVar13 - (uVar13 & 1);
      if (uVar13 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar13 >> 1;
    fVar9 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar1 = 1.0 / (float)(int)uVar13;
    fVar5 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar1);
    fVar3 = (float)(int)param_1[0x13];
    fVar4 = (float)param_2[0x13] - fVar3;
    fVar2 = fVar1 * _DAT_1002a224;
    fVar6 = ROUND(((float)param_2[0x11] - fVar9) * fVar2);
    fVar10 = ROUND(((float)param_2[0x12] - fVar5) * fVar2);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar1);
    DAT_10088680 = (int)ROUND(fVar2 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar8 = DAT_1014e5d8;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      DAT_1008867c = (short)((uint)DAT_10088670 >> 0x10);
      uVar13 = (uint)DAT_10088668 >> 0x10;
      uVar11 = (int)DAT_10088668 + _DAT_10088674;
      uVar15 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar14 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar11 + _DAT_10088674);
      DAT_1008866c = (float)(uVar14 + _DAT_10088678);
      uVar11 = CONCAT22(*(undefined2 *)
                         (((uVar15 & DAT_1014e564) + (uVar13 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar11 >> 0x10 & DAT_1014e5ac) +
                          (uVar14 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar11 & 0x7c007c00;
      _DAT_1014e510 = uVar11 & 0x3e003e0;
      _DAT_1014e548 = uVar11 & 0x1f001f;
      fVar7 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar11) & 0xffffffff7c007c00) * fVar9;
      fVar1 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar11) & 0xffffffff03e003e0) * fVar5;
      fVar9 = fVar9 + fVar6;
      fVar5 = fVar5 + fVar10;
      _DAT_1014e4b0 = (double)(fVar1 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar7 + (float)_DAT_1014e5d0);
      fVar1 = (float)_DAT_1014e548 * fVar3;
      fVar3 = fVar3 + ROUND(fVar4 * fVar2);
      uVar13 = DAT_1014e4b0 & 0x3e003e0;
      uVar11 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar1 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar6;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar11 = uVar13 | uVar11 | DAT_1014e4b0 & 0x1f001f;
      if (*DAT_10067a04 <= DAT_1008867c) {
        *puVar8 = uVar11 << 0x10 | uVar11 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar10;
  DAT_10088668 = fVar9;
  return;
}



// 0x10008d10 sub_10008d10

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10008d10(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  double dVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined2 *puVar11;
  uint *puVar12;
  float fVar13;
  float fVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  uint uVar18;
  undefined2 uVar19;
  uint uVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar15 = *param_1;
  iVar16 = *param_2 - uVar15;
  fVar13 = DAT_10088668;
  fVar14 = DAT_1008866c;
  if (iVar16 != 0 && (int)uVar15 <= *param_2) {
    uVar17 = iVar16 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar15 * 2);
    puVar12 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar15;
    if ((uVar15 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar3 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar2 = SUB82(_DAT_1014e500,0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar17;
      *DAT_10067a04 = (short)((uint)DAT_10088670 >> 0x10);
      *(ushort *)puVar12 = SUB82(dVar3,0) & 0x7c00 | uVar2 & 0x3e0 | uVar1 & 0x1f;
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar17 = DAT_1014e4fc - 1;
      if (uVar17 == 0) {
        return;
      }
      uVar17 = uVar17 - (uVar17 & 1);
      if (uVar17 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar17 >> 1;
    fVar13 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar4 = 1.0 / (float)(int)uVar17;
    fVar8 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar4);
    fVar6 = (float)(int)param_1[0x13];
    fVar7 = (float)param_2[0x13] - fVar6;
    fVar5 = fVar4 * _DAT_1002a224;
    fVar9 = ROUND(((float)param_2[0x11] - fVar13) * fVar5);
    fVar14 = ROUND(((float)param_2[0x12] - fVar8) * fVar5);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar4);
    DAT_10088680 = (int)ROUND(fVar5 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar12 = DAT_1014e5d8;
      puVar11 = DAT_10067a04;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      uVar19 = (undefined2)((uint)DAT_10088670 >> 0x10);
      uVar17 = (uint)DAT_10088668 >> 0x10;
      uVar15 = (int)DAT_10088668 + _DAT_10088674;
      uVar20 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar18 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar15 + _DAT_10088674);
      DAT_1008866c = (float)(uVar18 + _DAT_10088678);
      uVar15 = CONCAT22(*(undefined2 *)
                         (((uVar20 & DAT_1014e564) + (uVar17 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar15 >> 0x10 & DAT_1014e5ac) +
                          (uVar18 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar15 & 0x7c007c00;
      _DAT_1014e510 = uVar15 & 0x3e003e0;
      _DAT_1014e548 = uVar15 & 0x1f001f;
      fVar10 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xffffffff7c007c00) * fVar13;
      fVar4 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff03e003e0) * fVar8;
      fVar13 = fVar13 + fVar9;
      fVar8 = fVar8 + fVar14;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar10 + (float)_DAT_1014e5d0);
      fVar4 = (float)_DAT_1014e548 * fVar6;
      fVar6 = fVar6 + ROUND(fVar7 * fVar5);
      uVar17 = DAT_1014e4b0 & 0x3e003e0;
      uVar15 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar9;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar15 = uVar17 | uVar15 | DAT_1014e4b0 & 0x1f001f;
      DAT_1008867c = uVar19;
      *DAT_10067a04 = uVar19;
      *puVar12 = uVar15 << 0x10 | uVar15 >> 0x10;
      puVar11[1] = uVar19;
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar14;
  DAT_10088668 = fVar13;
  return;
}



// 0x10009130 sub_10009130

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10009130(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  double dVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  short *psVar12;
  uint *puVar13;
  float fVar14;
  float fVar15;
  uint uVar16;
  int iVar17;
  uint uVar18;
  short sVar19;
  uint uVar20;
  uint uVar21;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar16 = *param_1;
  iVar17 = *param_2 - uVar16;
  fVar14 = DAT_10088668;
  fVar15 = DAT_1008866c;
  if (iVar17 != 0 && (int)uVar16 <= *param_2) {
    uVar18 = iVar17 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar16 * 2);
    puVar13 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar16;
    if ((uVar16 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar4 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar3 = SUB82(_DAT_1014e500,0);
      uVar2 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar18;
      if ((uVar1 != 1) && (sVar19 = (short)((uint)DAT_10088670 >> 0x10), *DAT_10067a04 <= sVar19)) {
        *DAT_10067a04 = sVar19;
        *(ushort *)puVar13 = SUB82(dVar4,0) & 0x7c00 | uVar3 & 0x3e0 | uVar2 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar18 = DAT_1014e4fc - 1;
      if (uVar18 == 0) {
        return;
      }
      uVar18 = uVar18 - (uVar18 & 1);
      if (uVar18 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar18 >> 1;
    fVar14 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar5 = 1.0 / (float)(int)uVar18;
    fVar9 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar5);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar6 = fVar5 * _DAT_1002a224;
    fVar10 = ROUND(((float)param_2[0x11] - fVar14) * fVar6);
    fVar15 = ROUND(((float)param_2[0x12] - fVar9) * fVar6);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar5);
    DAT_10088680 = (int)ROUND(fVar6 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar13 = DAT_1014e5d8;
      psVar12 = DAT_10067a04;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      sVar19 = (short)((uint)DAT_10088670 >> 0x10);
      uVar18 = (uint)DAT_10088668 >> 0x10;
      uVar16 = (int)DAT_10088668 + _DAT_10088674;
      uVar21 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar20 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar16 + _DAT_10088674);
      DAT_1008866c = (float)(uVar20 + _DAT_10088678);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar21 & DAT_1014e564) + (uVar18 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar16 >> 0x10 & DAT_1014e5ac) +
                                    (uVar20 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0x7c007c00;
      _DAT_1014e510 = DAT_1014e544 & 0x3e003e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar11 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xffffffff7c007c00) * fVar14
      ;
      fVar5 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff03e003e0) * fVar9;
      fVar14 = fVar14 + fVar10;
      fVar9 = fVar9 + fVar15;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar11 + (float)_DAT_1014e5d0);
      fVar5 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar8 * fVar6);
      uVar18 = DAT_1014e4b0 & 0x3e003e0;
      uVar16 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar10;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar16 = uVar18 | uVar16 | DAT_1014e4b0 & 0x1f001f;
      DAT_1008867c = sVar19;
      if ((DAT_1014e544 != 0x10001) && (*DAT_10067a04 <= sVar19)) {
        *DAT_10067a04 = sVar19;
        *puVar13 = uVar16 << 0x10 | uVar16 >> 0x10;
        psVar12[1] = sVar19;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar15;
  DAT_10088668 = fVar14;
  return;
}



// 0x10009570 sub_10009570

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10009570(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088668;
  fVar11 = DAT_1008866c;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar12;
    if ((uVar12 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      if ((uVar1 != 1) && (*DAT_10067a04 <= (short)((uint)DAT_10088670 >> 0x10))) {
        *(ushort *)puVar9 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0x7c00 |
             SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar6 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar4 = (float)(int)param_1[0x13];
    fVar5 = (float)param_2[0x13] - fVar4;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar7 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar6) * fVar3);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    DAT_10088680 = (int)ROUND(fVar3 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar9 = DAT_1014e5d8;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      DAT_1008867c = (short)((uint)DAT_10088670 >> 0x10);
      uVar14 = (uint)DAT_10088668 >> 0x10;
      uVar12 = (int)DAT_10088668 + _DAT_10088674;
      uVar16 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar12 + _DAT_10088674);
      DAT_1008866c = (float)(uVar15 + _DAT_10088678);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                                    (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0x7c007c00;
      _DAT_1014e510 = DAT_1014e544 & 0x3e003e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar8 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xffffffff7c007c00) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff03e003e0) * fVar6;
      fVar10 = fVar10 + fVar7;
      fVar6 = fVar6 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar8 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar4;
      fVar4 = fVar4 + ROUND(fVar5 * fVar3);
      uVar14 = DAT_1014e4b0 & 0x3e003e0;
      uVar12 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar7;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar12 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      if ((DAT_1014e544 != 0x10001) && (*DAT_10067a04 <= DAT_1008867c)) {
        *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar11;
  DAT_10088668 = fVar10;
  return;
}



// 0x100099b0 sub_100099b0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100099b0(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  double dVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  undefined2 *puVar12;
  uint *puVar13;
  float fVar14;
  float fVar15;
  uint uVar16;
  int iVar17;
  uint uVar18;
  uint uVar19;
  undefined2 uVar20;
  uint uVar21;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar16 = *param_1;
  iVar17 = *param_2 - uVar16;
  fVar14 = DAT_10088668;
  fVar15 = DAT_1008866c;
  if (iVar17 != 0 && (int)uVar16 <= *param_2) {
    uVar18 = iVar17 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar16 * 2);
    puVar13 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar16;
    if ((uVar16 & 1) != 0) {
      DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088668 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0x7c007c00;
      _DAT_1014e510 = _DAT_1014e548 & 0x3e003e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar4 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar3 = SUB82(_DAT_1014e500,0);
      uVar2 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar18;
      if (uVar1 != 1) {
        *DAT_10067a04 = (short)((uint)DAT_10088670 >> 0x10);
        *(ushort *)puVar13 = SUB82(dVar4,0) & 0x7c00 | uVar3 & 0x3e0 | uVar2 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar18 = DAT_1014e4fc - 1;
      if (uVar18 == 0) {
        return;
      }
      uVar18 = uVar18 - (uVar18 & 1);
      if (uVar18 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar18 >> 1;
    fVar14 = (float)(int)param_1[0x11];
    DAT_10088668 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_1008866c = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar5 = 1.0 / (float)(int)uVar18;
    fVar9 = (float)(int)param_1[0x12];
    _DAT_10088674 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar5);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar6 = fVar5 * _DAT_1002a224;
    fVar10 = ROUND(((float)param_2[0x11] - fVar14) * fVar6);
    fVar15 = ROUND(((float)param_2[0x12] - fVar9) * fVar6);
    _DAT_10088678 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar5);
    DAT_10088680 = (int)ROUND(fVar6 * ((float)param_2[6] - (float)param_1[6]));
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    do {
      puVar13 = DAT_1014e5d8;
      puVar12 = DAT_10067a04;
      DAT_10088670 = DAT_10088670 + DAT_10088680;
      uVar20 = (undefined2)((uint)DAT_10088670 >> 0x10);
      uVar18 = (uint)DAT_10088668 >> 0x10;
      uVar16 = (int)DAT_10088668 + _DAT_10088674;
      uVar21 = (uint)DAT_1008866c >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar19 = (int)DAT_1008866c + _DAT_10088678;
      DAT_10088668 = (float)(uVar16 + _DAT_10088674);
      DAT_1008866c = (float)(uVar19 + _DAT_10088678);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar21 & DAT_1014e564) + (uVar18 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar16 >> 0x10 & DAT_1014e5ac) +
                                    (uVar19 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0x7c007c00;
      _DAT_1014e510 = DAT_1014e544 & 0x3e003e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar11 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xffffffff7c007c00) * fVar14
      ;
      fVar5 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff03e003e0) * fVar9;
      fVar14 = fVar14 + fVar10;
      fVar9 = fVar9 + fVar15;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar11 + (float)_DAT_1014e5d0);
      fVar5 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar8 * fVar6);
      uVar18 = DAT_1014e4b0 & 0x3e003e0;
      uVar16 = DAT_1014e500 & 0x7c007c00;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar10;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar16 = uVar18 | uVar16 | DAT_1014e4b0 & 0x1f001f;
      DAT_1008867c = uVar20;
      if (DAT_1014e544 != 0x10001) {
        *DAT_10067a04 = uVar20;
        *puVar13 = uVar16 << 0x10 | uVar16 >> 0x10;
        puVar12[1] = uVar20;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_1008866c = fVar15;
  DAT_10088668 = fVar14;
  return;
}



// 0x10009df0 sub_10009df0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10009df0(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  uint uVar4;
  uint *puVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  float10 fVar9;
  float10 fVar10;
  float10 fVar11;
  float10 fVar12;
  float10 fVar13;
  float10 fVar14;
  float10 fVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar7 = *param_2 - uVar2;
  if (uVar7 != 0 && (int)uVar2 <= *param_2) {
    uVar8 = uVar7 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar5 = DAT_1014e5d8;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e268 + (float)_DAT_1014e5d0);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e26c + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      *(ushort *)puVar5 =
           uVar3 & 0x1f | SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x7c00;
      if (uVar7 == 0) {
        return;
      }
      uVar8 = uVar7 - (uVar7 & 1);
      if (uVar8 == 0) {
        return;
      }
    }
    uVar8 = uVar8 >> 1;
    fVar9 = (float10)1 / (float10)uVar8;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar10 = (float10)_DAT_1002e270;
    fVar13 = fVar10 * (float10)(int)uVar2;
    fVar12 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e268;
    fVar15 = (float10)_DAT_1002e268 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar9);
    fVar11 = ROUND(fVar9 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar14 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_1014e4fc = uVar8;
    do {
      puVar5 = DAT_1014e5d8;
      _DAT_1014e4b0 = (double)(fVar13 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar12 + (float10)_DAT_1014e5d0);
      uVar7 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar14 + (float10)_DAT_1014e5d0);
      fVar14 = fVar14 + fVar11;
      uVar6 = DAT_1014e500 & 0x3e003e0;
      uVar4 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar11;
      _DAT_1014e500 = (double)(fVar12 + fVar15);
      fVar13 = fVar13 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar9) * fVar10;
      fVar12 = (float10)_DAT_1014e500;
      fVar11 = (float10)_DAT_1014e4b0;
      uVar7 = uVar7 & 0x7c007c00 | uVar6 | uVar4 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      *puVar5 = uVar7 << 0x10 | uVar7 >> 0x10;
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    DAT_10088668 = (float)fVar14;
    DAT_1008866c = (float)fVar15;
  }
  return;
}



// 0x10009ff0 sub_10009ff0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10009ff0(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  float10 fVar3;
  ushort uVar4;
  ushort uVar5;
  ushort uVar6;
  undefined2 *puVar7;
  int iVar8;
  uint uVar9;
  uint *puVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  undefined2 uVar14;
  float10 fVar15;
  float10 fVar16;
  float10 fVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar12 = *param_2 - uVar2;
  if (uVar12 == 0 || *param_2 < (int)uVar2) {
    _DAT_1014e510 = 0;
    _DAT_1014e514 = 0;
    _DAT_1014e588 = 0;
    _DAT_1014e58c = 0;
    DAT_1014e5d8 = (uint *)DAT_1014e54c;
    return;
  }
  uVar13 = uVar12 + 1;
  DAT_1014e5d8 = (uint *)(DAT_1014e54c + uVar2 * 2);
  puVar10 = DAT_1014e5d8;
  DAT_10067a04 = (undefined2 *)((int)DAT_10067a04 + uVar2 * 2);
  if ((uVar2 & 1) != 0) {
    _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
    _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e268 + (float)_DAT_1014e5d0);
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    uVar5 = SUB82(_DAT_1014e4b0,0);
    uVar6 = SUB82(_DAT_1014e500,0);
    _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e26c + (float)_DAT_1014e5d0);
    uVar4 = SUB82(_DAT_1014e4b0,0);
    DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
    *DAT_10067a04 = (short)((uint)DAT_10088670 >> 0x10);
    *(ushort *)puVar10 = uVar5 & 0x1f | uVar6 & 0x3e0 | uVar4 & 0x7c00;
    if (uVar12 == 0) {
      return;
    }
    DAT_10067a04 = DAT_10067a04 + 1;
    uVar13 = uVar12 - (uVar12 & 1);
    if (uVar13 == 0) {
      return;
    }
  }
  uVar13 = uVar13 >> 1;
  fVar15 = (float10)1 / (float10)uVar13;
  iVar1 = param_2[0x11];
  uVar2 = param_1[0x11];
  fVar16 = (float10)_DAT_1002e270;
  fVar19 = fVar16 * (float10)(int)uVar2;
  fVar18 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e268;
  fVar21 = (float10)_DAT_1002e268 *
           ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar15);
  fVar17 = ROUND(fVar15 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
           (float10)_DAT_1002e250;
  fVar20 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
  DAT_10088670 = (int)ROUND((float)param_1[6]);
  DAT_10088680 = (int)ROUND((float)param_2[6] - (float)param_1[6]);
  DAT_1014e4fc = uVar13;
  do {
    iVar8 = DAT_10088680;
    puVar7 = DAT_10067a04;
    fVar3 = (float10)_DAT_1014e5d0;
    _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_1014e5d0);
    uVar14 = (undefined2)((uint)DAT_10088670 >> 0x10);
    *DAT_10067a04 = uVar14;
    DAT_10088670 = DAT_10088670 + iVar8;
    _DAT_1014e500 = (double)(fVar18 + fVar3);
    fVar3 = (float10)_DAT_1014e5d0;
    puVar7[1] = uVar14;
    puVar10 = DAT_1014e5d8;
    uVar12 = DAT_1014e4b0;
    _DAT_1014e4b0 = (double)(fVar20 + fVar3);
    fVar20 = fVar20 + fVar17;
    uVar11 = DAT_1014e500 & 0x3e003e0;
    uVar9 = DAT_1014e4b0;
    _DAT_1014e4b0 = (double)fVar17;
    _DAT_1014e500 = (double)(fVar18 + fVar21);
    fVar19 = fVar19 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar15) * fVar16;
    fVar18 = (float10)_DAT_1014e500;
    fVar17 = (float10)_DAT_1014e4b0;
    uVar12 = uVar12 & 0x7c007c00 | uVar11 | uVar9 & 0x1f001f;
    DAT_1014e5d8 = DAT_1014e5d8 + 1;
    *puVar10 = uVar12 << 0x10 | uVar12 >> 0x10;
    DAT_10067a04 = DAT_10067a04 + 2;
    uVar13 = uVar13 - 1;
  } while (uVar13 != 0);
  DAT_10088668 = (float)fVar20;
  DAT_1008866c = (float)fVar21;
  return;
}



// 0x1000a250 sub_1000a250

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1000a250(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  ushort uVar4;
  ushort uVar5;
  short *psVar6;
  int iVar7;
  uint uVar8;
  uint *puVar9;
  short sVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  float10 fVar14;
  float10 fVar15;
  float10 fVar16;
  float10 fVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar12 = *param_2 - uVar2;
  if (uVar12 != 0 && (int)uVar2 <= *param_2) {
    uVar13 = uVar12 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar9 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar2;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e268 + (float)_DAT_1014e5d0);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      uVar4 = SUB82(_DAT_1014e4b0,0);
      uVar5 = SUB82(_DAT_1014e500,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e26c + (float)_DAT_1014e5d0);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      sVar10 = (short)((uint)DAT_10088670 >> 0x10);
      if (*DAT_10067a04 <= sVar10) {
        *DAT_10067a04 = sVar10;
        *(ushort *)puVar9 = uVar4 & 0x1f | uVar5 & 0x3e0 | uVar3 & 0x7c00;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      if (uVar12 == 0) {
        return;
      }
      uVar13 = uVar12 - (uVar12 & 1);
      if (uVar13 == 0) {
        return;
      }
    }
    uVar13 = uVar13 >> 1;
    fVar14 = (float10)1 / (float10)uVar13;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar15 = (float10)_DAT_1002e270;
    fVar18 = fVar15 * (float10)(int)uVar2;
    fVar17 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e268;
    fVar20 = (float10)_DAT_1002e268 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar14);
    fVar16 = ROUND(fVar14 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar19 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    DAT_10088680 = (int)ROUND((float)param_2[6] - (float)param_1[6]);
    DAT_1014e4fc = uVar13;
    do {
      puVar9 = DAT_1014e5d8;
      iVar7 = DAT_10088680;
      psVar6 = DAT_10067a04;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar17 + (float10)_DAT_1014e5d0);
      uVar12 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_1014e5d0);
      fVar19 = fVar19 + fVar16;
      uVar11 = DAT_1014e500 & 0x3e003e0;
      uVar8 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar16;
      _DAT_1014e500 = (double)(fVar17 + fVar20);
      fVar18 = fVar18 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar14) * fVar15;
      fVar17 = (float10)_DAT_1014e500;
      fVar16 = (float10)_DAT_1014e4b0;
      uVar12 = uVar12 & 0x7c007c00 | uVar11 | uVar8 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      sVar10 = (short)((uint)DAT_10088670 >> 0x10);
      if (*DAT_10067a04 <= sVar10) {
        *DAT_10067a04 = sVar10;
        DAT_10088670 = DAT_10088670 + iVar7;
        psVar6[1] = sVar10;
        *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      uVar13 = uVar13 - 1;
    } while (uVar13 != 0);
    DAT_10088668 = (float)fVar19;
    DAT_1008866c = (float)fVar20;
  }
  return;
}



// 0x1000a4b0 sub_1000a4b0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1000a4b0(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  uint uVar4;
  uint *puVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  float10 fVar9;
  float10 fVar10;
  float10 fVar11;
  float10 fVar12;
  float10 fVar13;
  float10 fVar14;
  float10 fVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar7 = *param_2 - uVar2;
  if (uVar7 != 0 && (int)uVar2 <= *param_2) {
    uVar8 = uVar7 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar5 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar2;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e268 + (float)_DAT_1014e5d0);
      DAT_10088670 = (int)ROUND((float)param_1[6]);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e26c + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      if (*DAT_10067a04 <= (short)((uint)DAT_10088670 >> 0x10)) {
        *(ushort *)puVar5 =
             uVar3 & 0x1f | SUB82(_DAT_1014e500,0) & 0x3e0 | SUB82(_DAT_1014e4b0,0) & 0x7c00;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      if (uVar7 == 0) {
        return;
      }
      uVar8 = uVar7 - (uVar7 & 1);
      if (uVar8 == 0) {
        return;
      }
    }
    uVar8 = uVar8 >> 1;
    fVar9 = (float10)1 / (float10)uVar8;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar10 = (float10)_DAT_1002e270;
    fVar13 = fVar10 * (float10)(int)uVar2;
    fVar12 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e268;
    fVar15 = (float10)_DAT_1002e268 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar9);
    fVar11 = ROUND(fVar9 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar14 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_10088670 = (int)ROUND((float)param_1[6]);
    DAT_10088680 = (int)ROUND((float)param_2[6] - (float)param_1[6]);
    DAT_1014e4fc = uVar8;
    do {
      puVar5 = DAT_1014e5d8;
      _DAT_1014e4b0 = (double)(fVar13 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar12 + (float10)_DAT_1014e5d0);
      uVar7 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar14 + (float10)_DAT_1014e5d0);
      fVar14 = fVar14 + fVar11;
      uVar6 = DAT_1014e500 & 0x3e003e0;
      uVar4 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar11;
      _DAT_1014e500 = (double)(fVar12 + fVar15);
      fVar13 = fVar13 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar9) * fVar10;
      fVar12 = (float10)_DAT_1014e500;
      fVar11 = (float10)_DAT_1014e4b0;
      uVar7 = uVar7 & 0x7c007c00 | uVar6 | uVar4 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      if (*DAT_10067a04 <= (short)((uint)DAT_10088670 >> 0x10)) {
        DAT_10088670 = DAT_10088670 + DAT_10088680;
        *puVar5 = uVar7 << 0x10 | uVar7 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    DAT_10088668 = (float)fVar14;
    DAT_1008866c = (float)fVar15;
  }
  return;
}



// 0x1000a710 sub_1000a710

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_1000a710(int param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  double dVar2;
  float fVar3;
  float fVar4;
  ulonglong uVar5;
  short *psVar6;
  short sVar7;
  uint uVar8;
  byte bVar9;
  uint uVar12;
  int iVar13;
  byte *pbVar14;
  uint uVar15;
  uint uVar16;
  int iVar17;
  uint *puVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  byte bVar10;
  byte bVar11;
  
  DAT_1014e5d8 = DAT_1014e54c;
  uVar12 = param_2 - param_1;
  if (uVar12 != 0 && param_1 <= param_2) {
    fVar19 = (float10)param_3;
    puVar18 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar12 >> 4;
    DAT_102bc998 = uVar12 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    fVar20 = (float10)param_1;
    fVar26 = (float10)DAT_1014e534 * fVar19 + (float10)DAT_1014e530 * fVar20 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar25 = (float10)DAT_1014e598 * fVar20 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar19
    ;
    fVar27 = (float10)DAT_1014e53c * fVar20 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar19
    ;
    fVar19 = ((float10)1 / fVar27) * fVar25;
    DAT_102bc9d8 = (int)ROUND(fVar27 * (float10)_DAT_1002e15c);
    fVar20 = fVar27 + (float10)DAT_1014e4a4;
    fVar27 = ((float10)1 / fVar27) * fVar26;
    fVar25 = fVar25 + (float10)DAT_1014e578;
    fVar26 = fVar26 + (float10)_DAT_1014e4cc;
    fVar21 = ((float10)1 / fVar20) * fVar25;
    fVar22 = ((float10)1 / fVar20) * fVar26;
    DAT_102bc968 = DAT_1014e508;
    psVar6 = DAT_10067a04;
    iVar13 = DAT_102bc9d8;
    while( true ) {
      bVar9 = (byte)DAT_1014e4b8;
      bVar10 = (byte)DAT_1014e4ac;
      bVar11 = (byte)DAT_1014e5b4;
      DAT_10067a04 = psVar6;
      if (_DAT_102bc994 == 0) break;
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar12 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar8 = DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar21 - fVar19) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar27) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar12 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar12, (int)uVar12 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar8 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar8, (int)uVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar9 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar9 & 0x1f) & 0xff;
      pbVar14 = (byte *)(((DAT_102bc9a4 >> (bVar10 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar10 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100;
      pbVar14 = pbVar14 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      DAT_102bc97c = ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)((float10)1 / (fVar20 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar26 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar20 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar25 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar21;
      fVar4 = (float)_DAT_102bc9b8;
      fVar3 = (float)_DAT_102bc99c;
      dVar2 = (double)_DAT_102bc988;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      iVar17 = DAT_102bc9b0 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar17);
      uVar8 = uVar12 + iVar17;
      uVar16 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar8 + iVar17;
      uVar8 = CONCAT22(*(undefined2 *)
                        (DAT_102bc968 +
                        ((uVar12 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >>
                        0x10) * 2),
                       *(undefined2 *)
                        (DAT_102bc968 + ((uVar8 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2));
      uVar16 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar8) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar12 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar8 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar8) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar12 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + iVar17;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      DAT_102bc9d8 = iVar13 + DAT_102bc958;
      sVar7 = (short)((uint)iVar13 >> 0x10);
      if (*psVar6 < sVar7) {
        *puVar18 = uVar8 << 0x10 | uVar8 >> 0x10;
        *psVar6 = sVar7;
        psVar6[1] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[2] < sVar7) {
        puVar18[1] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[2] = sVar7;
        psVar6[3] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[4] < sVar7) {
        puVar18[2] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[4] = sVar7;
        psVar6[5] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[6] < sVar7) {
        puVar18[3] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[6] = sVar7;
        psVar6[7] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[8] < sVar7) {
        puVar18[4] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[8] = sVar7;
        psVar6[9] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[10] < sVar7) {
        puVar18[5] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[10] = sVar7;
        psVar6[0xb] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xc] < sVar7) {
        puVar18[6] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[0xc] = sVar7;
        psVar6[0xd] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar12 & _DAT_1014e5a8) + (uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar12 & 0x7c007c00;
      _DAT_1014e510 = uVar12 & 0x3e003e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      dVar2 = (double)_DAT_1014e548 * dVar2 + _DAT_1014e5d0;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84(dVar2,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar12 = DAT_1014e500 & 0x1f001f;
      uVar5 = (ulonglong)_DAT_1014e4b0 & 0xffffffff03e003e0;
      _DAT_1014e500 = (double)CONCAT44((int)((ulonglong)dVar2 >> 0x20),fVar3);
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)_DAT_1014e4b0 >> 0x20),fVar4);
      fVar19 = (float10)_DAT_102bc9d0;
      fVar27 = (float10)_DAT_102bc9d4;
      uVar12 = uVar12 | uVar8 & 0x7c007c00 | (uint)uVar5;
      fVar25 = (float10)_DAT_102bc9c8;
      fVar20 = (float10)_DAT_102bc9cc;
      fVar26 = (float10)_DAT_102bc9c0;
      fVar22 = (float10)_DAT_102bc9c4;
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xe] < sVar7) {
        puVar18[7] = uVar12 << 0x10 | uVar12 >> 0x10;
        psVar6[0xe] = sVar7;
        psVar6[0xf] = sVar7;
      }
      fVar21 = fVar22 * fVar25;
      fVar22 = fVar22 * fVar26;
      puVar18 = puVar18 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      _DAT_102bc994 = _DAT_102bc994 - 1;
      psVar6 = DAT_10067a04;
      iVar13 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar13;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar12 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar23 = (float10)_DAT_102bc9dc;
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar8 = DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar22 = fVar20;
      fVar24 = fVar27;
      fVar20 = fVar19;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar25;
        fVar20 = (float10)param_3;
        fVar25 = (float10)param_2;
        fVar26 = (float10)DAT_1014e534 * fVar20 +
                 (float10)DAT_1014e530 * fVar25 + (float10)DAT_1014e584;
        fVar23 = (float10)DAT_1014e598 * fVar25 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar20;
        fVar25 = (float10)DAT_1014e53c * fVar25 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar20;
        fVar20 = ((float10)1 / fVar25) * fVar23;
        fVar24 = ((float10)1 / fVar25) * fVar26;
        _DAT_102bc9b0 =
             (double)((fVar20 - fVar19) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar24 - fVar27) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar21 = fVar23;
        fVar22 = fVar23;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar12 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar12, (int)uVar12 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar8 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar8, (int)uVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar9 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar9 & 0x1f) & 0xff;
      pbVar14 = (byte *)(((DAT_102bc9a4 >> (bVar10 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar10 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100;
      pbVar14 = pbVar14 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      DAT_102bc97c = ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)fVar23;
      _DAT_102bc9c0 = (float)fVar21;
      _DAT_102bc9cc = (float)fVar26;
      _DAT_102bc9c8 = (float)fVar22;
      _DAT_102bc9d4 = (float)fVar25;
      _DAT_102bc9d0 = (float)fVar24;
      fVar26 = (float10)_DAT_102bc9b8;
      fVar21 = (float10)_DAT_102bc99c;
      fVar22 = (float10)_DAT_102bc988;
      uVar8 = DAT_10067968 + DAT_1014e4dc;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar11 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar6 = DAT_10067a04;
        uVar15 = uVar8 & _DAT_1014e4e8;
        uVar8 = uVar15 + _DAT_102bc9a8;
        uVar15 = (uint)*(ushort *)(DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar15 >> 0x10) * 2);
        uVar12 = uVar12 + DAT_102bc9b0;
        _DAT_1014e588 = uVar15 & 0x7c007c00;
        _DAT_1014e510 = uVar15 & 0x3e003e0;
        _DAT_1014e548 = uVar15 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xffffffff7c007c00) *
                      fVar26 + (float10)_DAT_1014e5d0);
        dVar2 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar22 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff03e003e0) *
                      fVar21 + (float10)_DAT_1014e5d0);
        sVar7 = (short)((uint)iVar13 >> 0x10);
        if (*DAT_10067a04 < sVar7) {
          *(ushort *)puVar18 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar2,0) & 0x7c00 |
               SUB82(_DAT_1014e4b0,0) & 0x3e0;
          *psVar6 = sVar7;
        }
        uVar15 = DAT_102bc998;
        iVar13 = iVar13 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar18 = (uint *)((int)puVar18 + 2);
        fVar25 = fVar19;
        fVar27 = fVar19;
      } while (0 < (int)uVar15);
    }
    ffree(fVar22);
    ffree(fVar21);
    ffree(fVar26);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar27);
    ffree(fVar19);
  }
  return;
}



// 0x1000b9d0 sub_1000b9d0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_1000b9d0(int param_1,int param_2,int param_3)

{
  double dVar1;
  float fVar2;
  float fVar3;
  ulonglong uVar4;
  undefined2 *puVar5;
  uint uVar6;
  byte bVar7;
  uint uVar10;
  int iVar11;
  byte *pbVar12;
  uint uVar13;
  uint uVar14;
  int iVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  uint *puVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  byte bVar8;
  byte bVar9;
  
  DAT_1014e5d8 = DAT_1014e54c;
  uVar10 = param_2 - param_1;
  if (uVar10 != 0 && param_1 <= param_2) {
    fVar19 = (float10)param_3;
    puVar18 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar10 >> 4;
    DAT_102bc998 = uVar10 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    fVar20 = (float10)param_1;
    fVar26 = (float10)DAT_1014e534 * fVar19 + (float10)DAT_1014e530 * fVar20 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar25 = (float10)DAT_1014e598 * fVar20 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar19
    ;
    fVar27 = (float10)DAT_1014e53c * fVar20 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar19
    ;
    fVar19 = ((float10)1 / fVar27) * fVar25;
    DAT_102bc9d8 = (int)ROUND(fVar27 * (float10)_DAT_1002e15c);
    fVar20 = fVar27 + (float10)DAT_1014e4a4;
    fVar27 = ((float10)1 / fVar27) * fVar26;
    fVar25 = fVar25 + (float10)DAT_1014e578;
    fVar26 = fVar26 + (float10)_DAT_1014e4cc;
    fVar21 = ((float10)1 / fVar20) * fVar25;
    fVar22 = ((float10)1 / fVar20) * fVar26;
    DAT_102bc968 = DAT_1014e508;
    puVar5 = DAT_10067a04;
    iVar11 = DAT_102bc9d8;
    while( true ) {
      bVar7 = (byte)DAT_1014e4b8;
      bVar8 = (byte)DAT_1014e4ac;
      bVar9 = (byte)DAT_1014e5b4;
      DAT_10067a04 = puVar5;
      if (_DAT_102bc994 == 0) break;
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar10 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar6 = DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar21 - fVar19) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar27) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar10 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar10, (int)uVar10 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar6 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar6, (int)uVar6 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar7 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar7 & 0x1f) & 0xff;
      pbVar12 = (byte *)(((DAT_102bc9a4 >> (bVar8 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar8 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100;
      pbVar12 = pbVar12 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      DAT_102bc97c = ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)((float10)1 / (fVar20 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar26 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar20 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar25 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar21;
      fVar3 = (float)_DAT_102bc9b8;
      fVar2 = (float)_DAT_102bc99c;
      dVar1 = (double)_DAT_102bc988;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      iVar15 = DAT_102bc9b0 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar15);
      uVar6 = uVar10 + iVar15;
      uVar14 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar6 + iVar15;
      uVar6 = CONCAT22(*(undefined2 *)
                        (DAT_102bc968 +
                        ((uVar10 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >>
                        0x10) * 2),
                       *(undefined2 *)
                        (DAT_102bc968 + ((uVar6 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar14 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar6) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar10 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar6 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar6) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar10 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + iVar15;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = iVar11 + DAT_102bc958;
      *puVar18 = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      *puVar5 = uVar16;
      puVar5[1] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[1] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[2] = uVar16;
      puVar5[3] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[2] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[4] = uVar16;
      puVar5[5] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[3] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[6] = uVar16;
      puVar5[7] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[4] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[8] = uVar16;
      puVar5[9] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[5] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[10] = uVar16;
      puVar5[0xb] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0x7c007c00 | DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[6] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[0xc] = uVar16;
      puVar5[0xd] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 +
                                ((uVar10 & _DAT_1014e5a8) + uVar14 + _DAT_102bc9a8 >> 0x10) * 2));
      _DAT_1014e588 = uVar10 & 0x7c007c00;
      _DAT_1014e510 = uVar10 & 0x3e003e0;
      _DAT_1014e548 = uVar10 & 0x1f001f;
      dVar1 = (double)_DAT_1014e548 * dVar1 + _DAT_1014e5d0;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84(dVar1,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar10 = DAT_1014e500 & 0x1f001f;
      uVar4 = (ulonglong)_DAT_1014e4b0 & 0xffffffff03e003e0;
      _DAT_1014e500 = (double)CONCAT44((int)((ulonglong)dVar1 >> 0x20),fVar2);
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)_DAT_1014e4b0 >> 0x20),fVar3);
      fVar19 = (float10)_DAT_102bc9d0;
      fVar27 = (float10)_DAT_102bc9d4;
      uVar10 = uVar10 | uVar6 & 0x7c007c00 | (uint)uVar4;
      fVar25 = (float10)_DAT_102bc9c8;
      fVar20 = (float10)_DAT_102bc9cc;
      fVar26 = (float10)_DAT_102bc9c0;
      fVar22 = (float10)_DAT_102bc9c4;
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[7] = uVar10 << 0x10 | uVar10 >> 0x10;
      uVar17 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[0xe] = uVar17;
      puVar5[0xf] = uVar17;
      fVar21 = fVar22 * fVar25;
      fVar22 = fVar22 * fVar26;
      puVar18 = puVar18 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      _DAT_102bc994 = _DAT_102bc994 - 1;
      puVar5 = DAT_10067a04;
      iVar11 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar11;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar10 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar23 = (float10)_DAT_102bc9dc;
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar6 = DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar22 = fVar20;
      fVar24 = fVar27;
      fVar20 = fVar19;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar25;
        fVar20 = (float10)param_3;
        fVar25 = (float10)param_2;
        fVar26 = (float10)DAT_1014e534 * fVar20 +
                 (float10)DAT_1014e530 * fVar25 + (float10)DAT_1014e584;
        fVar23 = (float10)DAT_1014e598 * fVar25 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar20;
        fVar25 = (float10)DAT_1014e53c * fVar25 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar20;
        fVar20 = ((float10)1 / fVar25) * fVar23;
        fVar24 = ((float10)1 / fVar25) * fVar26;
        _DAT_102bc9b0 =
             (double)((fVar20 - fVar19) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar24 - fVar27) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar21 = fVar23;
        fVar22 = fVar23;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar10 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar10, (int)uVar10 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar6 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar6, (int)uVar6 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar7 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar7 & 0x1f) & 0xff;
      pbVar12 = (byte *)(((DAT_102bc9a4 >> (bVar8 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar8 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100;
      pbVar12 = pbVar12 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      DAT_102bc97c = ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)fVar23;
      _DAT_102bc9c0 = (float)fVar21;
      _DAT_102bc9cc = (float)fVar26;
      _DAT_102bc9c8 = (float)fVar22;
      _DAT_102bc9d4 = (float)fVar25;
      _DAT_102bc9d0 = (float)fVar24;
      fVar26 = (float10)_DAT_102bc9b8;
      fVar21 = (float10)_DAT_102bc99c;
      fVar22 = (float10)_DAT_102bc988;
      uVar6 = DAT_10067968 + DAT_1014e4dc;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar9 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        puVar5 = DAT_10067a04;
        uVar13 = uVar6 & _DAT_1014e4e8;
        uVar6 = uVar13 + _DAT_102bc9a8;
        uVar13 = (uint)*(ushort *)(DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar13 >> 0x10) * 2);
        uVar10 = uVar10 + DAT_102bc9b0;
        _DAT_1014e588 = uVar13 & 0x7c007c00;
        _DAT_1014e510 = uVar13 & 0x3e003e0;
        _DAT_1014e548 = uVar13 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar13) & 0xffffffff7c007c00) *
                      fVar26 + (float10)_DAT_1014e5d0);
        dVar1 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar22 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar13) & 0xffffffff03e003e0) *
                      fVar21 + (float10)_DAT_1014e5d0);
        *(ushort *)puVar18 =
             SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar1,0) & 0x7c00 |
             SUB82(_DAT_1014e4b0,0) & 0x3e0;
        *puVar5 = (short)((uint)iVar11 >> 0x10);
        uVar13 = DAT_102bc998;
        iVar11 = iVar11 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar18 = (uint *)((int)puVar18 + 2);
        fVar25 = fVar19;
        fVar27 = fVar19;
      } while (0 < (int)uVar13);
    }
    ffree(fVar22);
    ffree(fVar21);
    ffree(fVar26);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar27);
    ffree(fVar19);
  }
  return;
}



// 0x1000cc50 sub_1000cc50

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_1000cc50(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  undefined2 uVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  short *psVar7;
  short sVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  uint *puVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  
  _DAT_102bc9b8 = param_4;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  DAT_1014e5d8 = DAT_1014e54c;
  uVar12 = param_2 - param_1;
  if (uVar12 != 0 && param_1 <= param_2) {
    fVar18 = (float10)param_3;
    fVar19 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar12;
    puVar17 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar12 >> 4;
    DAT_102bc998 = uVar12 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar25 = (float10)DAT_1014e534 * fVar18 + (float10)DAT_1014e530 * fVar19 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar24 = (float10)DAT_1014e598 * fVar19 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar18
    ;
    fVar26 = (float10)DAT_1014e53c * fVar19 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar18
    ;
    fVar18 = ((float10)1 / fVar26) * fVar24;
    DAT_102bc9d8 = (int)ROUND(fVar26 * (float10)_DAT_1002e15c);
    fVar19 = fVar26 + (float10)DAT_1014e4a4;
    fVar26 = ((float10)1 / fVar26) * fVar25;
    fVar24 = fVar24 + (float10)DAT_1014e578;
    fVar25 = fVar25 + (float10)_DAT_1014e4cc;
    fVar20 = ((float10)1 / fVar19) * fVar24;
    fVar21 = ((float10)1 / fVar19) * fVar25;
    DAT_1014e4fc = uVar12;
    DAT_102bc968 = DAT_1014e508;
    psVar7 = DAT_10067a04;
    iVar13 = DAT_102bc9d8;
    for (; bVar11 = (byte)DAT_1014e5b4, DAT_10067a04 = psVar7, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar9 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar10 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar20 - fVar18) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar26) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar9 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar9, iVar9 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar10 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar10, iVar10 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar19 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar25 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar19 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar24 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar20;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      iVar9 = DAT_102bc9b0 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar9);
      uVar14 = uVar12 + iVar9;
      uVar16 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar14 + iVar9;
      uVar12 = CONCAT22(*(undefined2 *)
                         (DAT_102bc968 +
                         ((uVar12 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8)
                         >> 0x10) * 2),
                        *(undefined2 *)
                         (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2));
      uVar16 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar3 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar5 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar2 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + iVar9;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      DAT_102bc9d8 = iVar13 + DAT_102bc958;
      sVar8 = (short)((uint)iVar13 >> 0x10);
      if (*psVar7 < sVar8) {
        *puVar17 = uVar14 << 0x10 | uVar14 >> 0x10;
        *psVar7 = sVar8;
        psVar7[1] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[2] < sVar8) {
        puVar17[1] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[2] = sVar8;
        psVar7[3] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[4] < sVar8) {
        puVar17[2] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[4] = sVar8;
        psVar7[5] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[6] < sVar8) {
        puVar17[3] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[6] = sVar8;
        psVar7[7] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[8] < sVar8) {
        puVar17[4] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[8] = sVar8;
        psVar7[9] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[10] < sVar8) {
        puVar17[5] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[10] = sVar8;
        psVar7[0xb] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xc] < sVar8) {
        puVar17[6] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[0xc] = sVar8;
        psVar7[0xd] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar12 & _DAT_1014e5a8) + (uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar12 & 0x7c007c00;
      _DAT_1014e510 = uVar12 & 0x3e003e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      dVar4 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff03e003e0) * dVar3 +
              _DAT_1014e5d0;
      dVar6 = (double)_DAT_1014e548 * dVar5 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xffffffff7c007c00) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar6,0);
      _DAT_102bc988 = (int)ROUND(dVar5 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar3 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar2 + _DAT_102bc940);
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      uVar14 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar6 >> 0x20);
      DAT_1014e500 = (float)fVar18;
      DAT_1014e4b0 = (float)fVar18;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar4 >> 0x20),DAT_1014e4b0);
      fVar18 = (float10)_DAT_102bc9d0;
      fVar26 = (float10)_DAT_102bc9d4;
      uVar12 = uVar14 | uVar12 | (uint)((ulonglong)dVar4 & 0xffffffff03e003e0);
      fVar24 = (float10)_DAT_102bc9c8;
      fVar19 = (float10)_DAT_102bc9cc;
      fVar25 = (float10)_DAT_102bc9c0;
      fVar21 = (float10)_DAT_102bc9c4;
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xe] < sVar8) {
        puVar17[7] = uVar12 << 0x10 | uVar12 >> 0x10;
        psVar7[0xe] = sVar8;
        psVar7[0xf] = sVar8;
      }
      fVar20 = fVar21 * fVar24;
      fVar21 = fVar21 * fVar25;
      puVar17 = puVar17 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      psVar7 = DAT_10067a04;
      iVar13 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar13;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar9 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar22 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar10 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar21 = fVar19;
      fVar23 = fVar26;
      fVar19 = fVar18;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar24;
        fVar19 = (float10)param_3;
        fVar24 = (float10)param_2;
        fVar25 = (float10)DAT_1014e534 * fVar19 +
                 (float10)DAT_1014e530 * fVar24 + (float10)DAT_1014e584;
        fVar22 = (float10)DAT_1014e598 * fVar24 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar19;
        fVar24 = (float10)DAT_1014e53c * fVar24 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar19;
        fVar19 = ((float10)1 / fVar24) * fVar22;
        fVar23 = ((float10)1 / fVar24) * fVar25;
        _DAT_102bc9b0 =
             (double)((fVar19 - fVar18) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar23 - fVar26) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar20 = fVar22;
        fVar21 = fVar22;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar9 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar9, iVar9 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar10 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar10, iVar10 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar22;
      _DAT_102bc9c0 = (float)fVar20;
      _DAT_102bc9cc = (float)fVar25;
      _DAT_102bc9c8 = (float)fVar21;
      _DAT_102bc9d4 = (float)fVar24;
      _DAT_102bc9d0 = (float)fVar23;
      fVar25 = (float10)_DAT_102bc9b8;
      fVar20 = (float10)_DAT_102bc99c;
      fVar21 = (float10)_DAT_102bc988;
      uVar14 = DAT_10067968 + DAT_1014e4dc;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar11 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar7 = DAT_10067a04;
        uVar15 = uVar14 & _DAT_1014e4e8;
        uVar14 = uVar15 + _DAT_102bc9a8;
        uVar15 = (uint)*(ushort *)(DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar15 >> 0x10) * 2);
        uVar12 = uVar12 + DAT_102bc9b0;
        _DAT_1014e588 = uVar15 & 0x7c007c00;
        _DAT_1014e510 = uVar15 & 0x3e003e0;
        _DAT_1014e548 = uVar15 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xffffffff7c007c00) *
                      fVar25 + (float10)_DAT_1014e5d0);
        dVar2 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar21 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff03e003e0) *
                      fVar20 + (float10)_DAT_1014e5d0);
        sVar8 = (short)((uint)iVar13 >> 0x10);
        if (*DAT_10067a04 < sVar8) {
          *(ushort *)puVar17 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar2,0) & 0x7c00 |
               SUB82(_DAT_1014e4b0,0) & 0x3e0;
          *psVar7 = sVar8;
        }
        uVar15 = DAT_102bc998;
        iVar13 = iVar13 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar17 = (uint *)((int)puVar17 + 2);
        fVar24 = fVar18;
        fVar26 = fVar18;
      } while (0 < (int)uVar15);
    }
    ffree(fVar21);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar19);
    ffree(fVar24);
    ffree(fVar26);
    ffree(fVar18);
  }
  return;
}



// 0x1000dd40 sub_1000dd40

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_1000dd40(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  double dVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  undefined2 *puVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  uint uVar10;
  int iVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  uint *puVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  
  _DAT_102bc9b8 = param_4;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  DAT_1014e5d8 = DAT_1014e54c;
  uVar10 = param_2 - param_1;
  if (uVar10 != 0 && param_1 <= param_2) {
    fVar18 = (float10)param_3;
    fVar19 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar10;
    puVar17 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar10 >> 4;
    DAT_102bc998 = uVar10 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar25 = (float10)DAT_1014e534 * fVar18 + (float10)DAT_1014e530 * fVar19 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar24 = (float10)DAT_1014e598 * fVar19 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar18
    ;
    fVar26 = (float10)DAT_1014e53c * fVar19 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar18
    ;
    fVar18 = ((float10)1 / fVar26) * fVar24;
    DAT_102bc9d8 = (int)ROUND(fVar26 * (float10)_DAT_1002e15c);
    fVar19 = fVar26 + (float10)DAT_1014e4a4;
    fVar26 = ((float10)1 / fVar26) * fVar25;
    fVar24 = fVar24 + (float10)DAT_1014e578;
    fVar25 = fVar25 + (float10)_DAT_1014e4cc;
    fVar20 = ((float10)1 / fVar19) * fVar24;
    fVar21 = ((float10)1 / fVar19) * fVar25;
    DAT_1014e4fc = uVar10;
    DAT_102bc968 = DAT_1014e508;
    puVar6 = DAT_10067a04;
    iVar11 = DAT_102bc9d8;
    for (; bVar9 = (byte)DAT_1014e5b4, DAT_10067a04 = puVar6, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar7 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar8 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar20 - fVar18) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar26) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar7 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar7, iVar7 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar8 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar8, iVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar19 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar25 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar19 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar24 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar20;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      iVar7 = DAT_102bc9b0 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar7);
      uVar12 = uVar10 + iVar7;
      uVar14 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar12 + iVar7;
      uVar10 = CONCAT22(*(undefined2 *)
                         (DAT_102bc968 +
                         ((uVar10 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8)
                         >> 0x10) * 2),
                        *(undefined2 *)
                         (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar14 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar2 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar4 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar1 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + iVar7;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = iVar11 + DAT_102bc958;
      *puVar17 = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      *puVar6 = uVar15;
      puVar6[1] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[1] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[2] = uVar15;
      puVar6[3] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[2] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[4] = uVar15;
      puVar6[5] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[3] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[6] = uVar15;
      puVar6[7] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[4] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[8] = uVar15;
      puVar6[9] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[5] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[10] = uVar15;
      puVar6[0xb] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[6] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[0xc] = uVar15;
      puVar6[0xd] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 +
                                ((uVar10 & _DAT_1014e5a8) + (uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8)
                                >> 0x10) * 2));
      _DAT_1014e588 = uVar10 & 0x7c007c00;
      _DAT_1014e510 = uVar10 & 0x3e003e0;
      _DAT_1014e548 = uVar10 & 0x1f001f;
      dVar3 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff03e003e0) * dVar2 +
              _DAT_1014e5d0;
      dVar5 = (double)_DAT_1014e548 * dVar4 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xffffffff7c007c00) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar5,0);
      _DAT_102bc988 = (int)ROUND(dVar4 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar2 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar1 + _DAT_102bc940);
      uVar10 = (uint)DAT_1014e4b0 & 0x7c007c00;
      uVar12 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar5 >> 0x20);
      DAT_1014e500 = (float)fVar18;
      DAT_1014e4b0 = (float)fVar18;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar3 >> 0x20),DAT_1014e4b0);
      fVar18 = (float10)_DAT_102bc9d0;
      fVar26 = (float10)_DAT_102bc9d4;
      uVar10 = uVar12 | uVar10 | (uint)((ulonglong)dVar3 & 0xffffffff03e003e0);
      fVar24 = (float10)_DAT_102bc9c8;
      fVar19 = (float10)_DAT_102bc9cc;
      fVar25 = (float10)_DAT_102bc9c0;
      fVar21 = (float10)_DAT_102bc9c4;
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[7] = uVar10 << 0x10 | uVar10 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[0xe] = uVar16;
      puVar6[0xf] = uVar16;
      fVar20 = fVar21 * fVar24;
      fVar21 = fVar21 * fVar25;
      puVar17 = puVar17 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      puVar6 = DAT_10067a04;
      iVar11 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar11;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar7 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar22 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar8 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar21 = fVar19;
      fVar23 = fVar26;
      fVar19 = fVar18;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar24;
        fVar19 = (float10)param_3;
        fVar24 = (float10)param_2;
        fVar25 = (float10)DAT_1014e534 * fVar19 +
                 (float10)DAT_1014e530 * fVar24 + (float10)DAT_1014e584;
        fVar22 = (float10)DAT_1014e598 * fVar24 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar19;
        fVar24 = (float10)DAT_1014e53c * fVar24 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar19;
        fVar19 = ((float10)1 / fVar24) * fVar22;
        fVar23 = ((float10)1 / fVar24) * fVar25;
        _DAT_102bc9b0 =
             (double)((fVar19 - fVar18) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar23 - fVar26) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar20 = fVar22;
        fVar21 = fVar22;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar7 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar7, iVar7 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar8 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar8, iVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar22;
      _DAT_102bc9c0 = (float)fVar20;
      _DAT_102bc9cc = (float)fVar25;
      _DAT_102bc9c8 = (float)fVar21;
      _DAT_102bc9d4 = (float)fVar24;
      _DAT_102bc9d0 = (float)fVar23;
      fVar25 = (float10)_DAT_102bc9b8;
      fVar20 = (float10)_DAT_102bc99c;
      fVar21 = (float10)_DAT_102bc988;
      uVar12 = DAT_10067968 + DAT_1014e4dc;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar9 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        puVar6 = DAT_10067a04;
        uVar13 = uVar12 & _DAT_1014e4e8;
        uVar12 = uVar13 + _DAT_102bc9a8;
        uVar13 = (uint)*(ushort *)(DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar13 >> 0x10) * 2);
        uVar10 = uVar10 + DAT_102bc9b0;
        _DAT_1014e588 = uVar13 & 0x7c007c00;
        _DAT_1014e510 = uVar13 & 0x3e003e0;
        _DAT_1014e548 = uVar13 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar13) & 0xffffffff7c007c00) *
                      fVar25 + (float10)_DAT_1014e5d0);
        dVar1 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar21 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar13) & 0xffffffff03e003e0) *
                      fVar20 + (float10)_DAT_1014e5d0);
        *(ushort *)puVar17 =
             SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar1,0) & 0x7c00 |
             SUB82(_DAT_1014e4b0,0) & 0x3e0;
        *puVar6 = (short)((uint)iVar11 >> 0x10);
        uVar13 = DAT_102bc998;
        iVar11 = iVar11 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar17 = (uint *)((int)puVar17 + 2);
        fVar24 = fVar18;
        fVar26 = fVar18;
      } while (0 < (int)uVar13);
    }
    ffree(fVar21);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar19);
    ffree(fVar24);
    ffree(fVar26);
    ffree(fVar18);
  }
  return;
}



// 0x1000ee00 sub_1000ee00

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_1000ee00(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  ushort uVar1;
  ushort uVar2;
  undefined2 uVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  double dVar7;
  double dVar8;
  short *psVar9;
  short sVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  uint uVar14;
  int iVar15;
  uint uVar16;
  uint uVar17;
  uint uVar18;
  uint uVar19;
  uint *puVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  float10 fVar28;
  float10 fVar29;
  
  _DAT_102bc9b8 = param_4;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  DAT_1014e5d8 = DAT_1014e54c;
  uVar14 = param_2 - param_1;
  if (uVar14 != 0 && param_1 <= param_2) {
    fVar21 = (float10)param_3;
    fVar22 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar14;
    puVar20 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar14 >> 4;
    DAT_102bc998 = uVar14 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar28 = (float10)DAT_1014e534 * fVar21 + (float10)DAT_1014e530 * fVar22 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar27 = (float10)DAT_1014e598 * fVar22 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar21
    ;
    fVar29 = (float10)DAT_1014e53c * fVar22 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar21
    ;
    fVar21 = ((float10)1 / fVar29) * fVar27;
    DAT_102bc9d8 = (int)ROUND(fVar29 * (float10)_DAT_1002e15c);
    fVar22 = fVar29 + (float10)DAT_1014e4a4;
    fVar29 = ((float10)1 / fVar29) * fVar28;
    fVar27 = fVar27 + (float10)DAT_1014e578;
    fVar28 = fVar28 + (float10)_DAT_1014e4cc;
    fVar23 = ((float10)1 / fVar22) * fVar27;
    fVar24 = ((float10)1 / fVar22) * fVar28;
    DAT_1014e4fc = uVar14;
    DAT_102bc968 = DAT_1014e508;
    psVar9 = DAT_10067a04;
    iVar15 = DAT_102bc9d8;
    for (; bVar13 = (byte)DAT_1014e5b4, DAT_10067a04 = psVar9, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar24;
      _DAT_1014e4b0 = (double)(fVar29 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar29 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar11 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar21 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar21 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar12 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar23 - fVar21) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar29) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar11 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar11, iVar11 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar12 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar12, iVar12 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar22 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar28 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar22 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar27 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar23;
      uVar14 = DAT_1006796c + _DAT_1014e550 << (bVar13 & 0x1f);
      iVar11 = DAT_102bc9b0 << (bVar13 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar11);
      uVar1 = *(ushort *)
               (DAT_102bc968 +
               ((uVar14 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >> 0x10) *
               2);
      uVar14 = uVar14 + iVar11;
      uVar17 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + iVar11;
      uVar2 = *(ushort *)(DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar17 >> 0x10) * 2);
      uVar14 = CONCAT22(uVar1,uVar2);
      uVar18 = uVar17 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar5 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar7 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar4 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + iVar11;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      DAT_102bc9d8 = iVar15 + DAT_102bc958;
      if (((uVar2 & uVar1 & 0xfffe) != 0) &&
         (sVar10 = (short)((uint)iVar15 >> 0x10), *psVar9 < sVar10)) {
        *puVar20 = uVar19 << 0x10 | uVar19 >> 0x10;
        *psVar9 = sVar10;
        psVar9[1] = sVar10;
      }
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[2] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[1] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[2] = sVar10;
        psVar9[3] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[4] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[2] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[4] = sVar10;
        psVar9[5] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[6] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[3] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[6] = sVar10;
        psVar9[7] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[8] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[4] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[8] = sVar10;
        psVar9[9] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[10] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[5] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[10] = sVar10;
        psVar9[0xb] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0x7c007c00;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x3e003e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[0xc] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[6] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[0xc] = sVar10;
        psVar9[0xd] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar14 & _DAT_1014e5a8) + (uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar14 & 0x7c007c00;
      _DAT_1014e510 = uVar14 & 0x3e003e0;
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      _DAT_1014e548 = uVar14 & 0x1f001f;
      dVar6 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff03e003e0) * dVar5 +
              _DAT_1014e5d0;
      dVar8 = (double)_DAT_1014e548 * dVar7 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xffffffff7c007c00) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar8,0);
      _DAT_102bc988 = (int)ROUND(dVar7 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar5 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar4 + _DAT_102bc940);
      uVar14 = (uint)DAT_1014e4b0 & 0x7c007c00;
      uVar17 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar8 >> 0x20);
      DAT_1014e500 = (float)fVar21;
      DAT_1014e4b0 = (float)fVar21;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar6 >> 0x20),DAT_1014e4b0);
      fVar21 = (float10)_DAT_102bc9d0;
      fVar29 = (float10)_DAT_102bc9d4;
      uVar14 = uVar17 | uVar14 | (uint)((ulonglong)dVar6 & 0xffffffff03e003e0);
      fVar27 = (float10)_DAT_102bc9c8;
      fVar22 = (float10)_DAT_102bc9cc;
      fVar28 = (float10)_DAT_102bc9c0;
      fVar24 = (float10)_DAT_102bc9c4;
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[0xe] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[7] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar9[0xe] = sVar10;
        psVar9[0xf] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      fVar23 = fVar24 * fVar27;
      fVar24 = fVar24 * fVar28;
      puVar20 = puVar20 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      psVar9 = DAT_10067a04;
      iVar15 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar15;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar24;
      _DAT_1014e4b0 = (double)(fVar29 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar29 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar11 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar21 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar21 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar25 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar12 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar24 = fVar22;
      fVar26 = fVar29;
      fVar22 = fVar21;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar27;
        fVar22 = (float10)param_3;
        fVar27 = (float10)param_2;
        fVar28 = (float10)DAT_1014e534 * fVar22 +
                 (float10)DAT_1014e530 * fVar27 + (float10)DAT_1014e584;
        fVar25 = (float10)DAT_1014e598 * fVar27 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar22;
        fVar27 = (float10)DAT_1014e53c * fVar27 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar22;
        fVar22 = ((float10)1 / fVar27) * fVar25;
        fVar26 = ((float10)1 / fVar27) * fVar28;
        _DAT_102bc9b0 =
             (double)((fVar22 - fVar21) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar26 - fVar29) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar23 = fVar25;
        fVar24 = fVar25;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar11 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar11, iVar11 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar12 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar12, iVar12 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar25;
      _DAT_102bc9c0 = (float)fVar23;
      _DAT_102bc9cc = (float)fVar28;
      _DAT_102bc9c8 = (float)fVar24;
      _DAT_102bc9d4 = (float)fVar27;
      _DAT_102bc9d0 = (float)fVar26;
      fVar28 = (float10)_DAT_102bc9b8;
      fVar23 = (float10)_DAT_102bc99c;
      fVar24 = (float10)_DAT_102bc988;
      uVar17 = DAT_10067968 + DAT_1014e4dc;
      uVar14 = DAT_1006796c + _DAT_1014e550 << (bVar13 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar13 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar9 = DAT_10067a04;
        uVar16 = uVar17 & _DAT_1014e4e8;
        uVar17 = uVar16 + _DAT_102bc9a8;
        uVar1 = *(ushort *)(DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
        uVar16 = (uint)uVar1;
        uVar14 = uVar14 + DAT_102bc9b0;
        _DAT_1014e588 = uVar16 & 0x7c007c00;
        _DAT_1014e510 = uVar16 & 0x3e003e0;
        uVar18 = (uint)(uVar1 >> 1);
        _DAT_1014e548 = uVar16 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar16) & 0xffffffff7c007c00) *
                      fVar28 + (float10)_DAT_1014e5d0);
        dVar4 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar24 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar16) & 0xffffffff03e003e0) *
                      fVar23 + (float10)_DAT_1014e5d0);
        DAT_10067974 = uVar18 - 1;
        if ((uVar18 != 0) && (sVar10 = (short)((uint)iVar15 >> 0x10), *DAT_10067a04 < sVar10)) {
          *(ushort *)puVar20 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar4,0) & 0x7c00 |
               SUB82(_DAT_1014e4b0,0) & 0x3e0;
          *psVar9 = sVar10;
        }
        uVar16 = DAT_102bc998;
        iVar15 = iVar15 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar20 = (uint *)((int)puVar20 + 2);
        fVar27 = fVar21;
        fVar29 = fVar21;
      } while (0 < (int)uVar16);
    }
    ffree(fVar24);
    ffree(fVar23);
    ffree(fVar28);
    ffree(fVar22);
    ffree(fVar27);
    ffree(fVar29);
    ffree(fVar21);
  }
  return;
}



// 0x1000fff0 sub_1000fff0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1000fff0(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088684;
  fVar11 = DAT_10088688;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    if ((uVar12 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e4b0 = (double)((float)param_1[7] * (float)_DAT_1014e588 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)param_1[8] * (float)_DAT_1014e510 + (float)_DAT_1014e5d0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)param_1[9] * (float)_DAT_1014e548 + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      *(ushort *)puVar9 =
           uVar1 & 0xf800 | SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar4 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar5 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar4) * fVar3);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    do {
      puVar9 = DAT_1014e5d8;
      uVar16 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_10088688 + _DAT_10088694;
      uVar14 = (uint)DAT_10088684 >> 0x10;
      uVar12 = (int)DAT_10088684 + _DAT_10088690;
      DAT_10088684 = (float)(uVar12 + _DAT_10088690);
      DAT_10088688 = (float)(uVar15 + _DAT_10088694);
      uVar12 = CONCAT22(*(undefined2 *)
                         (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                          (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar12 & 0xf800f800;
      _DAT_1014e510 = uVar12 & 0x7e007e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      fVar6 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar4;
      fVar10 = fVar10 + fVar5;
      fVar4 = fVar4 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar6 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar3 * fVar8);
      uVar14 = DAT_1014e4b0 & 0x7e007e0;
      uVar12 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar5;
      uVar12 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar11;
  DAT_10088684 = fVar10;
  return;
}



// 0x10010390 sub_10010390

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10010390(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088684;
  fVar11 = DAT_10088688;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    if ((uVar12 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      uVar1 = *(ushort *)
               ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      if (uVar1 != 1) {
        *(ushort *)puVar9 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0xf800 |
             SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar4 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar5 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar4) * fVar3);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    do {
      puVar9 = DAT_1014e5d8;
      uVar16 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_10088688 + _DAT_10088694;
      uVar14 = (uint)DAT_10088684 >> 0x10;
      uVar12 = (int)DAT_10088684 + _DAT_10088690;
      DAT_10088684 = (float)(uVar12 + _DAT_10088690);
      DAT_10088688 = (float)(uVar15 + _DAT_10088694);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                                    (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0xf800f800;
      _DAT_1014e510 = DAT_1014e544 & 0x7e007e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar6 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xfffffffff800f800) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff07e007e0) * fVar4;
      fVar10 = fVar10 + fVar5;
      fVar4 = fVar4 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar6 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar3 * fVar8);
      uVar14 = DAT_1014e4b0 & 0x7e007e0;
      uVar12 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar5;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      if (DAT_1014e544 != 0x10001) {
        *puVar9 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      }
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar11;
  DAT_10088684 = fVar10;
  return;
}



// 0x10010750 sub_10010750

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10010750(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  double dVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  short *psVar11;
  uint *puVar12;
  float fVar13;
  float fVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  short sVar18;
  uint uVar19;
  uint uVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar15 = *param_1;
  iVar16 = *param_2 - uVar15;
  fVar13 = DAT_10088684;
  fVar14 = DAT_10088688;
  if (iVar16 != 0 && (int)uVar15 <= *param_2) {
    uVar17 = iVar16 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar15 * 2);
    puVar12 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar15;
    if ((uVar15 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar3 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar2 = SUB82(_DAT_1014e500,0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      sVar18 = (short)((uint)DAT_1008868c >> 0x10);
      DAT_1014e4fc = uVar17;
      if (*DAT_10067a04 <= sVar18) {
        *DAT_10067a04 = sVar18;
        *(ushort *)puVar12 = SUB82(dVar3,0) & 0xf800 | uVar2 & 0x7e0 | uVar1 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar17 = DAT_1014e4fc - 1;
      if (uVar17 == 0) {
        return;
      }
      uVar17 = uVar17 - (uVar17 & 1);
      if (uVar17 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar17 >> 1;
    fVar13 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar4 = 1.0 / (float)(int)uVar17;
    fVar8 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar4);
    fVar6 = (float)(int)param_1[0x13];
    fVar7 = (float)param_2[0x13] - fVar6;
    fVar5 = fVar4 * _DAT_1002a224;
    fVar9 = ROUND(((float)param_2[0x11] - fVar13) * fVar5);
    fVar14 = ROUND(((float)param_2[0x12] - fVar8) * fVar5);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar4);
    DAT_1008869c = (int)ROUND(fVar5 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar12 = DAT_1014e5d8;
      psVar11 = DAT_10067a04;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      sVar18 = (short)((uint)DAT_1008868c >> 0x10);
      uVar17 = (uint)DAT_10088684 >> 0x10;
      uVar15 = (int)DAT_10088684 + _DAT_10088690;
      uVar20 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar19 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar15 + _DAT_10088690);
      DAT_10088688 = (float)(uVar19 + _DAT_10088694);
      uVar15 = CONCAT22(*(undefined2 *)
                         (((uVar20 & DAT_1014e564) + (uVar17 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar15 >> 0x10 & DAT_1014e5ac) +
                          (uVar19 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar15 & 0xf800f800;
      _DAT_1014e510 = uVar15 & 0x7e007e0;
      _DAT_1014e548 = uVar15 & 0x1f001f;
      fVar10 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xfffffffff800f800) * fVar13;
      fVar4 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff07e007e0) * fVar8;
      fVar13 = fVar13 + fVar9;
      fVar8 = fVar8 + fVar14;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar10 + (float)_DAT_1014e5d0);
      fVar4 = (float)_DAT_1014e548 * fVar6;
      fVar6 = fVar6 + ROUND(fVar7 * fVar5);
      uVar17 = DAT_1014e4b0 & 0x7e007e0;
      uVar15 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar9;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar15 = uVar17 | uVar15 | DAT_1014e4b0 & 0x1f001f;
      DAT_10088698 = sVar18;
      if (*DAT_10067a04 <= sVar18) {
        *DAT_10067a04 = sVar18;
        *puVar12 = uVar15 << 0x10 | uVar15 >> 0x10;
        psVar11[1] = sVar18;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar14;
  DAT_10088684 = fVar13;
  return;
}



// 0x10010b70 sub_10010b70

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10010b70(uint *param_1,int *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  uint *puVar8;
  float fVar9;
  float fVar10;
  uint uVar11;
  int iVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar11 = *param_1;
  iVar12 = *param_2 - uVar11;
  fVar9 = DAT_10088684;
  fVar10 = DAT_10088688;
  if (iVar12 != 0 && (int)uVar11 <= *param_2) {
    uVar13 = iVar12 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar11 * 2);
    puVar8 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar11;
    if ((uVar11 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar13;
      if (*DAT_10067a04 <= (short)((uint)DAT_1008868c >> 0x10)) {
        *(ushort *)puVar8 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0xf800 |
             SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar13 = DAT_1014e4fc - 1;
      if (uVar13 == 0) {
        return;
      }
      uVar13 = uVar13 - (uVar13 & 1);
      if (uVar13 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar13 >> 1;
    fVar9 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar1 = 1.0 / (float)(int)uVar13;
    fVar5 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar1);
    fVar3 = (float)(int)param_1[0x13];
    fVar4 = (float)param_2[0x13] - fVar3;
    fVar2 = fVar1 * _DAT_1002a224;
    fVar6 = ROUND(((float)param_2[0x11] - fVar9) * fVar2);
    fVar10 = ROUND(((float)param_2[0x12] - fVar5) * fVar2);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar1);
    DAT_1008869c = (int)ROUND(fVar2 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar8 = DAT_1014e5d8;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      DAT_10088698 = (short)((uint)DAT_1008868c >> 0x10);
      uVar13 = (uint)DAT_10088684 >> 0x10;
      uVar11 = (int)DAT_10088684 + _DAT_10088690;
      uVar15 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar14 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar11 + _DAT_10088690);
      DAT_10088688 = (float)(uVar14 + _DAT_10088694);
      uVar11 = CONCAT22(*(undefined2 *)
                         (((uVar15 & DAT_1014e564) + (uVar13 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar11 >> 0x10 & DAT_1014e5ac) +
                          (uVar14 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar11 & 0xf800f800;
      _DAT_1014e510 = uVar11 & 0x7e007e0;
      _DAT_1014e548 = uVar11 & 0x1f001f;
      fVar7 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar11) & 0xfffffffff800f800) * fVar9;
      fVar1 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar11) & 0xffffffff07e007e0) * fVar5;
      fVar9 = fVar9 + fVar6;
      fVar5 = fVar5 + fVar10;
      _DAT_1014e4b0 = (double)(fVar1 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar7 + (float)_DAT_1014e5d0);
      fVar1 = (float)_DAT_1014e548 * fVar3;
      fVar3 = fVar3 + ROUND(fVar4 * fVar2);
      uVar13 = DAT_1014e4b0 & 0x7e007e0;
      uVar11 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar1 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar6;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar11 = uVar13 | uVar11 | DAT_1014e4b0 & 0x1f001f;
      if (*DAT_10067a04 <= DAT_10088698) {
        *puVar8 = uVar11 << 0x10 | uVar11 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar10;
  DAT_10088684 = fVar9;
  return;
}



// 0x10010f90 sub_10010f90

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10010f90(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  double dVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined2 *puVar11;
  uint *puVar12;
  float fVar13;
  float fVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  uint uVar18;
  undefined2 uVar19;
  uint uVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar15 = *param_1;
  iVar16 = *param_2 - uVar15;
  fVar13 = DAT_10088684;
  fVar14 = DAT_10088688;
  if (iVar16 != 0 && (int)uVar15 <= *param_2) {
    uVar17 = iVar16 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar15 * 2);
    puVar12 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar15;
    if ((uVar15 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      _DAT_1014e548 =
           (uint)*(ushort *)
                  ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                    ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar3 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar2 = SUB82(_DAT_1014e500,0);
      uVar1 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar17;
      *DAT_10067a04 = (short)((uint)DAT_1008868c >> 0x10);
      *(ushort *)puVar12 = SUB82(dVar3,0) & 0xf800 | uVar2 & 0x7e0 | uVar1 & 0x1f;
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar17 = DAT_1014e4fc - 1;
      if (uVar17 == 0) {
        return;
      }
      uVar17 = uVar17 - (uVar17 & 1);
      if (uVar17 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar17 >> 1;
    fVar13 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar4 = 1.0 / (float)(int)uVar17;
    fVar8 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar4);
    fVar6 = (float)(int)param_1[0x13];
    fVar7 = (float)param_2[0x13] - fVar6;
    fVar5 = fVar4 * _DAT_1002a224;
    fVar9 = ROUND(((float)param_2[0x11] - fVar13) * fVar5);
    fVar14 = ROUND(((float)param_2[0x12] - fVar8) * fVar5);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar4);
    DAT_1008869c = (int)ROUND(fVar5 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar12 = DAT_1014e5d8;
      puVar11 = DAT_10067a04;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      uVar19 = (undefined2)((uint)DAT_1008868c >> 0x10);
      uVar17 = (uint)DAT_10088684 >> 0x10;
      uVar15 = (int)DAT_10088684 + _DAT_10088690;
      uVar20 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar18 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar15 + _DAT_10088690);
      DAT_10088688 = (float)(uVar18 + _DAT_10088694);
      uVar15 = CONCAT22(*(undefined2 *)
                         (((uVar20 & DAT_1014e564) + (uVar17 & DAT_1014e5ac) + DAT_1014e56c) * 2),
                        *(undefined2 *)
                         ((DAT_1014e56c + (uVar15 >> 0x10 & DAT_1014e5ac) +
                          (uVar18 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = uVar15 & 0xf800f800;
      _DAT_1014e510 = uVar15 & 0x7e007e0;
      _DAT_1014e548 = uVar15 & 0x1f001f;
      fVar10 = (float)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xfffffffff800f800) * fVar13;
      fVar4 = (float)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff07e007e0) * fVar8;
      fVar13 = fVar13 + fVar9;
      fVar8 = fVar8 + fVar14;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar10 + (float)_DAT_1014e5d0);
      fVar4 = (float)_DAT_1014e548 * fVar6;
      fVar6 = fVar6 + ROUND(fVar7 * fVar5);
      uVar17 = DAT_1014e4b0 & 0x7e007e0;
      uVar15 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar4 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar9;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar15 = uVar17 | uVar15 | DAT_1014e4b0 & 0x1f001f;
      DAT_10088698 = uVar19;
      *DAT_10067a04 = uVar19;
      *puVar12 = uVar15 << 0x10 | uVar15 >> 0x10;
      puVar11[1] = uVar19;
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar14;
  DAT_10088684 = fVar13;
  return;
}



// 0x100113b0 sub_100113b0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100113b0(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  double dVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  short *psVar12;
  uint *puVar13;
  float fVar14;
  float fVar15;
  uint uVar16;
  int iVar17;
  uint uVar18;
  short sVar19;
  uint uVar20;
  uint uVar21;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar16 = *param_1;
  iVar17 = *param_2 - uVar16;
  fVar14 = DAT_10088684;
  fVar15 = DAT_10088688;
  if (iVar17 != 0 && (int)uVar16 <= *param_2) {
    uVar18 = iVar17 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar16 * 2);
    puVar13 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar16;
    if ((uVar16 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar4 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar3 = SUB82(_DAT_1014e500,0);
      uVar2 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar18;
      if ((uVar1 != 1) && (sVar19 = (short)((uint)DAT_1008868c >> 0x10), *DAT_10067a04 <= sVar19)) {
        *DAT_10067a04 = sVar19;
        *(ushort *)puVar13 = SUB82(dVar4,0) & 0xf800 | uVar3 & 0x7e0 | uVar2 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar18 = DAT_1014e4fc - 1;
      if (uVar18 == 0) {
        return;
      }
      uVar18 = uVar18 - (uVar18 & 1);
      if (uVar18 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar18 >> 1;
    fVar14 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar5 = 1.0 / (float)(int)uVar18;
    fVar9 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar5);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar6 = fVar5 * _DAT_1002a224;
    fVar10 = ROUND(((float)param_2[0x11] - fVar14) * fVar6);
    fVar15 = ROUND(((float)param_2[0x12] - fVar9) * fVar6);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar5);
    DAT_1008869c = (int)ROUND(fVar6 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar13 = DAT_1014e5d8;
      psVar12 = DAT_10067a04;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      sVar19 = (short)((uint)DAT_1008868c >> 0x10);
      uVar18 = (uint)DAT_10088684 >> 0x10;
      uVar16 = (int)DAT_10088684 + _DAT_10088690;
      uVar21 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar20 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar16 + _DAT_10088690);
      DAT_10088688 = (float)(uVar20 + _DAT_10088694);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar21 & DAT_1014e564) + (uVar18 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar16 >> 0x10 & DAT_1014e5ac) +
                                    (uVar20 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0xf800f800;
      _DAT_1014e510 = DAT_1014e544 & 0x7e007e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar11 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xfffffffff800f800) * fVar14
      ;
      fVar5 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff07e007e0) * fVar9;
      fVar14 = fVar14 + fVar10;
      fVar9 = fVar9 + fVar15;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar11 + (float)_DAT_1014e5d0);
      fVar5 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar8 * fVar6);
      uVar18 = DAT_1014e4b0 & 0x7e007e0;
      uVar16 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar10;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar16 = uVar18 | uVar16 | DAT_1014e4b0 & 0x1f001f;
      DAT_10088698 = sVar19;
      if ((DAT_1014e544 != 0x10001) && (*DAT_10067a04 <= sVar19)) {
        *DAT_10067a04 = sVar19;
        *puVar13 = uVar16 << 0x10 | uVar16 >> 0x10;
        psVar12[1] = sVar19;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar15;
  DAT_10088684 = fVar14;
  return;
}



// 0x100117f0 sub_100117f0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100117f0(uint *param_1,int *param_2)

{
  ushort uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint *puVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = *param_1;
  iVar13 = *param_2 - uVar12;
  fVar10 = DAT_10088684;
  fVar11 = DAT_10088688;
  if (iVar13 != 0 && (int)uVar12 <= *param_2) {
    uVar14 = iVar13 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar12 * 2);
    puVar9 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar12;
    if ((uVar12 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar14;
      if ((uVar1 != 1) && (*DAT_10067a04 <= (short)((uint)DAT_1008868c >> 0x10))) {
        *(ushort *)puVar9 =
             SUB82((double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0,0) & 0xf800 |
             SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar14 = DAT_1014e4fc - 1;
      if (uVar14 == 0) {
        return;
      }
      uVar14 = uVar14 - (uVar14 & 1);
      if (uVar14 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar14 >> 1;
    fVar10 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar2 = 1.0 / (float)(int)uVar14;
    fVar6 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar2);
    fVar4 = (float)(int)param_1[0x13];
    fVar5 = (float)param_2[0x13] - fVar4;
    fVar3 = fVar2 * _DAT_1002a224;
    fVar7 = ROUND(((float)param_2[0x11] - fVar10) * fVar3);
    fVar11 = ROUND(((float)param_2[0x12] - fVar6) * fVar3);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar2);
    DAT_1008869c = (int)ROUND(fVar3 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar9 = DAT_1014e5d8;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      DAT_10088698 = (short)((uint)DAT_1008868c >> 0x10);
      uVar14 = (uint)DAT_10088684 >> 0x10;
      uVar12 = (int)DAT_10088684 + _DAT_10088690;
      uVar16 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar15 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar12 + _DAT_10088690);
      DAT_10088688 = (float)(uVar15 + _DAT_10088694);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar16 & DAT_1014e564) + (uVar14 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar12 >> 0x10 & DAT_1014e5ac) +
                                    (uVar15 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0xf800f800;
      _DAT_1014e510 = DAT_1014e544 & 0x7e007e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar8 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xfffffffff800f800) * fVar10;
      fVar2 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff07e007e0) * fVar6;
      fVar10 = fVar10 + fVar7;
      fVar6 = fVar6 + fVar11;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar8 + (float)_DAT_1014e5d0);
      fVar2 = (float)_DAT_1014e548 * fVar4;
      fVar4 = fVar4 + ROUND(fVar5 * fVar3);
      uVar14 = DAT_1014e4b0 & 0x7e007e0;
      uVar12 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar2 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar7;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar12 = uVar14 | uVar12 | DAT_1014e4b0 & 0x1f001f;
      if ((DAT_1014e544 != 0x10001) && (*DAT_10067a04 <= DAT_10088698)) {
        *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar11;
  DAT_10088684 = fVar10;
  return;
}



// 0x10011c30 sub_10011c30

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10011c30(uint *param_1,int *param_2)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  double dVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  undefined2 *puVar12;
  uint *puVar13;
  float fVar14;
  float fVar15;
  uint uVar16;
  int iVar17;
  uint uVar18;
  uint uVar19;
  undefined2 uVar20;
  uint uVar21;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar16 = *param_1;
  iVar17 = *param_2 - uVar16;
  fVar14 = DAT_10088684;
  fVar15 = DAT_10088688;
  if (iVar17 != 0 && (int)uVar16 <= *param_2) {
    uVar18 = iVar17 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar16 * 2);
    puVar13 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar16;
    if ((uVar16 & 1) != 0) {
      DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
      DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      uVar1 = *(ushort *)
               ((((uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564) +
                 ((uint)DAT_10088684 >> 0x10 & DAT_1014e5ac) + DAT_1014e56c) * 2);
      _DAT_1014e548 = (uint)uVar1;
      DAT_1014e544 = CONCAT22(DAT_1014e544._2_2_,uVar1);
      _DAT_1014e588 = _DAT_1014e548 & 0xf800f800;
      _DAT_1014e510 = _DAT_1014e548 & 0x7e007e0;
      _DAT_1014e548 = _DAT_1014e548 & 0x1f001f;
      dVar4 = (double)(int)param_1[0x11] * (double)_DAT_1014e588 + _DAT_1014e5d0;
      _DAT_1014e500 = (double)(int)param_1[0x12] * (double)_DAT_1014e510 + _DAT_1014e5d0;
      _DAT_1014e4b0 = (double)(int)param_1[0x13] * (double)_DAT_1014e548 + _DAT_1014e5d0;
      uVar3 = SUB82(_DAT_1014e500,0);
      uVar2 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      DAT_1014e4fc = uVar18;
      if (uVar1 != 1) {
        *DAT_10067a04 = (short)((uint)DAT_1008868c >> 0x10);
        *(ushort *)puVar13 = SUB82(dVar4,0) & 0xf800 | uVar3 & 0x7e0 | uVar2 & 0x1f;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      uVar18 = DAT_1014e4fc - 1;
      if (uVar18 == 0) {
        return;
      }
      uVar18 = uVar18 - (uVar18 & 1);
      if (uVar18 == 0) {
        return;
      }
    }
    DAT_1014e4fc = uVar18 >> 1;
    fVar14 = (float)(int)param_1[0x11];
    DAT_10088684 = (float)(int)ROUND((float)param_1[4] * _DAT_1002e27c);
    DAT_10088688 = (float)(int)ROUND((float)param_1[5] * _DAT_1002e27c);
    fVar5 = 1.0 / (float)(int)uVar18;
    fVar9 = (float)(int)param_1[0x12];
    _DAT_10088690 = (int)ROUND(((float)param_2[4] - (float)param_1[4]) * _DAT_1002e27c * fVar5);
    fVar7 = (float)(int)param_1[0x13];
    fVar8 = (float)param_2[0x13] - fVar7;
    fVar6 = fVar5 * _DAT_1002a224;
    fVar10 = ROUND(((float)param_2[0x11] - fVar14) * fVar6);
    fVar15 = ROUND(((float)param_2[0x12] - fVar9) * fVar6);
    _DAT_10088694 = (int)ROUND(((float)param_2[5] - (float)param_1[5]) * _DAT_1002e27c * fVar5);
    DAT_1008869c = (int)ROUND(fVar6 * ((float)param_2[6] - (float)param_1[6]));
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    do {
      puVar13 = DAT_1014e5d8;
      puVar12 = DAT_10067a04;
      DAT_1008868c = DAT_1008868c + DAT_1008869c;
      uVar20 = (undefined2)((uint)DAT_1008868c >> 0x10);
      uVar18 = (uint)DAT_10088684 >> 0x10;
      uVar16 = (int)DAT_10088684 + _DAT_10088690;
      uVar21 = (uint)DAT_10088688 >> ((byte)DAT_1014e5b4 & 0x1f);
      uVar19 = (int)DAT_10088688 + _DAT_10088694;
      DAT_10088684 = (float)(uVar16 + _DAT_10088690);
      DAT_10088688 = (float)(uVar19 + _DAT_10088694);
      DAT_1014e544 = CONCAT22(*(undefined2 *)
                               (((uVar21 & DAT_1014e564) + (uVar18 & DAT_1014e5ac) + DAT_1014e56c) *
                               2),*(undefined2 *)
                                   ((DAT_1014e56c + (uVar16 >> 0x10 & DAT_1014e5ac) +
                                    (uVar19 >> ((byte)DAT_1014e5b4 & 0x1f) & DAT_1014e564)) * 2));
      _DAT_1014e588 = DAT_1014e544 & 0xf800f800;
      _DAT_1014e510 = DAT_1014e544 & 0x7e007e0;
      _DAT_1014e548 = DAT_1014e544 & 0x1f001f;
      fVar11 = (float)(longlong)(CONCAT44(_DAT_1014e58c,DAT_1014e544) & 0xfffffffff800f800) * fVar14
      ;
      fVar5 = (float)(longlong)(CONCAT44(_DAT_1014e514,DAT_1014e544) & 0xffffffff07e007e0) * fVar9;
      fVar14 = fVar14 + fVar10;
      fVar9 = fVar9 + fVar15;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar11 + (float)_DAT_1014e5d0);
      fVar5 = (float)_DAT_1014e548 * fVar7;
      fVar7 = fVar7 + ROUND(fVar8 * fVar6);
      uVar18 = DAT_1014e4b0 & 0x7e007e0;
      uVar16 = DAT_1014e500 & 0xf800f800;
      _DAT_1014e4b0 = (double)(fVar5 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)fVar10;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      uVar16 = uVar18 | uVar16 | DAT_1014e4b0 & 0x1f001f;
      DAT_10088698 = uVar20;
      if (DAT_1014e544 != 0x10001) {
        *DAT_10067a04 = uVar20;
        *puVar13 = uVar16 << 0x10 | uVar16 >> 0x10;
        puVar12[1] = uVar20;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      DAT_1014e4fc = DAT_1014e4fc - 1;
    } while (DAT_1014e4fc != 0);
  }
  DAT_10088688 = fVar15;
  DAT_10088684 = fVar14;
  return;
}



// 0x10012070 sub_10012070

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10012070(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  uint uVar4;
  uint *puVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  float10 fVar9;
  float10 fVar10;
  float10 fVar11;
  float10 fVar12;
  float10 fVar13;
  float10 fVar14;
  float10 fVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar7 = *param_2 - uVar2;
  if (uVar7 != 0 && (int)uVar2 <= *param_2) {
    uVar8 = uVar7 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar5 = DAT_1014e5d8;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e254 + (float)_DAT_1014e5d0);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e258 + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      *(ushort *)puVar5 =
           uVar3 & 0x1f | SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0xf800;
      if (uVar7 == 0) {
        return;
      }
      uVar8 = uVar7 - (uVar7 & 1);
      if (uVar8 == 0) {
        return;
      }
    }
    uVar8 = uVar8 >> 1;
    fVar9 = (float10)1 / (float10)uVar8;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar10 = (float10)_DAT_1002e260;
    fVar13 = fVar10 * (float10)(int)uVar2;
    fVar12 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e254;
    fVar15 = (float10)_DAT_1002e254 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar9);
    fVar11 = ROUND(fVar9 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar14 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_1014e4fc = uVar8;
    do {
      puVar5 = DAT_1014e5d8;
      _DAT_1014e4b0 = (double)(fVar13 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar12 + (float10)_DAT_1014e5d0);
      uVar7 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar14 + (float10)_DAT_1014e5d0);
      fVar14 = fVar14 + fVar11;
      uVar6 = DAT_1014e500 & 0x7e007e0;
      uVar4 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar11;
      _DAT_1014e500 = (double)(fVar12 + fVar15);
      fVar13 = fVar13 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar9) * fVar10;
      fVar12 = (float10)_DAT_1014e500;
      fVar11 = (float10)_DAT_1014e4b0;
      uVar7 = uVar7 & 0xf800f800 | uVar6 | uVar4 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      *puVar5 = uVar7 << 0x10 | uVar7 >> 0x10;
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    DAT_10088684 = (float)fVar14;
    DAT_10088688 = (float)fVar15;
  }
  return;
}



// 0x10012270 sub_10012270

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10012270(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  float10 fVar3;
  ushort uVar4;
  ushort uVar5;
  ushort uVar6;
  undefined2 *puVar7;
  int iVar8;
  uint uVar9;
  uint *puVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  undefined2 uVar14;
  float10 fVar15;
  float10 fVar16;
  float10 fVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar12 = *param_2 - uVar2;
  if (uVar12 == 0 || *param_2 < (int)uVar2) {
    _DAT_1014e510 = 0;
    _DAT_1014e514 = 0;
    _DAT_1014e588 = 0;
    _DAT_1014e58c = 0;
    DAT_1014e5d8 = (uint *)DAT_1014e54c;
    return;
  }
  uVar13 = uVar12 + 1;
  DAT_1014e5d8 = (uint *)(DAT_1014e54c + uVar2 * 2);
  puVar10 = DAT_1014e5d8;
  DAT_10067a04 = (undefined2 *)((int)DAT_10067a04 + uVar2 * 2);
  if ((uVar2 & 1) != 0) {
    _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
    _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e254 + (float)_DAT_1014e5d0);
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    uVar5 = SUB82(_DAT_1014e4b0,0);
    uVar6 = SUB82(_DAT_1014e500,0);
    _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e258 + (float)_DAT_1014e5d0);
    uVar4 = SUB82(_DAT_1014e4b0,0);
    DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
    *DAT_10067a04 = (short)((uint)DAT_1008868c >> 0x10);
    *(ushort *)puVar10 = uVar5 & 0x1f | uVar6 & 0x7e0 | uVar4 & 0xf800;
    if (uVar12 == 0) {
      return;
    }
    DAT_10067a04 = DAT_10067a04 + 1;
    uVar13 = uVar12 - (uVar12 & 1);
    if (uVar13 == 0) {
      return;
    }
  }
  uVar13 = uVar13 >> 1;
  fVar15 = (float10)1 / (float10)uVar13;
  iVar1 = param_2[0x11];
  uVar2 = param_1[0x11];
  fVar16 = (float10)_DAT_1002e260;
  fVar19 = fVar16 * (float10)(int)uVar2;
  fVar18 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e254;
  fVar21 = (float10)_DAT_1002e254 *
           ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar15);
  fVar17 = ROUND(fVar15 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
           (float10)_DAT_1002e250;
  fVar20 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
  DAT_1008868c = (int)ROUND((float)param_1[6]);
  DAT_1008869c = (int)ROUND((float)param_2[6] - (float)param_1[6]);
  DAT_1014e4fc = uVar13;
  do {
    iVar8 = DAT_1008869c;
    puVar7 = DAT_10067a04;
    fVar3 = (float10)_DAT_1014e5d0;
    _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_1014e5d0);
    uVar14 = (undefined2)((uint)DAT_1008868c >> 0x10);
    *DAT_10067a04 = uVar14;
    DAT_1008868c = DAT_1008868c + iVar8;
    _DAT_1014e500 = (double)(fVar18 + fVar3);
    fVar3 = (float10)_DAT_1014e5d0;
    puVar7[1] = uVar14;
    puVar10 = DAT_1014e5d8;
    uVar12 = DAT_1014e4b0;
    _DAT_1014e4b0 = (double)(fVar20 + fVar3);
    fVar20 = fVar20 + fVar17;
    uVar11 = DAT_1014e500 & 0x7e007e0;
    uVar9 = DAT_1014e4b0;
    _DAT_1014e4b0 = (double)fVar17;
    _DAT_1014e500 = (double)(fVar18 + fVar21);
    fVar19 = fVar19 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar15) * fVar16;
    fVar18 = (float10)_DAT_1014e500;
    fVar17 = (float10)_DAT_1014e4b0;
    uVar12 = uVar12 & 0xf800f800 | uVar11 | uVar9 & 0x1f001f;
    DAT_1014e5d8 = DAT_1014e5d8 + 1;
    *puVar10 = uVar12 << 0x10 | uVar12 >> 0x10;
    DAT_10067a04 = DAT_10067a04 + 2;
    uVar13 = uVar13 - 1;
  } while (uVar13 != 0);
  DAT_10088684 = (float)fVar20;
  DAT_10088688 = (float)fVar21;
  return;
}



// 0x100124d0 sub_100124d0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_100124d0(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  ushort uVar4;
  ushort uVar5;
  short *psVar6;
  int iVar7;
  uint uVar8;
  uint *puVar9;
  short sVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  float10 fVar14;
  float10 fVar15;
  float10 fVar16;
  float10 fVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar12 = *param_2 - uVar2;
  if (uVar12 != 0 && (int)uVar2 <= *param_2) {
    uVar13 = uVar12 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar9 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar2;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e254 + (float)_DAT_1014e5d0);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      uVar4 = SUB82(_DAT_1014e4b0,0);
      uVar5 = SUB82(_DAT_1014e500,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e258 + (float)_DAT_1014e5d0);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      sVar10 = (short)((uint)DAT_1008868c >> 0x10);
      if (*DAT_10067a04 <= sVar10) {
        *DAT_10067a04 = sVar10;
        *(ushort *)puVar9 = uVar4 & 0x1f | uVar5 & 0x7e0 | uVar3 & 0xf800;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      if (uVar12 == 0) {
        return;
      }
      uVar13 = uVar12 - (uVar12 & 1);
      if (uVar13 == 0) {
        return;
      }
    }
    uVar13 = uVar13 >> 1;
    fVar14 = (float10)1 / (float10)uVar13;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar15 = (float10)_DAT_1002e260;
    fVar18 = fVar15 * (float10)(int)uVar2;
    fVar17 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e254;
    fVar20 = (float10)_DAT_1002e254 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar14);
    fVar16 = ROUND(fVar14 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar19 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    DAT_1008869c = (int)ROUND((float)param_2[6] - (float)param_1[6]);
    DAT_1014e4fc = uVar13;
    do {
      puVar9 = DAT_1014e5d8;
      iVar7 = DAT_1008869c;
      psVar6 = DAT_10067a04;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar17 + (float10)_DAT_1014e5d0);
      uVar12 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_1014e5d0);
      fVar19 = fVar19 + fVar16;
      uVar11 = DAT_1014e500 & 0x7e007e0;
      uVar8 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar16;
      _DAT_1014e500 = (double)(fVar17 + fVar20);
      fVar18 = fVar18 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar14) * fVar15;
      fVar17 = (float10)_DAT_1014e500;
      fVar16 = (float10)_DAT_1014e4b0;
      uVar12 = uVar12 & 0xf800f800 | uVar11 | uVar8 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      sVar10 = (short)((uint)DAT_1008868c >> 0x10);
      if (*DAT_10067a04 <= sVar10) {
        *DAT_10067a04 = sVar10;
        DAT_1008868c = DAT_1008868c + iVar7;
        psVar6[1] = sVar10;
        *puVar9 = uVar12 << 0x10 | uVar12 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      uVar13 = uVar13 - 1;
    } while (uVar13 != 0);
    DAT_10088684 = (float)fVar19;
    DAT_10088688 = (float)fVar20;
  }
  return;
}



// 0x10012730 sub_10012730

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_10012730(uint *param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  ushort uVar3;
  uint uVar4;
  uint *puVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  float10 fVar9;
  float10 fVar10;
  float10 fVar11;
  float10 fVar12;
  float10 fVar13;
  float10 fVar14;
  float10 fVar15;
  
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar2 = *param_1;
  uVar7 = *param_2 - uVar2;
  if (uVar7 != 0 && (int)uVar2 <= *param_2) {
    uVar8 = uVar7 + 1;
    DAT_1014e5d8 = (uint *)((int)DAT_1014e54c + uVar2 * 2);
    puVar5 = DAT_1014e5d8;
    DAT_10067a04 = DAT_10067a04 + uVar2;
    if ((uVar2 & 1) != 0) {
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x13] * _DAT_1002e250 + (float)_DAT_1014e5d0);
      _DAT_1014e500 = (double)((float)(int)param_1[0x12] * _DAT_1002e254 + (float)_DAT_1014e5d0);
      DAT_1008868c = (int)ROUND((float)param_1[6]);
      uVar3 = SUB82(_DAT_1014e4b0,0);
      _DAT_1014e4b0 = (double)((float)(int)param_1[0x11] * _DAT_1002e258 + (float)_DAT_1014e5d0);
      DAT_1014e5d8 = (uint *)((int)DAT_1014e5d8 + 2);
      if (*DAT_10067a04 <= (short)((uint)DAT_1008868c >> 0x10)) {
        *(ushort *)puVar5 =
             uVar3 & 0x1f | SUB82(_DAT_1014e500,0) & 0x7e0 | SUB82(_DAT_1014e4b0,0) & 0xf800;
      }
      DAT_10067a04 = DAT_10067a04 + 1;
      if (uVar7 == 0) {
        return;
      }
      uVar8 = uVar7 - (uVar7 & 1);
      if (uVar8 == 0) {
        return;
      }
    }
    uVar8 = uVar8 >> 1;
    fVar9 = (float10)1 / (float10)uVar8;
    iVar1 = param_2[0x11];
    uVar2 = param_1[0x11];
    fVar10 = (float10)_DAT_1002e260;
    fVar13 = fVar10 * (float10)(int)uVar2;
    fVar12 = (float10)(int)param_1[0x12] * (float10)_DAT_1002e254;
    fVar15 = (float10)_DAT_1002e254 *
             ROUND(((float10)param_2[0x12] - (float10)(int)param_1[0x12]) * fVar9);
    fVar11 = ROUND(fVar9 * ((float10)param_2[0x13] - (float10)(int)param_1[0x13])) *
             (float10)_DAT_1002e250;
    fVar14 = (float10)_DAT_1002e250 * (float10)(int)param_1[0x13];
    DAT_1008868c = (int)ROUND((float)param_1[6]);
    DAT_1008869c = (int)ROUND((float)param_2[6] - (float)param_1[6]);
    DAT_1014e4fc = uVar8;
    do {
      puVar5 = DAT_1014e5d8;
      _DAT_1014e4b0 = (double)(fVar13 + (float10)_DAT_1014e5d0);
      _DAT_1014e500 = (double)(fVar12 + (float10)_DAT_1014e5d0);
      uVar7 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)(fVar14 + (float10)_DAT_1014e5d0);
      fVar14 = fVar14 + fVar11;
      uVar6 = DAT_1014e500 & 0x7e007e0;
      uVar4 = DAT_1014e4b0;
      _DAT_1014e4b0 = (double)fVar11;
      _DAT_1014e500 = (double)(fVar12 + fVar15);
      fVar13 = fVar13 + ROUND(((float10)iVar1 - (float10)(int)uVar2) * fVar9) * fVar10;
      fVar12 = (float10)_DAT_1014e500;
      fVar11 = (float10)_DAT_1014e4b0;
      uVar7 = uVar7 & 0xf800f800 | uVar6 | uVar4 & 0x1f001f;
      DAT_1014e5d8 = DAT_1014e5d8 + 1;
      if (*DAT_10067a04 <= (short)((uint)DAT_1008868c >> 0x10)) {
        DAT_1008868c = DAT_1008868c + DAT_1008869c;
        *puVar5 = uVar7 << 0x10 | uVar7 >> 0x10;
      }
      DAT_10067a04 = DAT_10067a04 + 2;
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    DAT_10088684 = (float)fVar14;
    DAT_10088688 = (float)fVar15;
  }
  return;
}



// 0x10012990 sub_10012990

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_10012990(int param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  double dVar2;
  float fVar3;
  float fVar4;
  ulonglong uVar5;
  short *psVar6;
  short sVar7;
  uint uVar8;
  byte bVar9;
  uint uVar12;
  int iVar13;
  byte *pbVar14;
  uint uVar15;
  uint uVar16;
  int iVar17;
  uint *puVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  byte bVar10;
  byte bVar11;
  
  DAT_1014e5d8 = DAT_1014e54c;
  uVar12 = param_2 - param_1;
  if (uVar12 != 0 && param_1 <= param_2) {
    fVar19 = (float10)param_3;
    puVar18 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar12 >> 4;
    DAT_102bc998 = uVar12 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    fVar20 = (float10)param_1;
    fVar26 = (float10)DAT_1014e534 * fVar19 + (float10)DAT_1014e530 * fVar20 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar25 = (float10)DAT_1014e598 * fVar20 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar19
    ;
    fVar27 = (float10)DAT_1014e53c * fVar20 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar19
    ;
    fVar19 = ((float10)1 / fVar27) * fVar25;
    DAT_102bc9d8 = (int)ROUND(fVar27 * (float10)_DAT_1002e15c);
    fVar20 = fVar27 + (float10)DAT_1014e4a4;
    fVar27 = ((float10)1 / fVar27) * fVar26;
    fVar25 = fVar25 + (float10)DAT_1014e578;
    fVar26 = fVar26 + (float10)_DAT_1014e4cc;
    fVar21 = ((float10)1 / fVar20) * fVar25;
    fVar22 = ((float10)1 / fVar20) * fVar26;
    DAT_102bc968 = DAT_1014e508;
    psVar6 = DAT_10067a04;
    iVar13 = DAT_102bc9d8;
    while( true ) {
      bVar9 = (byte)DAT_1014e4b8;
      bVar10 = (byte)DAT_1014e4ac;
      bVar11 = (byte)DAT_1014e5b4;
      DAT_10067a04 = psVar6;
      if (_DAT_102bc994 == 0) break;
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar12 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar8 = DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar21 - fVar19) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar27) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar12 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar12, (int)uVar12 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar8 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar8, (int)uVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar9 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar9 & 0x1f) & 0xff;
      pbVar14 = (byte *)(((DAT_102bc9a4 >> (bVar10 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar10 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100;
      pbVar14 = pbVar14 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      DAT_102bc97c = ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)((float10)1 / (fVar20 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar26 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar20 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar25 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar21;
      fVar4 = (float)_DAT_102bc9b8;
      fVar3 = (float)_DAT_102bc99c;
      dVar2 = (double)_DAT_102bc988;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      iVar17 = DAT_102bc9b0 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar17);
      uVar8 = uVar12 + iVar17;
      uVar16 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar8 + iVar17;
      uVar8 = CONCAT22(*(undefined2 *)
                        (DAT_102bc968 +
                        ((uVar12 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >>
                        0x10) * 2),
                       *(undefined2 *)
                        (DAT_102bc968 + ((uVar8 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2));
      uVar16 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar8) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar12 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar8 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar8) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar12 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + iVar17;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      DAT_102bc9d8 = iVar13 + DAT_102bc958;
      sVar7 = (short)((uint)iVar13 >> 0x10);
      if (*psVar6 < sVar7) {
        *puVar18 = uVar8 << 0x10 | uVar8 >> 0x10;
        *psVar6 = sVar7;
        psVar6[1] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[2] < sVar7) {
        puVar18[1] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[2] = sVar7;
        psVar6[3] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[4] < sVar7) {
        puVar18[2] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[4] = sVar7;
        psVar6[5] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[6] < sVar7) {
        puVar18[3] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[6] = sVar7;
        psVar6[7] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[8] < sVar7) {
        puVar18[4] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[8] = sVar7;
        psVar6[9] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[10] < sVar7) {
        puVar18[5] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[10] = sVar7;
        psVar6[0xb] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar8 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar8 >> 0x10) * 2));
      uVar16 = uVar8 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar2 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e500 & 0x1f001f | uVar8 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xc] < sVar7) {
        puVar18[6] = uVar8 << 0x10 | uVar8 >> 0x10;
        psVar6[0xc] = sVar7;
        psVar6[0xd] = sVar7;
      }
      psVar6 = DAT_10067a04;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar12 & _DAT_1014e5a8) + (uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar12 & 0xf800f800;
      _DAT_1014e510 = uVar12 & 0x7e007e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      dVar2 = (double)_DAT_1014e548 * dVar2 + _DAT_1014e5d0;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) * fVar4 +
                   (float)_DAT_1014e5d0);
      uVar8 = DAT_1014e4b0;
      DAT_1014e500 = SUB84(dVar2,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar12 = DAT_1014e500 & 0x1f001f;
      uVar5 = (ulonglong)_DAT_1014e4b0 & 0xffffffff07e007e0;
      _DAT_1014e500 = (double)CONCAT44((int)((ulonglong)dVar2 >> 0x20),fVar3);
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)_DAT_1014e4b0 >> 0x20),fVar4);
      fVar19 = (float10)_DAT_102bc9d0;
      fVar27 = (float10)_DAT_102bc9d4;
      uVar12 = uVar12 | uVar8 & 0xf800f800 | (uint)uVar5;
      fVar25 = (float10)_DAT_102bc9c8;
      fVar20 = (float10)_DAT_102bc9cc;
      fVar26 = (float10)_DAT_102bc9c0;
      fVar22 = (float10)_DAT_102bc9c4;
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar7 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xe] < sVar7) {
        puVar18[7] = uVar12 << 0x10 | uVar12 >> 0x10;
        psVar6[0xe] = sVar7;
        psVar6[0xf] = sVar7;
      }
      fVar21 = fVar22 * fVar25;
      fVar22 = fVar22 * fVar26;
      puVar18 = puVar18 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      _DAT_102bc994 = _DAT_102bc994 - 1;
      psVar6 = DAT_10067a04;
      iVar13 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar13;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar12 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar23 = (float10)_DAT_102bc9dc;
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar8 = DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar22 = fVar20;
      fVar24 = fVar27;
      fVar20 = fVar19;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar25;
        fVar20 = (float10)param_3;
        fVar25 = (float10)param_2;
        fVar26 = (float10)DAT_1014e534 * fVar20 +
                 (float10)DAT_1014e530 * fVar25 + (float10)DAT_1014e584;
        fVar23 = (float10)DAT_1014e598 * fVar25 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar20;
        fVar25 = (float10)DAT_1014e53c * fVar25 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar20;
        fVar20 = ((float10)1 / fVar25) * fVar23;
        fVar24 = ((float10)1 / fVar25) * fVar26;
        _DAT_102bc9b0 =
             (double)((fVar20 - fVar19) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar24 - fVar27) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar21 = fVar23;
        fVar22 = fVar23;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar12 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar12, (int)uVar12 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar8 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar8, (int)uVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar9 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar9 & 0x1f) & 0xff;
      pbVar14 = (byte *)(((DAT_102bc9a4 >> (bVar10 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar10 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100;
      pbVar14 = pbVar14 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar14[3] - (uint)*pbVar14) * DAT_102bc96c + (uint)*pbVar14 * 0x100;
      DAT_102bc97c = ((uint)pbVar14[4] - (uint)pbVar14[1]) * DAT_102bc96c + (uint)pbVar14[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar14[5] - (uint)pbVar14[2]) * DAT_102bc96c + (uint)pbVar14[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)fVar23;
      _DAT_102bc9c0 = (float)fVar21;
      _DAT_102bc9cc = (float)fVar26;
      _DAT_102bc9c8 = (float)fVar22;
      _DAT_102bc9d4 = (float)fVar25;
      _DAT_102bc9d0 = (float)fVar24;
      fVar26 = (float10)_DAT_102bc9b8;
      fVar21 = (float10)_DAT_102bc99c;
      fVar22 = (float10)_DAT_102bc988;
      uVar8 = DAT_10067968 + DAT_1014e4dc;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar11 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar6 = DAT_10067a04;
        uVar15 = uVar8 & _DAT_1014e4e8;
        uVar8 = uVar15 + _DAT_102bc9a8;
        uVar15 = (uint)*(ushort *)(DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar15 >> 0x10) * 2);
        uVar12 = uVar12 + DAT_102bc9b0;
        _DAT_1014e588 = uVar15 & 0xf800f800;
        _DAT_1014e510 = uVar15 & 0x7e007e0;
        _DAT_1014e548 = uVar15 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xfffffffff800f800) *
                      fVar26 + (float10)_DAT_1014e5d0);
        dVar2 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar22 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff07e007e0) *
                      fVar21 + (float10)_DAT_1014e5d0);
        sVar7 = (short)((uint)iVar13 >> 0x10);
        if (*DAT_10067a04 < sVar7) {
          *(ushort *)puVar18 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar2,0) & 0xf800 |
               SUB82(_DAT_1014e4b0,0) & 0x7e0;
          *psVar6 = sVar7;
        }
        uVar15 = DAT_102bc998;
        iVar13 = iVar13 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar18 = (uint *)((int)puVar18 + 2);
        fVar25 = fVar19;
        fVar27 = fVar19;
      } while (0 < (int)uVar15);
    }
    ffree(fVar22);
    ffree(fVar21);
    ffree(fVar26);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar27);
    ffree(fVar19);
  }
  return;
}



// 0x10013c50 sub_10013c50

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_10013c50(int param_1,int param_2,int param_3)

{
  double dVar1;
  float fVar2;
  float fVar3;
  ulonglong uVar4;
  undefined2 *puVar5;
  uint uVar6;
  byte bVar7;
  uint uVar10;
  int iVar11;
  byte *pbVar12;
  uint uVar13;
  uint uVar14;
  int iVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  uint *puVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  byte bVar8;
  byte bVar9;
  
  DAT_1014e5d8 = DAT_1014e54c;
  uVar10 = param_2 - param_1;
  if (uVar10 != 0 && param_1 <= param_2) {
    fVar19 = (float10)param_3;
    puVar18 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar10 >> 4;
    DAT_102bc998 = uVar10 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    fVar20 = (float10)param_1;
    fVar26 = (float10)DAT_1014e534 * fVar19 + (float10)DAT_1014e530 * fVar20 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar25 = (float10)DAT_1014e598 * fVar20 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar19
    ;
    fVar27 = (float10)DAT_1014e53c * fVar20 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar19
    ;
    fVar19 = ((float10)1 / fVar27) * fVar25;
    DAT_102bc9d8 = (int)ROUND(fVar27 * (float10)_DAT_1002e15c);
    fVar20 = fVar27 + (float10)DAT_1014e4a4;
    fVar27 = ((float10)1 / fVar27) * fVar26;
    fVar25 = fVar25 + (float10)DAT_1014e578;
    fVar26 = fVar26 + (float10)_DAT_1014e4cc;
    fVar21 = ((float10)1 / fVar20) * fVar25;
    fVar22 = ((float10)1 / fVar20) * fVar26;
    DAT_102bc968 = DAT_1014e508;
    puVar5 = DAT_10067a04;
    iVar11 = DAT_102bc9d8;
    while( true ) {
      bVar7 = (byte)DAT_1014e4b8;
      bVar8 = (byte)DAT_1014e4ac;
      bVar9 = (byte)DAT_1014e5b4;
      DAT_10067a04 = puVar5;
      if (_DAT_102bc994 == 0) break;
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar10 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar6 = DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar21 - fVar19) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar27) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar10 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar10, (int)uVar10 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar6 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar6, (int)uVar6 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar7 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar7 & 0x1f) & 0xff;
      pbVar12 = (byte *)(((DAT_102bc9a4 >> (bVar8 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar8 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100;
      pbVar12 = pbVar12 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      DAT_102bc97c = ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)((float10)1 / (fVar20 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar26 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar20 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar25 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar21;
      fVar3 = (float)_DAT_102bc9b8;
      fVar2 = (float)_DAT_102bc99c;
      dVar1 = (double)_DAT_102bc988;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      iVar15 = DAT_102bc9b0 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar15);
      uVar6 = uVar10 + iVar15;
      uVar14 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar6 + iVar15;
      uVar6 = CONCAT22(*(undefined2 *)
                        (DAT_102bc968 +
                        ((uVar10 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >>
                        0x10) * 2),
                       *(undefined2 *)
                        (DAT_102bc968 + ((uVar6 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar14 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar6) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar10 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar6 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar6) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar10 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + iVar15;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = iVar11 + DAT_102bc958;
      *puVar18 = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      *puVar5 = uVar16;
      puVar5[1] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[1] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[2] = uVar16;
      puVar5[3] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[2] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[4] = uVar16;
      puVar5[5] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[3] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[6] = uVar16;
      puVar5[7] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[4] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[8] = uVar16;
      puVar5[9] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[5] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[10] = uVar16;
      puVar5[0xb] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar6 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar6 >> 0x10) * 2));
      uVar14 = uVar6 + _DAT_102bc9a8 & _DAT_1014e4e8;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar1 + _DAT_1014e5d0,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e500 & 0x1f001f | uVar6 & 0xf800f800 | DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar17 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[6] = uVar6 << 0x10 | uVar6 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[0xc] = uVar16;
      puVar5[0xd] = uVar16;
      iVar11 = DAT_102bc9d8;
      puVar5 = DAT_10067a04;
      uVar10 = CONCAT22(uVar17,*(undefined2 *)
                                (DAT_102bc968 +
                                ((uVar10 & _DAT_1014e5a8) + (uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8)
                                >> 0x10) * 2));
      _DAT_1014e588 = uVar10 & 0xf800f800;
      _DAT_1014e510 = uVar10 & 0x7e007e0;
      _DAT_1014e548 = uVar10 & 0x1f001f;
      dVar1 = (double)_DAT_1014e548 * dVar1 + _DAT_1014e5d0;
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) * fVar3 +
                   (float)_DAT_1014e5d0);
      uVar6 = DAT_1014e4b0;
      DAT_1014e500 = SUB84(dVar1,0);
      _DAT_1014e4b0 =
           (double)((float)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * fVar2 +
                   (float)_DAT_1014e5d0);
      uVar10 = DAT_1014e500 & 0x1f001f;
      uVar4 = (ulonglong)_DAT_1014e4b0 & 0xffffffff07e007e0;
      _DAT_1014e500 = (double)CONCAT44((int)((ulonglong)dVar1 >> 0x20),fVar2);
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)_DAT_1014e4b0 >> 0x20),fVar3);
      fVar19 = (float10)_DAT_102bc9d0;
      fVar27 = (float10)_DAT_102bc9d4;
      uVar10 = uVar10 | uVar6 & 0xf800f800 | (uint)uVar4;
      fVar25 = (float10)_DAT_102bc9c8;
      fVar20 = (float10)_DAT_102bc9cc;
      fVar26 = (float10)_DAT_102bc9c0;
      fVar22 = (float10)_DAT_102bc9c4;
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar18[7] = uVar10 << 0x10 | uVar10 >> 0x10;
      uVar17 = (undefined2)((uint)iVar11 >> 0x10);
      puVar5[0xe] = uVar17;
      puVar5[0xf] = uVar17;
      fVar21 = fVar22 * fVar25;
      fVar22 = fVar22 * fVar26;
      puVar18 = puVar18 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      _DAT_102bc994 = _DAT_102bc994 - 1;
      puVar5 = DAT_10067a04;
      iVar11 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar11;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar22;
      _DAT_1014e4b0 = (double)(fVar27 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar27 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = DAT_1014e4b0 + _DAT_1014e59c;
      uVar10 = DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar19 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar19 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar23 = (float10)_DAT_102bc9dc;
      DAT_1006796c = DAT_1014e4b0 + _DAT_1014e4a8;
      uVar6 = DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar22 = fVar20;
      fVar24 = fVar27;
      fVar20 = fVar19;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar25;
        fVar20 = (float10)param_3;
        fVar25 = (float10)param_2;
        fVar26 = (float10)DAT_1014e534 * fVar20 +
                 (float10)DAT_1014e530 * fVar25 + (float10)DAT_1014e584;
        fVar23 = (float10)DAT_1014e598 * fVar25 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar20;
        fVar25 = (float10)DAT_1014e53c * fVar25 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar20;
        fVar20 = ((float10)1 / fVar25) * fVar23;
        fVar24 = ((float10)1 / fVar25) * fVar26;
        _DAT_102bc9b0 =
             (double)((fVar20 - fVar19) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar24 - fVar27) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar21 = fVar23;
        fVar22 = fVar23;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if (((int)uVar10 <= (int)DAT_1014e4bc) && (DAT_102bc9a4 = uVar10, (int)uVar10 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if (((int)uVar6 <= (int)DAT_1014e4c0) && (DAT_102bc9bc = uVar6, (int)uVar6 < 0)) {
        DAT_102bc9bc = 0;
      }
      DAT_102bc96c = (int)DAT_102bc9a4 >> (bVar7 & 0x1f) & 0xff;
      DAT_102bc9a0 = (int)DAT_102bc9bc >> (bVar7 & 0x1f) & 0xff;
      pbVar12 = (byte *)(((DAT_102bc9a4 >> (bVar8 & 0x1f)) +
                         (DAT_102bc9bc >> (bVar8 & 0x1f)) * DAT_1014e5bc) * 3 + _DAT_1014e52c);
      _DAT_102bc98c = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      _DAT_102bc978 =
           ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100;
      _DAT_102bc970 =
           ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100;
      pbVar12 = pbVar12 + DAT_1014e5bc * 3;
      DAT_102bc990 = ((uint)pbVar12[3] - (uint)*pbVar12) * DAT_102bc96c + (uint)*pbVar12 * 0x100;
      DAT_102bc97c = ((uint)pbVar12[4] - (uint)pbVar12[1]) * DAT_102bc96c + (uint)pbVar12[1] * 0x100
      ;
      DAT_102bc974 = ((uint)pbVar12[5] - (uint)pbVar12[2]) * DAT_102bc96c + (uint)pbVar12[2] * 0x100
      ;
      _DAT_102bc9b8 =
           (uint)(((int)((DAT_102bc990 - _DAT_102bc98c) * DAT_102bc9a0) >> 8) + _DAT_102bc98c) >> 8
           & 0xfe;
      _DAT_102bc99c =
           (uint)(((int)((DAT_102bc97c - _DAT_102bc978) * DAT_102bc9a0) >> 8) + _DAT_102bc978) >> 8
           & 0xfe;
      _DAT_102bc988 =
           (uint)(((int)((DAT_102bc974 - _DAT_102bc970) * DAT_102bc9a0) >> 8) + _DAT_102bc970) >> 8
           & 0xfe;
      _DAT_102bc9c4 = (float)fVar23;
      _DAT_102bc9c0 = (float)fVar21;
      _DAT_102bc9cc = (float)fVar26;
      _DAT_102bc9c8 = (float)fVar22;
      _DAT_102bc9d4 = (float)fVar25;
      _DAT_102bc9d0 = (float)fVar24;
      fVar26 = (float10)_DAT_102bc9b8;
      fVar21 = (float10)_DAT_102bc99c;
      fVar22 = (float10)_DAT_102bc988;
      uVar6 = DAT_10067968 + DAT_1014e4dc;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar9 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        puVar5 = DAT_10067a04;
        uVar13 = uVar6 & _DAT_1014e4e8;
        uVar6 = uVar13 + _DAT_102bc9a8;
        uVar13 = (uint)*(ushort *)(DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar13 >> 0x10) * 2);
        uVar10 = uVar10 + DAT_102bc9b0;
        _DAT_1014e588 = uVar13 & 0xf800f800;
        _DAT_1014e510 = uVar13 & 0x7e007e0;
        _DAT_1014e548 = uVar13 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar13) & 0xfffffffff800f800) *
                      fVar26 + (float10)_DAT_1014e5d0);
        dVar1 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar22 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar13) & 0xffffffff07e007e0) *
                      fVar21 + (float10)_DAT_1014e5d0);
        *(ushort *)puVar18 =
             SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar1,0) & 0xf800 |
             SUB82(_DAT_1014e4b0,0) & 0x7e0;
        *puVar5 = (short)((uint)iVar11 >> 0x10);
        uVar13 = DAT_102bc998;
        iVar11 = iVar11 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar18 = (uint *)((int)puVar18 + 2);
        fVar25 = fVar19;
        fVar27 = fVar19;
      } while (0 < (int)uVar13);
    }
    ffree(fVar22);
    ffree(fVar21);
    ffree(fVar26);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar27);
    ffree(fVar19);
  }
  return;
}



// 0x10014ed0 sub_10014ed0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_10014ed0(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  undefined2 uVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  short *psVar7;
  short sVar8;
  int iVar9;
  int iVar10;
  byte bVar11;
  uint uVar12;
  int iVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
  uint *puVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  
  _DAT_102bc9b8 = param_4;
  DAT_1014e5d8 = DAT_1014e54c;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  _DAT_1014e548 = 0;
  _DAT_1014e510 = 0;
  _DAT_1014e514 = 0;
  _DAT_1014e588 = 0;
  _DAT_1014e58c = 0;
  uVar12 = param_2 - param_1;
  if (uVar12 != 0 && param_1 <= param_2) {
    fVar18 = (float10)param_3;
    fVar19 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar12;
    puVar17 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar12 >> 4;
    DAT_102bc998 = uVar12 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar25 = (float10)DAT_1014e534 * fVar18 + (float10)DAT_1014e530 * fVar19 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar24 = (float10)DAT_1014e598 * fVar19 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar18
    ;
    fVar26 = (float10)DAT_1014e53c * fVar19 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar18
    ;
    fVar18 = ((float10)1 / fVar26) * fVar24;
    DAT_102bc9d8 = (int)ROUND(fVar26 * (float10)_DAT_1002e15c);
    fVar19 = fVar26 + (float10)DAT_1014e4a4;
    fVar26 = ((float10)1 / fVar26) * fVar25;
    fVar24 = fVar24 + (float10)DAT_1014e578;
    fVar25 = fVar25 + (float10)_DAT_1014e4cc;
    fVar20 = ((float10)1 / fVar19) * fVar24;
    fVar21 = ((float10)1 / fVar19) * fVar25;
    DAT_1014e4fc = uVar12;
    DAT_102bc968 = DAT_1014e508;
    psVar7 = DAT_10067a04;
    iVar13 = DAT_102bc9d8;
    for (; bVar11 = (byte)DAT_1014e5b4, DAT_10067a04 = psVar7, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar9 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar10 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar20 - fVar18) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar26) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar9 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar9, iVar9 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar10 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar10, iVar10 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar19 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar25 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar19 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar24 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar20;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      iVar9 = DAT_102bc9b0 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar9);
      uVar14 = uVar12 + iVar9;
      uVar16 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar14 + iVar9;
      uVar12 = CONCAT22(*(undefined2 *)
                         (DAT_102bc968 +
                         ((uVar12 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8)
                         >> 0x10) * 2),
                        *(undefined2 *)
                         (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2));
      uVar16 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar3 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar5 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar2 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + iVar9;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      DAT_102bc9d8 = iVar13 + DAT_102bc958;
      sVar8 = (short)((uint)iVar13 >> 0x10);
      if (*psVar7 < sVar8) {
        *puVar17 = uVar14 << 0x10 | uVar14 >> 0x10;
        *psVar7 = sVar8;
        psVar7[1] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[2] < sVar8) {
        puVar17[1] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[2] = sVar8;
        psVar7[3] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[4] < sVar8) {
        puVar17[2] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[4] = sVar8;
        psVar7[5] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[6] < sVar8) {
        puVar17[3] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[6] = sVar8;
        psVar7[7] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[8] < sVar8) {
        puVar17[4] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[8] = sVar8;
        psVar7[9] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar4 = dVar3 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[10] < sVar8) {
        puVar17[5] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[10] = sVar8;
        psVar7[0xb] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar14 = uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar15 = uVar12 + DAT_102bc9b0;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar16 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar12 & 0x1f001f) * dVar5 + _DAT_1014e5d0,0);
      dVar3 = dVar4 + _DAT_102bc948;
      dVar5 = dVar5 + _DAT_102bc960;
      dVar2 = dVar2 + _DAT_102bc940;
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) *
                           dVar4 + _DAT_1014e5d0,0);
      uVar14 = (uint)DAT_1014e500 & 0x1f001f | uVar14 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar12 = uVar15 + DAT_102bc9b0;
      uVar1 = *(undefined2 *)(DAT_102bc968 + ((uVar15 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xc] < sVar8) {
        puVar17[6] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar7[0xc] = sVar8;
        psVar7[0xd] = sVar8;
      }
      psVar7 = DAT_10067a04;
      uVar12 = CONCAT22(uVar1,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar12 & _DAT_1014e5a8) + (uVar16 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar12 & 0xf800f800;
      _DAT_1014e510 = uVar12 & 0x7e007e0;
      _DAT_1014e548 = uVar12 & 0x1f001f;
      dVar4 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar12) & 0xffffffff07e007e0) * dVar3 +
              _DAT_1014e5d0;
      dVar6 = (double)_DAT_1014e548 * dVar5 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar12) & 0xfffffffff800f800) *
                           dVar2 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar6,0);
      _DAT_102bc988 = (int)ROUND(dVar5 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar3 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar2 + _DAT_102bc940);
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      uVar14 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar6 >> 0x20);
      DAT_1014e500 = (float)fVar18;
      DAT_1014e4b0 = (float)fVar18;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar4 >> 0x20),DAT_1014e4b0);
      fVar18 = (float10)_DAT_102bc9d0;
      fVar26 = (float10)_DAT_102bc9d4;
      uVar12 = uVar14 | uVar12 | (uint)((ulonglong)dVar4 & 0xffffffff07e007e0);
      fVar24 = (float10)_DAT_102bc9c8;
      fVar19 = (float10)_DAT_102bc9cc;
      fVar25 = (float10)_DAT_102bc9c0;
      fVar21 = (float10)_DAT_102bc9c4;
      iVar13 = DAT_102bc9d8 + DAT_102bc958;
      sVar8 = (short)((uint)DAT_102bc9d8 >> 0x10);
      DAT_102bc9d8 = iVar13;
      if (DAT_10067a04[0xe] < sVar8) {
        puVar17[7] = uVar12 << 0x10 | uVar12 >> 0x10;
        psVar7[0xe] = sVar8;
        psVar7[0xf] = sVar8;
      }
      fVar20 = fVar21 * fVar24;
      fVar21 = fVar21 * fVar25;
      puVar17 = puVar17 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      psVar7 = DAT_10067a04;
      iVar13 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar13;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar9 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar22 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar10 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar21 = fVar19;
      fVar23 = fVar26;
      fVar19 = fVar18;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar24;
        fVar19 = (float10)param_3;
        fVar24 = (float10)param_2;
        fVar25 = (float10)DAT_1014e534 * fVar19 +
                 (float10)DAT_1014e530 * fVar24 + (float10)DAT_1014e584;
        fVar22 = (float10)DAT_1014e598 * fVar24 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar19;
        fVar24 = (float10)DAT_1014e53c * fVar24 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar19;
        fVar19 = ((float10)1 / fVar24) * fVar22;
        fVar23 = ((float10)1 / fVar24) * fVar25;
        _DAT_102bc9b0 =
             (double)((fVar19 - fVar18) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar23 - fVar26) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar20 = fVar22;
        fVar21 = fVar22;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar9 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar9, iVar9 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar10 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar10, iVar10 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar22;
      _DAT_102bc9c0 = (float)fVar20;
      _DAT_102bc9cc = (float)fVar25;
      _DAT_102bc9c8 = (float)fVar21;
      _DAT_102bc9d4 = (float)fVar24;
      _DAT_102bc9d0 = (float)fVar23;
      fVar25 = (float10)_DAT_102bc9b8;
      fVar20 = (float10)_DAT_102bc99c;
      fVar21 = (float10)_DAT_102bc988;
      uVar14 = DAT_10067968 + DAT_1014e4dc;
      uVar12 = DAT_1006796c + _DAT_1014e550 << (bVar11 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar11 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar7 = DAT_10067a04;
        uVar15 = uVar14 & _DAT_1014e4e8;
        uVar14 = uVar15 + _DAT_102bc9a8;
        uVar15 = (uint)*(ushort *)(DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar15 >> 0x10) * 2);
        uVar12 = uVar12 + DAT_102bc9b0;
        _DAT_1014e588 = uVar15 & 0xf800f800;
        _DAT_1014e510 = uVar15 & 0x7e007e0;
        _DAT_1014e548 = uVar15 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar15) & 0xfffffffff800f800) *
                      fVar25 + (float10)_DAT_1014e5d0);
        dVar2 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar21 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar15) & 0xffffffff07e007e0) *
                      fVar20 + (float10)_DAT_1014e5d0);
        sVar8 = (short)((uint)iVar13 >> 0x10);
        if (*DAT_10067a04 < sVar8) {
          *(ushort *)puVar17 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar2,0) & 0xf800 |
               SUB82(_DAT_1014e4b0,0) & 0x7e0;
          *psVar7 = sVar8;
        }
        uVar15 = DAT_102bc998;
        iVar13 = iVar13 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar17 = (uint *)((int)puVar17 + 2);
        fVar24 = fVar18;
        fVar26 = fVar18;
      } while (0 < (int)uVar15);
    }
    ffree(fVar21);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar19);
    ffree(fVar24);
    ffree(fVar26);
    ffree(fVar18);
  }
  return;
}



// 0x10015fe0 sub_10015fe0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_10015fe0(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  double dVar1;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  undefined2 *puVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  uint uVar10;
  int iVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  uint *puVar17;
  float10 fVar18;
  float10 fVar19;
  float10 fVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  
  _DAT_102bc9b8 = param_4;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  DAT_1014e5d8 = DAT_1014e54c;
  uVar10 = param_2 - param_1;
  if (uVar10 != 0 && param_1 <= param_2) {
    fVar18 = (float10)param_3;
    fVar19 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar10;
    puVar17 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar10 >> 4;
    DAT_102bc998 = uVar10 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar25 = (float10)DAT_1014e534 * fVar18 + (float10)DAT_1014e530 * fVar19 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar24 = (float10)DAT_1014e598 * fVar19 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar18
    ;
    fVar26 = (float10)DAT_1014e53c * fVar19 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar18
    ;
    fVar18 = ((float10)1 / fVar26) * fVar24;
    DAT_102bc9d8 = (int)ROUND(fVar26 * (float10)_DAT_1002e15c);
    fVar19 = fVar26 + (float10)DAT_1014e4a4;
    fVar26 = ((float10)1 / fVar26) * fVar25;
    fVar24 = fVar24 + (float10)DAT_1014e578;
    fVar25 = fVar25 + (float10)_DAT_1014e4cc;
    fVar20 = ((float10)1 / fVar19) * fVar24;
    fVar21 = ((float10)1 / fVar19) * fVar25;
    DAT_1014e4fc = uVar10;
    DAT_102bc968 = DAT_1014e508;
    puVar6 = DAT_10067a04;
    iVar11 = DAT_102bc9d8;
    for (; bVar9 = (byte)DAT_1014e5b4, DAT_10067a04 = puVar6, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar7 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar8 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar20 - fVar18) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar26) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar7 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar7, iVar7 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar8 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar8, iVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar19 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar25 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar19 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar24 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar20;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      iVar7 = DAT_102bc9b0 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar7);
      uVar12 = uVar10 + iVar7;
      uVar14 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar12 + iVar7;
      uVar10 = CONCAT22(*(undefined2 *)
                         (DAT_102bc968 +
                         ((uVar10 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8)
                         >> 0x10) * 2),
                        *(undefined2 *)
                         (DAT_102bc968 + ((uVar12 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2));
      uVar14 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar2 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar4 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar1 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + iVar7;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = iVar11 + DAT_102bc958;
      *puVar17 = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      *puVar6 = uVar15;
      puVar6[1] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[1] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[2] = uVar15;
      puVar6[3] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[2] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[4] = uVar15;
      puVar6[5] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[3] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[6] = uVar15;
      puVar6[7] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[4] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[8] = uVar15;
      puVar6[9] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar3 = dVar2 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar2 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[5] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[10] = uVar15;
      puVar6[0xb] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar12 = uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar13 = uVar10 + DAT_102bc9b0;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar12 >> 0x10) * 2));
      uVar14 = uVar12 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar10 & 0x1f001f) * dVar4 + _DAT_1014e5d0,0);
      dVar2 = dVar3 + _DAT_102bc948;
      dVar4 = dVar4 + _DAT_102bc960;
      dVar1 = dVar1 + _DAT_102bc940;
      uVar12 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) *
                           dVar3 + _DAT_1014e5d0,0);
      uVar12 = (uint)DAT_1014e500 & 0x1f001f | uVar12 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar10 = uVar13 + DAT_102bc9b0;
      uVar16 = *(undefined2 *)(DAT_102bc968 + ((uVar13 & _DAT_1014e5a8) + uVar14 >> 0x10) * 2);
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[6] = uVar12 << 0x10 | uVar12 >> 0x10;
      uVar15 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[0xc] = uVar15;
      puVar6[0xd] = uVar15;
      iVar11 = DAT_102bc9d8;
      puVar6 = DAT_10067a04;
      uVar10 = CONCAT22(uVar16,*(undefined2 *)
                                (DAT_102bc968 +
                                ((uVar10 & _DAT_1014e5a8) + (uVar14 + _DAT_102bc9a8 & _DAT_1014e4e8)
                                >> 0x10) * 2));
      _DAT_1014e588 = uVar10 & 0xf800f800;
      _DAT_1014e510 = uVar10 & 0x7e007e0;
      _DAT_1014e548 = uVar10 & 0x1f001f;
      dVar3 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar10) & 0xffffffff07e007e0) * dVar2 +
              _DAT_1014e5d0;
      dVar5 = (double)_DAT_1014e548 * dVar4 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar10) & 0xfffffffff800f800) *
                           dVar1 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar5,0);
      _DAT_102bc988 = (int)ROUND(dVar4 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar2 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar1 + _DAT_102bc940);
      uVar10 = (uint)DAT_1014e4b0 & 0xf800f800;
      uVar12 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar5 >> 0x20);
      DAT_1014e500 = (float)fVar18;
      DAT_1014e4b0 = (float)fVar18;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar3 >> 0x20),DAT_1014e4b0);
      fVar18 = (float10)_DAT_102bc9d0;
      fVar26 = (float10)_DAT_102bc9d4;
      uVar10 = uVar12 | uVar10 | (uint)((ulonglong)dVar3 & 0xffffffff07e007e0);
      fVar24 = (float10)_DAT_102bc9c8;
      fVar19 = (float10)_DAT_102bc9cc;
      fVar25 = (float10)_DAT_102bc9c0;
      fVar21 = (float10)_DAT_102bc9c4;
      DAT_102bc9d8 = DAT_102bc9d8 + DAT_102bc958;
      puVar17[7] = uVar10 << 0x10 | uVar10 >> 0x10;
      uVar16 = (undefined2)((uint)iVar11 >> 0x10);
      puVar6[0xe] = uVar16;
      puVar6[0xf] = uVar16;
      fVar20 = fVar21 * fVar24;
      fVar21 = fVar21 * fVar25;
      puVar17 = puVar17 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      puVar6 = DAT_10067a04;
      iVar11 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar11;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar21;
      _DAT_1014e4b0 = (double)(fVar26 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar26 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar7 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar18 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar18 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar22 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar8 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar21 = fVar19;
      fVar23 = fVar26;
      fVar19 = fVar18;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar24;
        fVar19 = (float10)param_3;
        fVar24 = (float10)param_2;
        fVar25 = (float10)DAT_1014e534 * fVar19 +
                 (float10)DAT_1014e530 * fVar24 + (float10)DAT_1014e584;
        fVar22 = (float10)DAT_1014e598 * fVar24 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar19;
        fVar24 = (float10)DAT_1014e53c * fVar24 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar19;
        fVar19 = ((float10)1 / fVar24) * fVar22;
        fVar23 = ((float10)1 / fVar24) * fVar25;
        _DAT_102bc9b0 =
             (double)((fVar19 - fVar18) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar23 - fVar26) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar20 = fVar22;
        fVar21 = fVar22;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar7 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar7, iVar7 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar8 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar8, iVar8 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar22;
      _DAT_102bc9c0 = (float)fVar20;
      _DAT_102bc9cc = (float)fVar25;
      _DAT_102bc9c8 = (float)fVar21;
      _DAT_102bc9d4 = (float)fVar24;
      _DAT_102bc9d0 = (float)fVar23;
      fVar25 = (float10)_DAT_102bc9b8;
      fVar20 = (float10)_DAT_102bc99c;
      fVar21 = (float10)_DAT_102bc988;
      uVar12 = DAT_10067968 + DAT_1014e4dc;
      uVar10 = DAT_1006796c + _DAT_1014e550 << (bVar9 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar9 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        puVar6 = DAT_10067a04;
        uVar13 = uVar12 & _DAT_1014e4e8;
        uVar12 = uVar13 + _DAT_102bc9a8;
        uVar13 = (uint)*(ushort *)(DAT_102bc968 + ((uVar10 & _DAT_1014e5a8) + uVar13 >> 0x10) * 2);
        uVar10 = uVar10 + DAT_102bc9b0;
        _DAT_1014e588 = uVar13 & 0xf800f800;
        _DAT_1014e510 = uVar13 & 0x7e007e0;
        _DAT_1014e548 = uVar13 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar13) & 0xfffffffff800f800) *
                      fVar25 + (float10)_DAT_1014e5d0);
        dVar1 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar21 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar13) & 0xffffffff07e007e0) *
                      fVar20 + (float10)_DAT_1014e5d0);
        *(ushort *)puVar17 =
             SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar1,0) & 0xf800 |
             SUB82(_DAT_1014e4b0,0) & 0x7e0;
        *puVar6 = (short)((uint)iVar11 >> 0x10);
        uVar13 = DAT_102bc998;
        iVar11 = iVar11 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar17 = (uint *)((int)puVar17 + 2);
        fVar24 = fVar18;
        fVar26 = fVar18;
      } while (0 < (int)uVar13);
    }
    ffree(fVar21);
    ffree(fVar20);
    ffree(fVar25);
    ffree(fVar19);
    ffree(fVar24);
    ffree(fVar26);
    ffree(fVar18);
  }
  return;
}



// 0x100170a0 sub_100170a0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void sub_100170a0(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6,
                 int param_7,int param_8,int param_9)

{
  ushort uVar1;
  ushort uVar2;
  undefined2 uVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  double dVar7;
  double dVar8;
  short *psVar9;
  short sVar10;
  int iVar11;
  int iVar12;
  byte bVar13;
  uint uVar14;
  int iVar15;
  uint uVar16;
  uint uVar17;
  uint uVar18;
  uint uVar19;
  uint *puVar20;
  float10 fVar21;
  float10 fVar22;
  float10 fVar23;
  float10 fVar24;
  float10 fVar25;
  float10 fVar26;
  float10 fVar27;
  float10 fVar28;
  float10 fVar29;
  
  _DAT_102bc9b8 = param_4;
  _DAT_102bc99c = param_5;
  _DAT_102bc988 = param_6;
  DAT_1014e5d8 = DAT_1014e54c;
  uVar14 = param_2 - param_1;
  if (uVar14 != 0 && param_1 <= param_2) {
    fVar21 = (float10)param_3;
    fVar22 = (float10)param_1;
    _DAT_102bc9c4 = 1.0 / (double)(int)uVar14;
    puVar20 = (uint *)(DAT_1014e54c + param_1 * 2);
    DAT_10067a04 = DAT_10067a04 + param_1;
    _DAT_102bc994 = uVar14 >> 4;
    DAT_102bc998 = uVar14 & 0xf;
    if (DAT_102bc998 == 0) {
      _DAT_102bc994 = _DAT_102bc994 - 1;
      DAT_102bc998 = 0x10;
    }
    _DAT_102bc960 = ROUND(((double)param_9 - (double)param_6) * _DAT_102bc9c4);
    _DAT_102bc940 = ROUND(((double)param_7 - (double)param_4) * _DAT_102bc9c4);
    _DAT_102bc948 = ROUND(((double)param_8 - (double)param_5) * _DAT_102bc9c4);
    fVar28 = (float10)DAT_1014e534 * fVar21 + (float10)DAT_1014e530 * fVar22 + (float10)DAT_1014e584
    ;
    DAT_102bc958 = (int)ROUND(DAT_1014e53c * _DAT_1002e15c * _DAT_1002a224);
    fVar27 = (float10)DAT_1014e598 * fVar22 + (float10)DAT_1014e570 + (float10)DAT_1014e590 * fVar21
    ;
    fVar29 = (float10)DAT_1014e53c * fVar22 + (float10)DAT_1014e518 + (float10)DAT_1014e540 * fVar21
    ;
    fVar21 = ((float10)1 / fVar29) * fVar27;
    DAT_102bc9d8 = (int)ROUND(fVar29 * (float10)_DAT_1002e15c);
    fVar22 = fVar29 + (float10)DAT_1014e4a4;
    fVar29 = ((float10)1 / fVar29) * fVar28;
    fVar27 = fVar27 + (float10)DAT_1014e578;
    fVar28 = fVar28 + (float10)_DAT_1014e4cc;
    fVar23 = ((float10)1 / fVar22) * fVar27;
    fVar24 = ((float10)1 / fVar22) * fVar28;
    DAT_1014e4fc = uVar14;
    DAT_102bc968 = DAT_1014e508;
    psVar9 = DAT_10067a04;
    iVar15 = DAT_102bc9d8;
    for (; bVar13 = (byte)DAT_1014e5b4, DAT_10067a04 = psVar9, _DAT_102bc994 != 0;
        _DAT_102bc994 = _DAT_102bc994 - 1) {
      _DAT_102bc9dc = (float)fVar24;
      _DAT_1014e4b0 = (double)(fVar29 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar29 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar11 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar21 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar21 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar12 = (int)DAT_1014e500 + DAT_1014e560;
      _DAT_102bc9b0 = (double)((fVar23 - fVar21) + (float10)_DAT_102bc950);
      _DAT_102bc9a8 = (double)(((float10)_DAT_102bc9dc - fVar29) + (float10)_DAT_102bc950);
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar11 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar11, iVar11 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar12 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar12, iVar12 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)((float10)1 / (fVar22 + (float10)DAT_1014e4a4));
      _DAT_102bc9c0 = (float)(fVar28 + (float10)_DAT_1014e4cc);
      _DAT_102bc9cc = (float)(fVar22 + (float10)DAT_1014e4a4);
      _DAT_102bc9c8 = (float)(fVar27 + (float10)DAT_1014e578);
      _DAT_102bc9d4 = _DAT_102bc9dc;
      _DAT_102bc9d0 = (float)fVar23;
      uVar14 = DAT_1006796c + _DAT_1014e550 << (bVar13 & 0x1f);
      iVar11 = DAT_102bc9b0 << (bVar13 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,iVar11);
      uVar1 = *(ushort *)
               (DAT_102bc968 +
               ((uVar14 & _DAT_1014e5a8) + (DAT_10067968 + DAT_1014e4dc & _DAT_1014e4e8) >> 0x10) *
               2);
      uVar14 = uVar14 + iVar11;
      uVar17 = DAT_10067968 + DAT_1014e4dc + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + iVar11;
      uVar2 = *(ushort *)(DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar17 >> 0x10) * 2);
      uVar14 = CONCAT22(uVar1,uVar2);
      uVar18 = uVar17 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           (double)_DAT_102bc9b8 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * (double)_DAT_102bc988 + _DAT_1014e5d0,0);
      dVar5 = (double)_DAT_102bc99c + _DAT_102bc948;
      dVar7 = (double)_DAT_102bc988 + _DAT_102bc960;
      dVar4 = (double)_DAT_102bc9b8 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           (double)_DAT_102bc99c + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + iVar11;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      DAT_102bc9d8 = iVar15 + DAT_102bc958;
      if (((uVar2 & uVar1 & 0xfffe) != 0) &&
         (sVar10 = (short)((uint)iVar15 >> 0x10), *psVar9 < sVar10)) {
        *puVar20 = uVar19 << 0x10 | uVar19 >> 0x10;
        *psVar9 = sVar10;
        psVar9[1] = sVar10;
      }
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[2] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[1] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[2] = sVar10;
        psVar9[3] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[4] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[2] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[4] = sVar10;
        psVar9[5] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[6] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[3] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[6] = sVar10;
        psVar9[7] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[8] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[4] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[8] = sVar10;
        psVar9[9] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar6 = dVar5 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar5 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[10] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[5] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[10] = sVar10;
        psVar9[0xb] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar18 = uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8;
      uVar16 = uVar14 + DAT_102bc9b0;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2));
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      uVar18 = uVar18 + _DAT_102bc9a8 * 2 & _DAT_1014e4e8;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84((double)(uVar14 & 0x1f001f) * dVar7 + _DAT_1014e5d0,0);
      dVar5 = dVar6 + _DAT_102bc948;
      dVar7 = dVar7 + _DAT_102bc960;
      dVar4 = dVar4 + _DAT_102bc940;
      uVar17 = (uint)DAT_1014e4b0 & 0xf800f800;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) *
                           dVar6 + _DAT_1014e5d0,0);
      uVar19 = (uint)DAT_1014e500 & 0x1f001f | uVar17 | (uint)DAT_1014e4b0 & 0x7e007e0;
      uVar14 = uVar16 + DAT_102bc9b0;
      uVar3 = *(undefined2 *)(DAT_102bc968 + ((uVar16 & _DAT_1014e5a8) + uVar18 >> 0x10) * 2);
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[0xc] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[6] = uVar19 << 0x10 | uVar19 >> 0x10;
        psVar9[0xc] = sVar10;
        psVar9[0xd] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      psVar9 = DAT_10067a04;
      uVar14 = CONCAT22(uVar3,*(undefined2 *)
                               (DAT_102bc968 +
                               ((uVar14 & _DAT_1014e5a8) + (uVar18 + _DAT_102bc9a8 & _DAT_1014e4e8)
                               >> 0x10) * 2));
      _DAT_1014e588 = uVar14 & 0xf800f800;
      _DAT_1014e510 = uVar14 & 0x7e007e0;
      DAT_10067974 = (CONCAT22((short)(uVar17 >> 0x10),uVar3) & uVar14) >> 1;
      _DAT_1014e548 = uVar14 & 0x1f001f;
      dVar6 = (double)(longlong)(CONCAT44(_DAT_1014e514,uVar14) & 0xffffffff07e007e0) * dVar5 +
              _DAT_1014e5d0;
      dVar8 = (double)_DAT_1014e548 * dVar7 + _DAT_1014e5d0;
      DAT_1014e4b0 = SUB84((double)(longlong)(CONCAT44(_DAT_1014e58c,uVar14) & 0xfffffffff800f800) *
                           dVar4 + _DAT_1014e5d0,0);
      DAT_1014e500 = SUB84(dVar8,0);
      _DAT_102bc988 = (int)ROUND(dVar7 + _DAT_102bc960);
      _DAT_102bc99c = (int)ROUND(dVar5 + _DAT_102bc948);
      _DAT_102bc9b8 = (int)ROUND(dVar4 + _DAT_102bc940);
      uVar14 = (uint)DAT_1014e4b0 & 0xf800f800;
      uVar17 = (uint)DAT_1014e500 & 0x1f001f;
      DAT_1014e500_4 = (undefined4)((ulonglong)dVar8 >> 0x20);
      DAT_1014e500 = (float)fVar21;
      DAT_1014e4b0 = (float)fVar21;
      _DAT_1014e4b0 = (double)CONCAT44((int)((ulonglong)dVar6 >> 0x20),DAT_1014e4b0);
      fVar21 = (float10)_DAT_102bc9d0;
      fVar29 = (float10)_DAT_102bc9d4;
      uVar14 = uVar17 | uVar14 | (uint)((ulonglong)dVar6 & 0xffffffff07e007e0);
      fVar27 = (float10)_DAT_102bc9c8;
      fVar22 = (float10)_DAT_102bc9cc;
      fVar28 = (float10)_DAT_102bc9c0;
      fVar24 = (float10)_DAT_102bc9c4;
      iVar15 = DAT_102bc9d8 + DAT_102bc958;
      if ((DAT_10067974 != 0) &&
         (sVar10 = (short)((uint)DAT_102bc9d8 >> 0x10), DAT_10067a04[0xe] < sVar10)) {
        DAT_102bc9d8 = iVar15;
        puVar20[7] = uVar14 << 0x10 | uVar14 >> 0x10;
        psVar9[0xe] = sVar10;
        psVar9[0xf] = sVar10;
        iVar15 = DAT_102bc9d8;
      }
      DAT_102bc9d8 = iVar15;
      fVar23 = fVar24 * fVar27;
      fVar24 = fVar24 * fVar28;
      puVar20 = puVar20 + 8;
      DAT_10067a04 = DAT_10067a04 + 0x10;
      psVar9 = DAT_10067a04;
      iVar15 = DAT_102bc9d8;
    }
    _DAT_102bc994 = 0;
    DAT_102bc9d8 = iVar15;
    if (DAT_102bc998 != 0) {
      _DAT_102bc9dc = (float)fVar24;
      _DAT_1014e4b0 = (double)(fVar29 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar29 * (float10)_DAT_1014e5c4 + (float10)_DAT_102bc980);
      DAT_10067968 = (int)DAT_1014e4b0 + _DAT_1014e59c;
      iVar11 = (int)DAT_1014e500 + DAT_1014e4ec;
      _DAT_1014e4b0 = (double)(fVar21 + (float10)_DAT_102bc980);
      _DAT_1014e500 = (double)(fVar21 * (float10)_DAT_1014e5b8 + (float10)_DAT_102bc980);
      fVar25 = (float10)_DAT_102bc9dc;
      DAT_1006796c = (int)DAT_1014e4b0 + _DAT_1014e4a8;
      iVar12 = (int)DAT_1014e500 + DAT_1014e560;
      DAT_102bc998 = DAT_102bc998 - 1;
      fVar24 = fVar22;
      fVar26 = fVar29;
      fVar22 = fVar21;
      if (DAT_102bc998 != 0) {
        _DAT_102bc9dc = (float)fVar27;
        fVar22 = (float10)param_3;
        fVar27 = (float10)param_2;
        fVar28 = (float10)DAT_1014e534 * fVar22 +
                 (float10)DAT_1014e530 * fVar27 + (float10)DAT_1014e584;
        fVar25 = (float10)DAT_1014e598 * fVar27 + (float10)DAT_1014e570 +
                 (float10)DAT_1014e590 * fVar22;
        fVar27 = (float10)DAT_1014e53c * fVar27 + (float10)DAT_1014e518 +
                 (float10)DAT_1014e540 * fVar22;
        fVar22 = ((float10)1 / fVar27) * fVar25;
        fVar26 = ((float10)1 / fVar27) * fVar28;
        _DAT_102bc9b0 =
             (double)((fVar22 - fVar21) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        _DAT_102bc9a8 =
             (double)((fVar26 - fVar29) / (float10)(int)DAT_102bc998 + (float10)_DAT_102bc980);
        fVar23 = fVar25;
        fVar24 = fVar25;
      }
      DAT_102bc9a4 = DAT_1014e4bc;
      if ((iVar11 <= DAT_1014e4bc) && (DAT_102bc9a4 = iVar11, iVar11 < 0)) {
        DAT_102bc9a4 = 0;
      }
      DAT_102bc9bc = DAT_1014e4c0;
      if ((iVar12 <= DAT_1014e4c0) && (DAT_102bc9bc = iVar12, iVar12 < 0)) {
        DAT_102bc9bc = 0;
      }
      _DAT_102bc9c4 = (float)fVar25;
      _DAT_102bc9c0 = (float)fVar23;
      _DAT_102bc9cc = (float)fVar28;
      _DAT_102bc9c8 = (float)fVar24;
      _DAT_102bc9d4 = (float)fVar27;
      _DAT_102bc9d0 = (float)fVar26;
      fVar28 = (float10)_DAT_102bc9b8;
      fVar23 = (float10)_DAT_102bc99c;
      fVar24 = (float10)_DAT_102bc988;
      uVar17 = DAT_10067968 + DAT_1014e4dc;
      uVar14 = DAT_1006796c + _DAT_1014e550 << (bVar13 & 0x1f);
      _DAT_102bc9b0 = (double)CONCAT44(DAT_102bc9b0_4,DAT_102bc9b0 << (bVar13 & 0x1f));
      DAT_102bc958 = DAT_102bc958 >> 1;
      do {
        psVar9 = DAT_10067a04;
        uVar16 = uVar17 & _DAT_1014e4e8;
        uVar17 = uVar16 + _DAT_102bc9a8;
        uVar1 = *(ushort *)(DAT_102bc968 + ((uVar14 & _DAT_1014e5a8) + uVar16 >> 0x10) * 2);
        uVar16 = (uint)uVar1;
        uVar14 = uVar14 + DAT_102bc9b0;
        _DAT_1014e588 = uVar16 & 0xf800f800;
        _DAT_1014e510 = uVar16 & 0x7e007e0;
        uVar18 = (uint)(uVar1 >> 1);
        _DAT_1014e548 = uVar16 & 0x1f001f;
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e58c,uVar16) & 0xfffffffff800f800) *
                      fVar28 + (float10)_DAT_1014e5d0);
        dVar4 = _DAT_1014e4b0;
        _DAT_1014e500 = (double)((float10)_DAT_1014e548 * fVar24 + (float10)_DAT_1014e5d0);
        _DAT_1014e4b0 =
             (double)((float10)(longlong)(CONCAT44(_DAT_1014e514,uVar16) & 0xffffffff07e007e0) *
                      fVar23 + (float10)_DAT_1014e5d0);
        DAT_10067974 = uVar18 - 1;
        if ((uVar18 != 0) && (sVar10 = (short)((uint)iVar15 >> 0x10), *DAT_10067a04 < sVar10)) {
          *(ushort *)puVar20 =
               SUB82(_DAT_1014e500,0) & 0x1f | SUB82(dVar4,0) & 0xf800 |
               SUB82(_DAT_1014e4b0,0) & 0x7e0;
          *psVar9 = sVar10;
        }
        uVar16 = DAT_102bc998;
        iVar15 = iVar15 + DAT_102bc958;
        DAT_10067a04 = DAT_10067a04 + 1;
        DAT_102bc998 = DAT_102bc998 - 1;
        puVar20 = (uint *)((int)puVar20 + 2);
        fVar27 = fVar21;
        fVar29 = fVar21;
      } while (0 < (int)uVar16);
    }
    ffree(fVar24);
    ffree(fVar23);
    ffree(fVar28);
    ffree(fVar22);
    ffree(fVar27);
    ffree(fVar29);
    ffree(fVar21);
  }
  return;
}



// 0x10018290 sub_10018290

void __fastcall sub_10018290(float *param_1,float *param_2,float *param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  
  fVar1 = *param_2;
  fVar2 = param_2[1];
  fVar3 = param_2[2];
  *param_3 = fVar1 * *param_1 + fVar2 * param_1[1] + fVar3 * param_1[2];
  param_3[1] = fVar1 * param_1[3] + fVar2 * param_1[4] + fVar3 * param_1[5];
  param_3[2] = fVar1 * param_1[6] + fVar2 * param_1[7] + fVar3 * param_1[8];
  return;
}


