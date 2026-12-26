/* GENERATED: output of Ghidra 12.1.4's decompiler for Check.exe, not hand-written source and not compilable as is.
   Function names come from scripts/names/ (ours, see functions.tsv); variable names and types are the decompiler's.
   Check a detail against disassembly.asm before relying on it. */

// 0x00401010 CCheckApp_ctor

undefined4 * __fastcall CCheckApp_ctor(undefined4 *param_1)

{
  sub_0040c49f();
  *param_1 = &PTR_LAB_0040f398;
  return param_1;
}



// 0x00401030 sub_00401030

undefined * __thiscall sub_00401030(void *this,byte param_1)

{
  thunk_FUN_0040c5e9();
  if ((param_1 & 1) != 0) {
    sub_00408474(this);
  }
  return this;
}



// 0x00401050 thunk_FUN_0040c5e9

void thunk_FUN_0040c5e9(void)

{
  int *piVar1;
  int iVar2;
  CWinThread *this;
  int unaff_EBP;
  
  sub_00401f44();
  *(CWinThread **)(unaff_EBP + -0x10) = this;
  *(undefined ***)this = &PTR_LAB_0040f538;
  piVar1 = *(int **)(this + 0x80);
  *(undefined4 *)(unaff_EBP + -4) = 0;
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 4))(1);
  }
  if (*(int **)(this + 0xa8) != (int *)0x0) {
    (**(code **)(**(int **)(this + 0xa8) + 0x14))(1);
  }
  iVar2 = sub_0040cdce();
  if (*(char *)(iVar2 + 0x14) == '\0') {
    if (DAT_0041607c != (int *)0x0) {
      (**(code **)(*DAT_0041607c + 4))(1);
      DAT_0041607c = (int *)0x0;
    }
    if (DAT_00416078 != (int *)0x0) {
      (**(code **)(*DAT_00416078 + 4))(1);
      DAT_00416078 = (int *)0x0;
    }
  }
  if (*(HGLOBAL *)(this + 0x94) != (HGLOBAL)0x0) {
    sub_0040be88(*(HGLOBAL *)(this + 0x94));
  }
  if (*(HGLOBAL *)(this + 0x98) != (HGLOBAL)0x0) {
    sub_0040be88(*(HGLOBAL *)(this + 0x98));
  }
  if (*(ATOM *)(this + 0xb0) != 0) {
    GlobalDeleteAtom(*(ATOM *)(this + 0xb0));
  }
  if (*(ATOM *)(this + 0xb2) != 0) {
    GlobalDeleteAtom(*(ATOM *)(this + 0xb2));
  }
  if (*(int **)(this + 0xac) != (int *)0x0) {
    (**(code **)(**(int **)(this + 0xac) + 4))(1);
  }
  iVar2 = sub_0040cdce();
  if (*(int *)(iVar2 + 0x10) == *(int *)(this + 0x78)) {
    *(undefined4 *)(iVar2 + 0x10) = 0;
  }
  if (*(CWinThread **)(iVar2 + 4) == this) {
    *(undefined4 *)(iVar2 + 4) = 0;
  }
  sub_004020ae(*(undefined **)(this + 0x78));
  sub_004020ae(*(undefined **)(this + 0x7c));
  sub_004020ae(*(undefined **)(this + 0x88));
  sub_004020ae(*(undefined **)(this + 0x8c));
  sub_004020ae(*(undefined **)(this + 0x90));
  *(undefined4 *)(unaff_EBP + -4) = 0xffffffff;
  *(undefined4 *)(this + 0x28) = 0;
  CWinThread::~CWinThread(this);
  ExceptionList = *(void **)(unaff_EBP + -0xc);
  return;
}



// 0x00401070 sub_00401070

void sub_00401070(void)

{
  CCheckApp_ctor((undefined4 *)&DAT_00415fb0);
  return;
}



// 0x00401080 sub_00401080

void sub_00401080(void)

{
  sub_00401999(&LAB_00401090);
  return;
}


