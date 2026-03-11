
//  Microsoft (R) .NET Framework IL Disassembler.  Version 4.8.3928.0
//  Copyright (c) Microsoft Corporation.  All rights reserved.



// Metadata version: v4.0.30319
.module extern dbgeng.dll
.module extern kernel32
.assembly extern System.Runtime
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern Microsoft.Diagnostics.Runtime
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 2:3:8:5304
}
.assembly extern System.Collections
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Runtime.InteropServices.RuntimeInformation
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Runtime.InteropServices
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Collections.Immutable
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Linq
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Runtime.CompilerServices.Unsafe
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Memory
{
  .publickeytoken = (CC 7B 13 FF CD 2D DD 51 )                         // .{...-.Q
  .ver 6:0:0:0
}
.assembly extern System.Console
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly extern System.Threading
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 6:0:0:0
}
.assembly Microsoft.Diagnostics.Runtime.Utilities
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                                   63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [System.Runtime]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [System.Runtime]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 02 00 00 00 00 00 ) 

  .custom instance void [System.Runtime]System.Runtime.Versioning.TargetFrameworkAttribute::.ctor(string) = ( 01 00 18 2E 4E 45 54 43 6F 72 65 41 70 70 2C 56   // ....NETCoreApp,V
                                                                                                              65 72 73 69 6F 6E 3D 76 36 2E 30 01 00 54 0E 14   // ersion=v6.0..T..
                                                                                                              46 72 61 6D 65 77 6F 72 6B 44 69 73 70 6C 61 79   // FrameworkDisplay
                                                                                                              4E 61 6D 65 08 2E 4E 45 54 20 36 2E 30 )          // Name..NET 6.0
  .custom instance void [System.Runtime]System.Reflection.AssemblyCompanyAttribute::.ctor(string) = ( 01 00 15 4D 69 63 72 6F 73 6F 66 74 20 43 6F 72   // ...Microsoft Cor
                                                                                                      70 6F 72 61 74 69 6F 6E 00 00 )                   // poration..
  .custom instance void [System.Runtime]System.Reflection.AssemblyConfigurationAttribute::.ctor(string) = ( 01 00 07 52 65 6C 65 61 73 65 00 00 )             // ...Release..
  .custom instance void [System.Runtime]System.Reflection.AssemblyCopyrightAttribute::.ctor(string) = ( 01 00 2E C2 A9 20 4D 69 63 72 6F 73 6F 66 74 20   // ..... Microsoft 
                                                                                                        43 6F 72 70 6F 72 61 74 69 6F 6E 2E 20 41 6C 6C   // Corporation. All
                                                                                                        20 72 69 67 68 74 73 20 72 65 73 65 72 76 65 64   //  rights reserved
                                                                                                        2E 00 00 )                                        // ...
  .custom instance void [System.Runtime]System.Reflection.AssemblyDescriptionAttribute::.ctor(string) = ( 01 00 81 72 43 6C 72 4D 44 20 69 73 20 61 20 73   // ...rClrMD is a s
                                                                                                          65 74 20 6F 66 20 61 64 76 61 6E 63 65 64 20 41   // et of advanced A
                                                                                                          50 49 73 20 66 6F 72 20 70 72 6F 67 72 61 6D 6D   // PIs for programm
                                                                                                          61 74 69 63 61 6C 6C 79 20 69 6E 73 70 65 63 74   // atically inspect
                                                                                                          69 6E 67 20 61 20 63 72 61 73 68 20 64 75 6D 70   // ing a crash dump
                                                                                                          20 6F 66 20 61 20 2E 4E 45 54 20 70 72 6F 67 72   //  of a .NET progr
                                                                                                          61 6D 20 6D 75 63 68 20 69 6E 20 74 68 65 20 73   // am much in the s
                                                                                                          61 6D 65 20 77 61 79 20 74 68 61 74 20 74 68 65   // ame way that the
                                                                                                          20 53 4F 53 20 44 65 62 75 67 67 69 6E 67 20 45   //  SOS Debugging E
                                                                                                          78 74 65 6E 73 69 6F 6E 73 20 28 53 4F 53 29 20   // xtensions (SOS) 
                                                                                                          64 6F 2E 20 54 68 69 73 20 61 6C 6C 6F 77 73 20   // do. This allows 
                                                                                                          79 6F 75 20 74 6F 20 77 72 69 74 65 20 61 75 74   // you to write aut
                                                                                                          6F 6D 61 74 65 64 20 63 72 61 73 68 20 61 6E 61   // omated crash ana
                                                                                                          6C 79 73 69 73 20 66 6F 72 20 79 6F 75 72 20 61   // lysis for your a
                                                                                                          70 70 6C 69 63 61 74 69 6F 6E 73 20 61 73 20 77   // pplications as w
                                                                                                          65 6C 6C 20 61 73 20 61 75 74 6F 6D 61 74 65 20   // ell as automate 
                                                                                                          6D 61 6E 79 20 63 6F 6D 6D 6F 6E 20 64 65 62 75   // many common debu
                                                                                                          67 67 65 72 20 74 61 73 6B 73 2E 20 49 6E 20 61   // gger tasks. In a
                                                                                                          64 64 69 74 69 6F 6E 20 74 6F 20 72 65 61 64 69   // ddition to readi
                                                                                                          6E 67 20 63 72 61 73 68 20 64 75 6D 70 73 20 43   // ng crash dumps C
                                                                                                          6C 72 4D 44 20 61 6C 73 6F 20 61 6C 6C 6F 77 73   // lrMD also allows
                                                                                                          20 73 75 70 70 6F 72 74 73 20 61 74 74 61 63 68   //  supports attach
                                                                                                          69 6E 67 20 74 6F 20 6C 69 76 65 20 70 72 6F 63   // ing to live proc
                                                                                                          65 73 73 65 73 2E 00 00 )                         // esses...
  .custom instance void [System.Runtime]System.Reflection.AssemblyFileVersionAttribute::.ctor(string) = ( 01 00 0C 33 2E 31 2E 31 30 2E 32 35 31 30 31 00   // ...3.1.10.25101.
                                                                                                          00 ) 
  .custom instance void [System.Runtime]System.Reflection.AssemblyInformationalVersionAttribute::.ctor(string) = ( 01 00 33 33 2E 31 2E 35 32 35 31 30 31 2B 64 35   // ..33.1.525101+d5
                                                                                                                   39 32 33 66 62 65 63 30 36 66 63 32 32 37 63 64   // 923fbec06fc227cd
                                                                                                                   65 35 65 35 61 32 64 37 65 61 35 38 63 30 32 38   // e5e5a2d7ea58c028
                                                                                                                   30 32 65 39 37 31 00 00 )                         // 02e971..
  .custom instance void [System.Runtime]System.Reflection.AssemblyProductAttribute::.ctor(string) = ( 01 00 27 4D 69 63 72 6F 73 6F 66 74 2E 44 69 61   // ..'Microsoft.Dia
                                                                                                      67 6E 6F 73 74 69 63 73 2E 52 75 6E 74 69 6D 65   // gnostics.Runtime
                                                                                                      2E 55 74 69 6C 69 74 69 65 73 00 00 )             // .Utilities..
  .custom instance void [System.Runtime]System.Reflection.AssemblyTitleAttribute::.ctor(string) = ( 01 00 27 4D 69 63 72 6F 73 6F 66 74 2E 44 69 61   // ..'Microsoft.Dia
                                                                                                    67 6E 6F 73 74 69 63 73 2E 52 75 6E 74 69 6D 65   // gnostics.Runtime
                                                                                                    2E 55 74 69 6C 69 74 69 65 73 00 00 )             // .Utilities..
  .custom instance void [System.Runtime]System.Reflection.AssemblyMetadataAttribute::.ctor(string,
                                                                                           string) = ( 01 00 0D 52 65 70 6F 73 69 74 6F 72 79 55 72 6C   // ...RepositoryUrl
                                                                                                       22 68 74 74 70 73 3A 2F 2F 67 69 74 68 75 62 2E   // "https://github.
                                                                                                       63 6F 6D 2F 4D 69 63 72 6F 73 6F 66 74 2F 63 6C   // com/Microsoft/cl
                                                                                                       72 6D 64 00 00 )                                  // rmd..
  .custom instance void [System.Runtime]System.Resources.NeutralResourcesLanguageAttribute::.ctor(string) = ( 01 00 05 65 6E 2D 55 53 00 00 )                   // ...en-US..
  .permissionset reqmin
             = {[System.Runtime]System.Security.Permissions.SecurityPermissionAttribute = {property bool 'SkipVerification' = bool(true)}}
  .publickey = (00 24 00 00 04 80 00 00 94 00 00 00 06 02 00 00   // .$..............
                00 24 00 00 52 53 41 31 00 04 00 00 01 00 01 00   // .$..RSA1........
                B5 FC 90 E7 02 7F 67 87 1E 77 3A 8F DE 89 38 C8   // ......g..w:...8.
                1D D4 02 BA 65 B9 20 1D 60 59 3E 96 C4 92 65 1E   // ....e. .`Y>...e.
                88 9C C1 3F 14 15 EB B5 3F AC 11 31 AE 0B D3 33   // ...?....?..1...3
                C5 EE 60 21 67 2D 97 18 EA 31 A8 AE BD 0D A0 07   // ..`!g-...1......
                2F 25 D8 7D BA 6F C9 0F FD 59 8E D4 DA 35 E4 4C   // /%.}.o...Y...5.L
                39 8C 45 43 07 E8 E3 3B 84 26 14 3D AE C9 F5 96   // 9.EC...;.&.=....
                83 6F 97 C8 F7 47 50 E5 97 5C 64 E2 18 9F 45 DE   // .o...GP..\d...E.
                F4 6B 2A 2B 12 47 AD C3 65 2B F5 C3 08 05 5D A9 ) // .k*+.G..e+....].
  .hash algorithm 0x00008004
  .ver 3:1:10:25101
}
.module Microsoft.Diagnostics.Runtime.Utilities.dll
// MVID: {3DB2B8EB-1B8D-4195-BD98-A1B7B2EC55B0}
.custom instance void [System.Runtime]System.Security.UnverifiableCodeAttribute::.ctor() = ( 01 00 00 00 ) 
.custom instance void System.Runtime.CompilerServices.RefSafetyRulesAttribute::.ctor(int32) = ( 01 00 0B 00 00 00 00 00 ) 
.imagebase 0x10000000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0003       // WINDOWS_CUI
.corflags 0x00000009    //  ILONLY
// Image base: 0x00000251A9B80000


// =============== CLASS MEMBERS DECLARATION ===================

.class private auto ansi sealed beforefieldinit Microsoft.CodeAnalysis.EmbeddedAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ret
  } // end of method EmbeddedAttribute::.ctor

} // end of class Microsoft.CodeAnalysis.EmbeddedAttribute

.class private auto ansi sealed beforefieldinit System.Runtime.CompilerServices.IsUnmanagedAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ret
  } // end of method IsUnmanagedAttribute::.ctor

} // end of class System.Runtime.CompilerServices.IsUnmanagedAttribute

.class private auto ansi sealed beforefieldinit System.Runtime.CompilerServices.NullableAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [System.Runtime]System.AttributeUsageAttribute::.ctor(valuetype [System.Runtime]System.AttributeTargets) = ( 01 00 84 6B 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ...k....T..Allow
                                                                                                                                     4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
                                                                                                                                     72 69 74 65 64 00 )                               // rited.
  .field public initonly uint8[] NullableFlags
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(uint8 A_1) cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldc.i4.1
    IL_0008:  newarr     [System.Runtime]System.Byte
    IL_000d:  dup
    IL_000e:  ldc.i4.0
    IL_000f:  ldarg.1
    IL_0010:  stelem.i1
    IL_0011:  stfld      uint8[] System.Runtime.CompilerServices.NullableAttribute::NullableFlags
    IL_0016:  ret
  } // end of method NullableAttribute::.ctor

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(uint8[] A_1) cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      uint8[] System.Runtime.CompilerServices.NullableAttribute::NullableFlags
    IL_000d:  ret
  } // end of method NullableAttribute::.ctor

} // end of class System.Runtime.CompilerServices.NullableAttribute

.class private auto ansi sealed beforefieldinit System.Runtime.CompilerServices.NullableContextAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [System.Runtime]System.AttributeUsageAttribute::.ctor(valuetype [System.Runtime]System.AttributeTargets) = ( 01 00 4C 14 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ..L.....T..Allow
                                                                                                                                     4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
                                                                                                                                     72 69 74 65 64 00 )                               // rited.
  .field public initonly uint8 Flag
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(uint8 A_1) cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      uint8 System.Runtime.CompilerServices.NullableContextAttribute::Flag
    IL_000d:  ret
  } // end of method NullableContextAttribute::.ctor

} // end of class System.Runtime.CompilerServices.NullableContextAttribute

.class private auto ansi sealed beforefieldinit System.Runtime.CompilerServices.NativeIntegerAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [System.Runtime]System.AttributeUsageAttribute::.ctor(valuetype [System.Runtime]System.AttributeTargets) = ( 01 00 84 6B 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ...k....T..Allow
                                                                                                                                     4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
                                                                                                                                     72 69 74 65 64 00 )                               // rited.
  .field public initonly bool[] TransformFlags
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldc.i4.1
    IL_0008:  newarr     [System.Runtime]System.Boolean
    IL_000d:  dup
    IL_000e:  ldc.i4.0
    IL_000f:  ldc.i4.1
    IL_0010:  stelem.i1
    IL_0011:  stfld      bool[] System.Runtime.CompilerServices.NativeIntegerAttribute::TransformFlags
    IL_0016:  ret
  } // end of method NativeIntegerAttribute::.ctor

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(bool[] A_1) cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      bool[] System.Runtime.CompilerServices.NativeIntegerAttribute::TransformFlags
    IL_000d:  ret
  } // end of method NativeIntegerAttribute::.ctor

} // end of class System.Runtime.CompilerServices.NativeIntegerAttribute

.class private auto ansi sealed beforefieldinit System.Runtime.CompilerServices.RefSafetyRulesAttribute
       extends [System.Runtime]System.Attribute
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void Microsoft.CodeAnalysis.EmbeddedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [System.Runtime]System.AttributeUsageAttribute::.ctor(valuetype [System.Runtime]System.AttributeTargets) = ( 01 00 02 00 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ........T..Allow
                                                                                                                                     4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
                                                                                                                                     72 69 74 65 64 00 )                               // rited.
  .field public initonly int32 Version
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(int32 A_1) cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Attribute::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      int32 System.Runtime.CompilerServices.RefSafetyRulesAttribute::Version
    IL_000d:  ret
  } // end of method RefSafetyRulesAttribute::.ctor

} // end of class System.Runtime.CompilerServices.RefSafetyRulesAttribute

.class public auto ansi beforefieldinit DbgEngExtension.DbgEngCommand
       extends [System.Runtime]System.Object
       implements [System.Runtime]System.IDisposable
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [System.Runtime]System.IDisposable
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass26_0'
         extends [System.Runtime]System.Object
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class [System.Runtime]System.Text.StringBuilder result
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass26_0'::.ctor

    .method assembly hidebysig instance void 
            '<RunCommandWithOutput>b__0'(string text,
                                         valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 'flags') cil managed
    {
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class [System.Runtime]System.Text.StringBuilder DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0'::result
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
      IL_000c:  pop
      IL_000d:  ret
    } // end of method '<>c__DisplayClass26_0'::'<RunCommandWithOutput>b__0'

  } // end of class '<>c__DisplayClass26_0'

  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext _context
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream _redirectedOutput
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .method family hidebysig specialname instance object 
          get_DbgEng() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DbgEng

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient 
          get_DebugClient() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugClient()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugClient

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl 
          get_DebugControl() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugControl()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugControl

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced 
          get_DebugAdvanced() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugAdvanced()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugAdvanced

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects 
          get_DebugSystemObjects() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugSystemObjects()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugSystemObjects

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces 
          get_DebugDataSpaces() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugDataSpaces()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugDataSpaces

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols 
          get_DebugSymbols() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugSymbols()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DebugSymbols

  .method family hidebysig specialname instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget 
          get_DataTarget() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DataTarget()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_DataTarget

  .method family hidebysig specialname instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] 
          get_Runtimes() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_Runtimes()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_Runtimes

  .method family hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] 
          get_RuntimeLoadErrors() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0006:  callvirt   instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_RuntimeLoadErrors()
    IL_000b:  ret
  } // end of method DbgEngCommand::get_RuntimeLoadErrors

  .method family hidebysig specialname rtspecialname 
          instance void  .ctor(native int pUnknown,
                               bool redirectConsoleOutput) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       45 (0x2d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  call       class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::Create(native int)
    IL_000d:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0012:  ldarg.2
    IL_0013:  brfalse.s  IL_002c

    IL_0015:  ldarg.0
    IL_0016:  ldarg.0
    IL_0017:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient DbgEngExtension.DbgEngCommand::get_DebugClient()
    IL_001c:  ldarg.0
    IL_001d:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl DbgEngExtension.DbgEngCommand::get_DebugControl()
    IL_0022:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::.ctor(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient,
                                                                                                                class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl)
    IL_0027:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream DbgEngExtension.DbgEngCommand::_redirectedOutput
    IL_002c:  ret
  } // end of method DbgEngCommand::.ctor

  .method family hidebysig specialname rtspecialname 
          instance void  .ctor(class [System.Runtime]System.IDisposable dbgeng,
                               bool redirectConsoleOutput) cil managed
  {
    // Code size       45 (0x2d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  call       class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::Create(class [System.Runtime]System.IDisposable)
    IL_000d:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0012:  ldarg.2
    IL_0013:  brfalse.s  IL_002c

    IL_0015:  ldarg.0
    IL_0016:  ldarg.0
    IL_0017:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient DbgEngExtension.DbgEngCommand::get_DebugClient()
    IL_001c:  ldarg.0
    IL_001d:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl DbgEngExtension.DbgEngCommand::get_DebugControl()
    IL_0022:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::.ctor(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient,
                                                                                                                class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl)
    IL_0027:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream DbgEngExtension.DbgEngCommand::_redirectedOutput
    IL_002c:  ret
  } // end of method DbgEngCommand::.ctor

  .method family hidebysig specialname rtspecialname 
          instance void  .ctor(class DbgEngExtension.DbgEngCommand cmd) cil managed
  {
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_000d:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext DbgEngExtension.DbgEngCommand::_context
    IL_0012:  ret
  } // end of method DbgEngCommand::.ctor

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  callvirt   instance void DbgEngExtension.DbgEngCommand::DisposeImpl()
    IL_0006:  ldarg.0
    IL_0007:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream DbgEngExtension.DbgEngCommand::_redirectedOutput
    IL_000c:  dup
    IL_000d:  brtrue.s   IL_0011

    IL_000f:  pop
    IL_0010:  ret

    IL_0011:  call       instance void [System.Runtime]System.IO.TextWriter::Dispose()
    IL_0016:  ret
  } // end of method DbgEngCommand::Dispose

  .method family hidebysig instance valuetype [System.Runtime]System.ValueTuple`2<int32,string> 
          RunCommandWithOutput(string command,
                               [opt] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT mask) cil managed
  {
    .param [0]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.TupleElementNamesAttribute::.ctor(string[]) = ( 01 00 02 00 00 00 07 48 52 65 73 75 6C 74 06 4F   // .......HResult.O
                                                                                                                          75 74 70 75 74 00 00 )                            // utput..
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 00 01 00 00 ) 
    .param [2] = uint32(0x00000001)
    // Code size       109 (0x6d)
    .maxstack  4
    .locals init (class DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0' V_0,
             int32 V_1,
             class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder V_2)
    IL_0000:  newobj     instance void DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  newobj     instance void [System.Runtime]System.Text.StringBuilder::.ctor()
    IL_000c:  stfld      class [System.Runtime]System.Text.StringBuilder DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0'::result
    IL_0011:  ldarg.0
    IL_0012:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient DbgEngExtension.DbgEngCommand::get_DebugClient()
    IL_0017:  ldarg.2
    IL_0018:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::.ctor(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT)
    IL_001d:  stloc.2
    .try
    {
      IL_001e:  ldloc.2
      IL_001f:  dup
      IL_0020:  ldfld      class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::OutputReceived
      IL_0025:  ldloc.0
      IL_0026:  ldftn      instance void DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0'::'<RunCommandWithOutput>b__0'(string,
                                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT)
      IL_002c:  newobj     instance void class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT>::.ctor(object,
                                                                                                                                                                    native int)
      IL_0031:  call       class [System.Runtime]System.Delegate [System.Runtime]System.Delegate::Combine(class [System.Runtime]System.Delegate,
                                                                                                          class [System.Runtime]System.Delegate)
      IL_0036:  castclass  class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT>
      IL_003b:  stfld      class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::OutputReceived
      IL_0040:  ldarg.0
      IL_0041:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl DbgEngExtension.DbgEngCommand::get_DebugControl()
      IL_0046:  ldc.i4.0
      IL_0047:  ldarg.1
      IL_0048:  ldc.i4.0
      IL_0049:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Execute(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,
                                                                                                                string,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE)
      IL_004e:  stloc.1
      IL_004f:  leave.s    IL_005b

    }  // end .try
    finally
    {
      IL_0051:  ldloc.2
      IL_0052:  brfalse.s  IL_005a

      IL_0054:  ldloc.2
      IL_0055:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_005a:  endfinally
    }  // end handler
    IL_005b:  ldloc.1
    IL_005c:  ldloc.0
    IL_005d:  ldfld      class [System.Runtime]System.Text.StringBuilder DbgEngExtension.DbgEngCommand/'<>c__DisplayClass26_0'::result
    IL_0062:  callvirt   instance string [System.Runtime]System.Object::ToString()
    IL_0067:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<int32,string>::.ctor(!0,
                                                                                                          !1)
    IL_006c:  ret
  } // end of method DbgEngCommand::RunCommandWithOutput

  .method family hidebysig newslot virtual 
          instance void  DisposeImpl() cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method DbgEngCommand::DisposeImpl

  .property instance object DbgEng()
  {
    .get instance object DbgEngExtension.DbgEngCommand::get_DbgEng()
  } // end of property DbgEngCommand::DbgEng
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
          DebugClient()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient DbgEngExtension.DbgEngCommand::get_DebugClient()
  } // end of property DbgEngCommand::DebugClient
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
          DebugControl()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl DbgEngExtension.DbgEngCommand::get_DebugControl()
  } // end of property DbgEngCommand::DebugControl
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
          DebugAdvanced()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced DbgEngExtension.DbgEngCommand::get_DebugAdvanced()
  } // end of property DbgEngCommand::DebugAdvanced
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
          DebugSystemObjects()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects DbgEngExtension.DbgEngCommand::get_DebugSystemObjects()
  } // end of property DbgEngCommand::DebugSystemObjects
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
          DebugDataSpaces()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces DbgEngExtension.DbgEngCommand::get_DebugDataSpaces()
  } // end of property DbgEngCommand::DebugDataSpaces
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
          DebugSymbols()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols DbgEngExtension.DbgEngCommand::get_DebugSymbols()
  } // end of property DbgEngCommand::DebugSymbols
  .property instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget
          DataTarget()
  {
    .get instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget DbgEngExtension.DbgEngCommand::get_DataTarget()
  } // end of property DbgEngCommand::DataTarget
  .property instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[]
          Runtimes()
  {
    .get instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] DbgEngExtension.DbgEngCommand::get_Runtimes()
  } // end of property DbgEngCommand::Runtimes
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[]
          RuntimeLoadErrors()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] DbgEngExtension.DbgEngCommand::get_RuntimeLoadErrors()
  } // end of property DbgEngCommand::RuntimeLoadErrors
} // end of class DbgEngExtension.DbgEngCommand

.class public auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure
       extends [System.Runtime]System.Object
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private initonly class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo '<Clr>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class [System.Runtime]System.Exception '<Exception>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo clr,
                               class [System.Runtime]System.Exception ex) cil managed
  {
    // Code size       21 (0x15)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  call       instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::set_Clr(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo)
    IL_000d:  ldarg.0
    IL_000e:  ldarg.2
    IL_000f:  call       instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::set_Exception(class [System.Runtime]System.Exception)
    IL_0014:  ret
  } // end of method ClrRuntimeInitFailure::.ctor

  .method public hidebysig specialname instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo 
          get_Clr() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::'<Clr>k__BackingField'
    IL_0006:  ret
  } // end of method ClrRuntimeInitFailure::get_Clr

  .method assembly hidebysig specialname 
          instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) 
          set_Clr(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo 'value') cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::'<Clr>k__BackingField'
    IL_0007:  ret
  } // end of method ClrRuntimeInitFailure::set_Clr

  .method public hidebysig specialname instance class [System.Runtime]System.Exception 
          get_Exception() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [System.Runtime]System.Exception Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::'<Exception>k__BackingField'
    IL_0006:  ret
  } // end of method ClrRuntimeInitFailure::get_Exception

  .method assembly hidebysig specialname 
          instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) 
          set_Exception(class [System.Runtime]System.Exception 'value') cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      class [System.Runtime]System.Exception Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::'<Exception>k__BackingField'
    IL_0007:  ret
  } // end of method ClrRuntimeInitFailure::set_Exception

  .property instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo
          Clr()
  {
    .get instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::get_Clr()
    .set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::set_Clr(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo)
  } // end of property ClrRuntimeInitFailure::Clr
  .property instance class [System.Runtime]System.Exception
          Exception()
  {
    .get instance class [System.Runtime]System.Exception Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::get_Exception()
    .set instance void modreq([System.Runtime]System.Runtime.CompilerServices.IsExternalInit) Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::set_Exception(class [System.Runtime]System.Exception)
  } // end of property ClrRuntimeInitFailure::Exception
} // end of class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure

.class public auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader
       extends [System.Runtime]System.Object
       implements [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IDataReader,
                  [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IMemoryReader,
                  [System.Runtime]System.IDisposable,
                  [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataReaders.Implementation.IThreadReader
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IDataReader
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IMemoryReader
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [System.Runtime]System.IDisposable
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataReaders.Implementation.IThreadReader
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private static literal string VersionString = "@(#)Version "
  .field private initonly class [System.Runtime]System.IDisposable _dbgeng
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient '<DebugClient>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl '<DebugControl>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces '<DebugDataSpaces>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced '<DebugAdvanced>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols '<DebugSymbols>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects '<DebugSystemObjects>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool _disposed
  .field private class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> _modules
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 02 01 00 00 ) 
  .field private valuetype [System.Runtime]System.Nullable`1<int32> _pointerSize
  .field private valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture> _architecture
  .field private initonly string '<DisplayName>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient 
          get_DebugClient() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugClient>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugClient

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl 
          get_DebugControl() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugControl>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugControl

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces 
          get_DebugDataSpaces() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugDataSpaces>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugDataSpaces

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced 
          get_DebugAdvanced() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugAdvanced>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugAdvanced

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols 
          get_DebugSymbols() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSymbols>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugSymbols

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects 
          get_DebugSystemObjects() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSystemObjects>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DebugSystemObjects

  .method public hidebysig newslot specialname virtual final 
          instance string  get_DisplayName() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DisplayName>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngIDataReader::get_DisplayName

  .method public hidebysig newslot specialname virtual final 
          instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform 
          get_TargetPlatform() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_0006:  callvirt   instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_OSPlatform()
    IL_000b:  ret
  } // end of method DbgEngIDataReader::get_TargetPlatform

  .method public hidebysig static class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget 
          CreateDataTarget(native int pDebugClient) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::.ctor(native int)
    IL_0006:  newobj     instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.CustomDataTarget::.ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IDataReader)
    IL_000b:  newobj     instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget::.ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.CustomDataTarget)
    IL_0010:  ret
  } // end of method DbgEngIDataReader::CreateDataTarget

  .method public hidebysig static class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget 
          CreateDataTarget(object dbgeng) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::.ctor(object)
    IL_0006:  newobj     instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.CustomDataTarget::.ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IDataReader)
    IL_000b:  newobj     instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget::.ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.CustomDataTarget)
    IL_0010:  ret
  } // end of method DbgEngIDataReader::CreateDataTarget

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(object dbgeng) cil managed
  {
    // Code size       134 (0x86)
    .maxstack  4
    .locals init (valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_0)
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldloca.s   V_0
    IL_0009:  ldc.i4.s   15
    IL_000b:  ldc.i4.1
    IL_000c:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_0011:  ldloca.s   V_0
    IL_0013:  ldstr      "DbgEng, DbgEng="
    IL_0018:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_001d:  ldloca.s   V_0
    IL_001f:  ldarg.1
    IL_0020:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<object>(!!0)
    IL_0025:  ldloca.s   V_0
    IL_0027:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_002c:  stfld      string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DisplayName>k__BackingField'
    IL_0031:  ldarg.0
    IL_0032:  ldarg.1
    IL_0033:  isinst     [System.Runtime]System.IDisposable
    IL_0038:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_003d:  ldarg.0
    IL_003e:  ldarg.1
    IL_003f:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_0044:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugClient>k__BackingField'
    IL_0049:  ldarg.0
    IL_004a:  ldarg.1
    IL_004b:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_0050:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugControl>k__BackingField'
    IL_0055:  ldarg.0
    IL_0056:  ldarg.1
    IL_0057:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_005c:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugDataSpaces>k__BackingField'
    IL_0061:  ldarg.0
    IL_0062:  ldarg.1
    IL_0063:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_0068:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugAdvanced>k__BackingField'
    IL_006d:  ldarg.0
    IL_006e:  ldarg.1
    IL_006f:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_0074:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSymbols>k__BackingField'
    IL_0079:  ldarg.0
    IL_007a:  ldarg.1
    IL_007b:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_0080:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSystemObjects>k__BackingField'
    IL_0085:  ret
  } // end of method DbgEngIDataReader::.ctor

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(native int pDebugClient) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       183 (0xb7)
    .maxstack  4
    .locals init (valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_0)
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.1
    IL_0007:  brtrue.s   IL_0014

    IL_0009:  ldstr      "pDebugClient"
    IL_000e:  newobj     instance void [System.Runtime]System.ArgumentNullException::.ctor(string)
    IL_0013:  throw

    IL_0014:  ldarg.0
    IL_0015:  ldloca.s   V_0
    IL_0017:  ldc.i4.s   21
    IL_0019:  ldc.i4.1
    IL_001a:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_001f:  ldloca.s   V_0
    IL_0021:  ldstr      "DbgEng, IDebugClient="
    IL_0026:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_002b:  ldloca.s   V_0
    IL_002d:  ldarg.1
    IL_002e:  ldstr      "x"
    IL_0033:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<native int>(!!0,
                                                                                                                                                     string)
    IL_0038:  ldloca.s   V_0
    IL_003a:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_003f:  stfld      string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DisplayName>k__BackingField'
    IL_0044:  ldarg.0
    IL_0045:  ldarg.1
    IL_0046:  call       class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::Create(native int)
    IL_004b:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0050:  ldarg.0
    IL_0051:  ldarg.0
    IL_0052:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0057:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_005c:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugClient>k__BackingField'
    IL_0061:  ldarg.0
    IL_0062:  ldarg.0
    IL_0063:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0068:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_006d:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugControl>k__BackingField'
    IL_0072:  ldarg.0
    IL_0073:  ldarg.0
    IL_0074:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0079:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_007e:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugDataSpaces>k__BackingField'
    IL_0083:  ldarg.0
    IL_0084:  ldarg.0
    IL_0085:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_008a:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_008f:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugAdvanced>k__BackingField'
    IL_0094:  ldarg.0
    IL_0095:  ldarg.0
    IL_0096:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_009b:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_00a0:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSymbols>k__BackingField'
    IL_00a5:  ldarg.0
    IL_00a6:  ldarg.0
    IL_00a7:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_00ac:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_00b1:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSystemObjects>k__BackingField'
    IL_00b6:  ret
  } // end of method DbgEngIDataReader::.ctor

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(string dumpFile) cil managed
  {
    // Code size       261 (0x105)
    .maxstack  3
    .locals init (valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult V_0)
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.1
    IL_0007:  call       bool [System.Runtime]System.IO.File::Exists(string)
    IL_000c:  brtrue.s   IL_0015

    IL_000e:  ldarg.1
    IL_000f:  newobj     instance void [System.Runtime]System.IO.FileNotFoundException::.ctor(string)
    IL_0014:  throw

    IL_0015:  ldarg.0
    IL_0016:  ldarg.1
    IL_0017:  stfld      string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DisplayName>k__BackingField'
    IL_001c:  ldarg.0
    IL_001d:  ldnull
    IL_001e:  call       class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::Create(string)
    IL_0023:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0028:  ldarg.0
    IL_0029:  ldarg.0
    IL_002a:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_002f:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_0034:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSystemObjects>k__BackingField'
    IL_0039:  ldarg.0
    IL_003a:  ldarg.0
    IL_003b:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0040:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_0045:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugClient>k__BackingField'
    IL_004a:  ldarg.0
    IL_004b:  ldarg.0
    IL_004c:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0051:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_0056:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugControl>k__BackingField'
    IL_005b:  ldarg.0
    IL_005c:  ldarg.0
    IL_005d:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0062:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_0067:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugDataSpaces>k__BackingField'
    IL_006c:  ldarg.0
    IL_006d:  ldarg.0
    IL_006e:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0073:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_0078:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugAdvanced>k__BackingField'
    IL_007d:  ldarg.0
    IL_007e:  ldarg.0
    IL_007f:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0084:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_0089:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSymbols>k__BackingField'
    IL_008e:  ldarg.0
    IL_008f:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugClient()
    IL_0094:  ldarg.1
    IL_0095:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::OpenDumpFile(string)
    IL_009a:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_009f:  stloc.0
    IL_00a0:  ldloc.0
    IL_00a1:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00a6:  brfalse.s  IL_00e0

    IL_00a8:  ldloc.0
    IL_00a9:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00ae:  ldc.i4     0x80070057
    IL_00b3:  beq.s      IL_00c2

    IL_00b5:  ldloc.0
    IL_00b6:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00bb:  ldc.i4     0xd000011e
    IL_00c0:  bne.un.s   IL_00d8

    IL_00c2:  ldstr      "'"
    IL_00c7:  ldarg.1
    IL_00c8:  ldstr      "' is not a crash dump."
    IL_00cd:  call       string [System.Runtime]System.String::Concat(string,
                                                                      string,
                                                                      string)
    IL_00d2:  newobj     instance void [System.Runtime]System.IO.InvalidDataException::.ctor(string)
    IL_00d7:  throw

    IL_00d8:  ldarg.1
    IL_00d9:  ldloc.0
    IL_00da:  call       class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrDiagnosticsException Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::CreateExceptionFromDumpFile(string,
                                                                                                                                                                                                                  valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00df:  throw

    IL_00e0:  ldarg.0
    IL_00e1:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_00e6:  ldsfld     valuetype [System.Runtime]System.TimeSpan [System.Runtime]System.TimeSpan::MaxValue
    IL_00eb:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::WaitForEvent(valuetype [System.Runtime]System.TimeSpan)
    IL_00f0:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_00f5:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00fa:  brtrue.s   IL_0104

    IL_00fc:  ldarg.1
    IL_00fd:  ldloc.0
    IL_00fe:  call       class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrDiagnosticsException Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::CreateExceptionFromDumpFile(string,
                                                                                                                                                                                                                  valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0103:  throw

    IL_0104:  ret
  } // end of method DbgEngIDataReader::.ctor

  .method private hidebysig static class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrDiagnosticsException 
          CreateExceptionFromDumpFile(string dumpFile,
                                      valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult hr) cil managed
  {
    // Code size       66 (0x42)
    .maxstack  4
    .locals init (valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_0)
    IL_0000:  ldloca.s   V_0
    IL_0002:  ldc.i4.s   36
    IL_0004:  ldc.i4.1
    IL_0005:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_000a:  ldloca.s   V_0
    IL_000c:  ldstr      "Could not load crash dump, HRESULT: "
    IL_0011:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_0016:  ldloca.s   V_0
    IL_0018:  ldarg.1
    IL_0019:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult>(!!0)
    IL_001e:  ldloca.s   V_0
    IL_0020:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0025:  ldarg.1
    IL_0026:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_002b:  newobj     instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrDiagnosticsException::.ctor(string,
                                                                                                                                   int32)
    IL_0030:  dup
    IL_0031:  callvirt   instance class [System.Runtime]System.Collections.IDictionary [System.Runtime]System.Exception::get_Data()
    IL_0036:  ldstr      "DumpFile"
    IL_003b:  ldarg.0
    IL_003c:  callvirt   instance void [System.Runtime]System.Collections.IDictionary::set_Item(object,
                                                                                                object)
    IL_0041:  ret
  } // end of method DbgEngIDataReader::CreateExceptionFromDumpFile

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(int32 processId,
                               valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH attach,
                               valuetype [System.Runtime]System.TimeSpan timeout) cil managed
  {
    // Code size       349 (0x15d)
    .maxstack  4
    .locals init (valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult V_0,
             valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_1)
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldloca.s   V_1
    IL_0009:  ldc.i4.0
    IL_000a:  ldc.i4.1
    IL_000b:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_0010:  ldloca.s   V_1
    IL_0012:  ldarg.1
    IL_0013:  ldstr      "x"
    IL_0018:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<int32>(!!0,
                                                                                                                                                string)
    IL_001d:  ldloca.s   V_1
    IL_001f:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0024:  stfld      string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DisplayName>k__BackingField'
    IL_0029:  ldarg.0
    IL_002a:  ldnull
    IL_002b:  call       class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::Create(string)
    IL_0030:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0035:  ldarg.0
    IL_0036:  ldarg.0
    IL_0037:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_003c:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_0041:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSystemObjects>k__BackingField'
    IL_0046:  ldarg.0
    IL_0047:  ldarg.0
    IL_0048:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_004d:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_0052:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugClient>k__BackingField'
    IL_0057:  ldarg.0
    IL_0058:  ldarg.0
    IL_0059:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_005e:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_0063:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugControl>k__BackingField'
    IL_0068:  ldarg.0
    IL_0069:  ldarg.0
    IL_006a:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_006f:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_0074:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugDataSpaces>k__BackingField'
    IL_0079:  ldarg.0
    IL_007a:  ldarg.0
    IL_007b:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0080:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_0085:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugAdvanced>k__BackingField'
    IL_008a:  ldarg.0
    IL_008b:  ldarg.0
    IL_008c:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0091:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_0096:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::'<DebugSymbols>k__BackingField'
    IL_009b:  ldarg.0
    IL_009c:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_00a1:  ldc.i4.s   32
    IL_00a3:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::AddEngineOptions(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT)
    IL_00a8:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_00ad:  stloc.0
    IL_00ae:  ldloc.0
    IL_00af:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00b4:  brfalse.s  IL_00c9

    IL_00b6:  ldarg.0
    IL_00b7:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugClient()
    IL_00bc:  ldarg.1
    IL_00bd:  ldarg.2
    IL_00be:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::AttachProcess(int32,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH)
    IL_00c3:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_00c8:  stloc.0
    IL_00c9:  ldloc.0
    IL_00ca:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00cf:  brfalse.s  IL_00e3

    IL_00d1:  ldarg.0
    IL_00d2:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_00d7:  ldarg.3
    IL_00d8:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::WaitForEvent(valuetype [System.Runtime]System.TimeSpan)
    IL_00dd:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_00e2:  stloc.0
    IL_00e3:  ldloc.0
    IL_00e4:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00e9:  ldc.i4.1
    IL_00ea:  bne.un.s   IL_00f7

    IL_00ec:  ldstr      "Break in did not occur within the allotted timeout."
    IL_00f1:  newobj     instance void [System.Runtime]System.TimeoutException::.ctor(string)
    IL_00f6:  throw

    IL_00f7:  ldloc.0
    IL_00f8:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_00fd:  brfalse.s  IL_015c

    IL_00ff:  ldloca.s   V_0
    IL_0101:  call       instance int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::get_Value()
    IL_0106:  ldc.i4     0xd00000bb
    IL_010b:  bne.un.s   IL_0118

    IL_010d:  ldstr      "Mismatched architecture between this process and t"
    + "he target process."
    IL_0112:  newobj     instance void [System.Runtime]System.InvalidOperationException::.ctor(string)
    IL_0117:  throw

    IL_0118:  ldloca.s   V_1
    IL_011a:  ldc.i4.s   41
    IL_011c:  ldc.i4.2
    IL_011d:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_0122:  ldloca.s   V_1
    IL_0124:  ldstr      "Could not attach to process "
    IL_0129:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_012e:  ldloca.s   V_1
    IL_0130:  ldarg.1
    IL_0131:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<int32>(!!0)
    IL_0136:  ldloca.s   V_1
    IL_0138:  ldstr      ", HRESULT: 0x"
    IL_013d:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_0142:  ldloca.s   V_1
    IL_0144:  ldloc.0
    IL_0145:  ldstr      "x"
    IL_014a:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult>(!!0,
                                                                                                                                                                                                                                   string)
    IL_014f:  ldloca.s   V_1
    IL_0151:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0156:  newobj     instance void [System.Runtime]System.ArgumentException::.ctor(string)
    IL_015b:  throw

    IL_015c:  ret
  } // end of method DbgEngIDataReader::.ctor

  .method family hidebysig virtual instance void 
          Finalize() cil managed
  {
    .override [System.Runtime]System.Object::Finalize
    // Code size       17 (0x11)
    .maxstack  2
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldc.i4.0
      IL_0002:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::Dispose(bool)
      IL_0007:  leave.s    IL_0010

    }  // end .try
    finally
    {
      IL_0009:  ldarg.0
      IL_000a:  call       instance void [System.Runtime]System.Object::Finalize()
      IL_000f:  endfinally
    }  // end handler
    IL_0010:  ret
  } // end of method DbgEngIDataReader::Finalize

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.1
    IL_0002:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::Dispose(bool)
    IL_0007:  ldarg.0
    IL_0008:  call       void [System.Runtime]System.GC::SuppressFinalize(object)
    IL_000d:  ret
  } // end of method DbgEngIDataReader::Dispose

  .method private hidebysig instance void 
          Dispose(bool disposing) cil managed
  {
    // Code size       61 (0x3d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_disposed
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_disposed
    IL_0010:  ldarg.1
    IL_0011:  brfalse.s  IL_003c

    IL_0013:  ldarg.0
    IL_0014:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugClient()
    IL_0019:  ldc.i4.2
    IL_001a:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::EndSession(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END)
    IL_001f:  pop
    IL_0020:  ldarg.0
    IL_0021:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugClient()
    IL_0026:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::DetachProcesses()
    IL_002b:  pop
    IL_002c:  ldarg.0
    IL_002d:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_dbgeng
    IL_0032:  dup
    IL_0033:  brtrue.s   IL_0037

    IL_0035:  pop
    IL_0036:  ret

    IL_0037:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
    IL_003c:  ret
  } // end of method DbgEngIDataReader::Dispose

  .method public hidebysig newslot specialname virtual final 
          instance bool  get_IsThreadSafe() cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method DbgEngIDataReader::get_IsThreadSafe

  .method public hidebysig newslot specialname virtual final 
          instance int32  get_ProcessId() cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
    IL_0006:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_ProcessSystemId()
    IL_000b:  ret
  } // end of method DbgEngIDataReader::get_ProcessId

  .method public hidebysig newslot specialname virtual final 
          instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture 
          get_Architecture() cil managed
  {
    // Code size       142 (0x8e)
    .maxstack  2
    .locals init (valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture V_0,
             valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture V_1,
             valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture V_2,
             valuetype [System.Runtime]System.Reflection.ImageFileMachine V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldflda     valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_architecture
    IL_0006:  call       instance !0 valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture>::GetValueOrDefault()
    IL_000b:  stloc.0
    IL_000c:  ldarg.0
    IL_000d:  ldflda     valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_architecture
    IL_0012:  call       instance bool valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture>::get_HasValue()
    IL_0017:  brfalse.s  IL_001d

    IL_0019:  ldloc.0
    IL_001a:  stloc.1
    IL_001b:  br.s       IL_008c

    IL_001d:  ldarg.0
    IL_001e:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_0023:  callvirt   instance valuetype [System.Runtime]System.Reflection.ImageFileMachine Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_CpuType()
    IL_0028:  stloc.3
    IL_0029:  ldloc.3
    IL_002a:  ldc.i4     0x1c4
    IL_002f:  bgt.s      IL_004b

    IL_0031:  ldloc.3
    IL_0032:  ldc.i4     0x14c
    IL_0037:  beq.s      IL_0065

    IL_0039:  ldloc.3
    IL_003a:  ldc.i4     0x1c2
    IL_003f:  beq.s      IL_006d

    IL_0041:  ldloc.3
    IL_0042:  ldc.i4     0x1c4
    IL_0047:  beq.s      IL_006d

    IL_0049:  br.s       IL_007a

    IL_004b:  ldloc.3
    IL_004c:  ldc.i4     0x5064
    IL_0051:  beq.s      IL_0075

    IL_0053:  ldloc.3
    IL_0054:  ldc.i4     0x8664
    IL_0059:  beq.s      IL_0069

    IL_005b:  ldloc.3
    IL_005c:  ldc.i4     0xaa64
    IL_0061:  beq.s      IL_0071

    IL_0063:  br.s       IL_007a

    IL_0065:  ldc.i4.0
    IL_0066:  stloc.2
    IL_0067:  br.s       IL_007c

    IL_0069:  ldc.i4.1
    IL_006a:  stloc.2
    IL_006b:  br.s       IL_007c

    IL_006d:  ldc.i4.2
    IL_006e:  stloc.2
    IL_006f:  br.s       IL_007c

    IL_0071:  ldc.i4.3
    IL_0072:  stloc.2
    IL_0073:  br.s       IL_007c

    IL_0075:  ldc.i4.s   9
    IL_0077:  stloc.2
    IL_0078:  br.s       IL_007c

    IL_007a:  ldc.i4.m1
    IL_007b:  stloc.2
    IL_007c:  ldloc.2
    IL_007d:  stloc.0
    IL_007e:  ldarg.0
    IL_007f:  ldloc.0
    IL_0080:  newobj     instance void valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture>::.ctor(!0)
    IL_0085:  stfld      valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_architecture
    IL_008a:  ldloc.0
    IL_008b:  stloc.1
    IL_008c:  ldloc.1
    IL_008d:  ret
  } // end of method DbgEngIDataReader::get_Architecture

  .method public hidebysig newslot specialname virtual final 
          instance int32  get_PointerSize() cil managed
  {
    // Code size       53 (0x35)
    .maxstack  2
    .locals init (int32 V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldflda     valuetype [System.Runtime]System.Nullable`1<int32> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_pointerSize
    IL_0006:  call       instance !0 valuetype [System.Runtime]System.Nullable`1<int32>::GetValueOrDefault()
    IL_000b:  stloc.0
    IL_000c:  ldarg.0
    IL_000d:  ldflda     valuetype [System.Runtime]System.Nullable`1<int32> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_pointerSize
    IL_0012:  call       instance bool valuetype [System.Runtime]System.Nullable`1<int32>::get_HasValue()
    IL_0017:  brtrue.s   IL_0033

    IL_0019:  ldarg.0
    IL_001a:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
    IL_001f:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_PointerSize()
    IL_0024:  stloc.0
    IL_0025:  ldarg.0
    IL_0026:  ldloc.0
    IL_0027:  newobj     instance void valuetype [System.Runtime]System.Nullable`1<int32>::.ctor(!0)
    IL_002c:  stfld      valuetype [System.Runtime]System.Nullable`1<int32> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_pointerSize
    IL_0031:  ldloc.0
    IL_0032:  ret

    IL_0033:  ldloc.0
    IL_0034:  ret
  } // end of method DbgEngIDataReader::get_PointerSize

  .method public hidebysig newslot virtual final 
          instance void  FlushCachedData() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldnull
    IL_0002:  stfld      class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_modules
    IL_0007:  ret
  } // end of method DbgEngIDataReader::FlushCachedData

  .method public hidebysig newslot virtual final 
          instance bool  GetThreadContext(uint32 systemId,
                                          uint32 contextFlags,
                                          valuetype [System.Runtime]System.Span`1<uint8> context) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    // Code size       81 (0x51)
    .maxstack  3
    .locals init (int32 V_0,
             int32 V_1,
             bool V_2)
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
    IL_0006:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_CurrentThreadId()
    IL_000b:  stloc.0
    .try
    {
      IL_000c:  ldarg.0
      IL_000d:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0012:  ldarg.1
      IL_0013:  ldloca.s   V_1
      IL_0015:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetThreadIdBySystemId(int32,
                                                                                                                                    int32&)
      IL_001a:  ldc.i4.0
      IL_001b:  bge.s      IL_0021

      IL_001d:  ldc.i4.0
      IL_001e:  stloc.2
      IL_001f:  leave.s    IL_004f

      IL_0021:  ldarg.0
      IL_0022:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0027:  ldloc.1
      IL_0028:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId(int32)
      IL_002d:  ldarg.0
      IL_002e:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugAdvanced()
      IL_0033:  ldarg.3
      IL_0034:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced::GetThreadContext(valuetype [System.Runtime]System.Span`1<uint8>)
      IL_0039:  ldc.i4.0
      IL_003a:  clt
      IL_003c:  ldc.i4.0
      IL_003d:  ceq
      IL_003f:  stloc.2
      IL_0040:  leave.s    IL_004f

    }  // end .try
    finally
    {
      IL_0042:  ldarg.0
      IL_0043:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0048:  ldloc.0
      IL_0049:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId(int32)
      IL_004e:  endfinally
    }  // end handler
    IL_004f:  ldloc.2
    IL_0050:  ret
  } // end of method DbgEngIDataReader::GetThreadContext

  .method private hidebysig instance uint64[] 
          GetImageBases() cil managed
  {
    // Code size       110 (0x6e)
    .maxstack  4
    .locals init (int32 V_0,
             int32 V_1,
             uint64[] V_2,
             int32 V_3,
             int32 V_4,
             uint64 V_5)
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
    IL_0006:  ldloca.s   V_0
    IL_0008:  ldloca.s   V_3
    IL_000a:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetNumberModules(int32&,
                                                                                                                       int32&)
    IL_000f:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0014:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0019:  brtrue.s   IL_0021

    IL_001b:  call       !!0[] [System.Runtime]System.Array::Empty<uint64>()
    IL_0020:  ret

    IL_0021:  ldc.i4.0
    IL_0022:  stloc.1
    IL_0023:  ldloc.0
    IL_0024:  newarr     [System.Runtime]System.UInt64
    IL_0029:  stloc.2
    IL_002a:  ldc.i4.0
    IL_002b:  stloc.s    V_4
    IL_002d:  br.s       IL_0059

    IL_002f:  ldarg.0
    IL_0030:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
    IL_0035:  ldloc.s    V_4
    IL_0037:  ldloca.s   V_5
    IL_0039:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetImageBase(int32,
                                                                                                                   uint64&)
    IL_003e:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0043:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0048:  brfalse.s  IL_0053

    IL_004a:  ldloc.2
    IL_004b:  ldloc.1
    IL_004c:  dup
    IL_004d:  ldc.i4.1
    IL_004e:  add
    IL_004f:  stloc.1
    IL_0050:  ldloc.s    V_5
    IL_0052:  stelem.i8
    IL_0053:  ldloc.s    V_4
    IL_0055:  ldc.i4.1
    IL_0056:  add
    IL_0057:  stloc.s    V_4
    IL_0059:  ldloc.s    V_4
    IL_005b:  ldloc.0
    IL_005c:  blt.s      IL_002f

    IL_005e:  ldloc.1
    IL_005f:  ldloc.2
    IL_0060:  ldlen
    IL_0061:  conv.i4
    IL_0062:  bge.s      IL_006c

    IL_0064:  ldloca.s   V_2
    IL_0066:  ldloc.1
    IL_0067:  call       void [System.Runtime]System.Array::Resize<uint64>(!!0[]&,
                                                                           int32)
    IL_006c:  ldloc.2
    IL_006d:  ret
  } // end of method DbgEngIDataReader::GetImageBases

  .method public hidebysig newslot virtual final 
          instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> 
          EnumerateModules() cil managed
  {
    // Code size       241 (0xf1)
    .maxstack  6
    .locals init (uint64[] V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS[] V_1,
             class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> V_2,
             int32 V_3,
             string V_4,
             class [System.Runtime]System.Version V_5,
             class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo V_6)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_modules
    IL_0006:  brfalse.s  IL_000f

    IL_0008:  ldarg.0
    IL_0009:  ldfld      class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_modules
    IL_000e:  ret

    IL_000f:  ldarg.0
    IL_0010:  call       instance uint64[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::GetImageBases()
    IL_0015:  stloc.0
    IL_0016:  ldloc.0
    IL_0017:  ldlen
    IL_0018:  brtrue.s   IL_0020

    IL_001a:  call       class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0> [System.Linq]System.Linq.Enumerable::Empty<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo>()
    IL_001f:  ret

    IL_0020:  ldloc.0
    IL_0021:  ldlen
    IL_0022:  conv.i4
    IL_0023:  newarr     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS
    IL_0028:  stloc.1
    IL_0029:  newobj     instance void class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo>::.ctor()
    IL_002e:  stloc.2
    IL_002f:  ldarg.0
    IL_0030:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
    IL_0035:  ldloc.0
    IL_0036:  call       valuetype [System.Runtime]System.ReadOnlySpan`1<!0> valuetype [System.Runtime]System.ReadOnlySpan`1<uint64>::op_Implicit(!0[])
    IL_003b:  ldloc.1
    IL_003c:  call       valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS>::op_Implicit(!0[])
    IL_0041:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleParameters(valuetype [System.Runtime]System.ReadOnlySpan`1<uint64>,
                                                                                                                          valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS>)
    IL_0046:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_004b:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0050:  brfalse    IL_00e8

    IL_0055:  ldc.i4.0
    IL_0056:  stloc.3
    IL_0057:  br         IL_00df

    IL_005c:  ldarg.0
    IL_005d:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
    IL_0062:  ldc.i4.0
    IL_0063:  ldloc.0
    IL_0064:  ldloc.3
    IL_0065:  ldelem.i8
    IL_0066:  ldloca.s   V_4
    IL_0068:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleName(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,
                                                                                                                    uint64,
                                                                                                                    string&)
    IL_006d:  pop
    IL_006e:  ldnull
    IL_006f:  stloc.s    V_5
    IL_0071:  ldarg.0
    IL_0072:  call       instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_TargetPlatform()
    IL_0077:  call       valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::get_Windows()
    IL_007c:  call       bool [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::op_Equality(valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform,
                                                                                                                                        valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform)
    IL_0081:  brtrue.s   IL_0092

    IL_0083:  ldloc.s    V_4
    IL_0085:  ldstr      "libcoreclr"
    IL_008a:  ldc.i4.5
    IL_008b:  callvirt   instance bool [System.Runtime]System.String::Contains(string,
                                                                               valuetype [System.Runtime]System.StringComparison)
    IL_0090:  brfalse.s  IL_00a8

    IL_0092:  ldarg.0
    IL_0093:  ldloc.0
    IL_0094:  ldloc.3
    IL_0095:  ldelem.i8
    IL_0096:  ldloc.1
    IL_0097:  ldloc.3
    IL_0098:  ldelema    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS
    IL_009d:  ldfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS::Size
    IL_00a2:  call       instance class [System.Runtime]System.Version Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::GetVersionInfo(uint64,
                                                                                                                                                        uint32)
    IL_00a7:  pop
    IL_00a8:  ldarg.0
    IL_00a9:  ldloc.0
    IL_00aa:  ldloc.3
    IL_00ab:  ldelem.i8
    IL_00ac:  ldloc.s    V_4
    IL_00ae:  ldloc.1
    IL_00af:  ldloc.3
    IL_00b0:  ldelema    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS
    IL_00b5:  ldfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS::Size
    IL_00ba:  ldloc.1
    IL_00bb:  ldloc.3
    IL_00bc:  ldelema    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS
    IL_00c1:  ldfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS::TimeDateStamp
    IL_00c6:  ldloc.s    V_5
    IL_00c8:  call       class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo::TryCreate(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.IDataReader,
                                                                                                                                                                                          uint64,
                                                                                                                                                                                          string,
                                                                                                                                                                                          int32,
                                                                                                                                                                                          int32,
                                                                                                                                                                                          class [System.Runtime]System.Version)
    IL_00cd:  stloc.s    V_6
    IL_00cf:  ldloc.s    V_6
    IL_00d1:  brfalse.s  IL_00db

    IL_00d3:  ldloc.2
    IL_00d4:  ldloc.s    V_6
    IL_00d6:  callvirt   instance void class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo>::Add(!0)
    IL_00db:  ldloc.3
    IL_00dc:  ldc.i4.1
    IL_00dd:  add
    IL_00de:  stloc.3
    IL_00df:  ldloc.3
    IL_00e0:  ldloc.0
    IL_00e1:  ldlen
    IL_00e2:  conv.i4
    IL_00e3:  blt        IL_005c

    IL_00e8:  ldarg.0
    IL_00e9:  ldloc.2
    IL_00ea:  stfld      class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ModuleInfo> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::_modules
    IL_00ef:  ldloc.2
    IL_00f0:  ret
  } // end of method DbgEngIDataReader::EnumerateModules

  .method public hidebysig newslot virtual final 
          instance int32  Read(uint64 address,
                               valuetype [System.Runtime]System.Span`1<uint8> buffer) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    // Code size       21 (0x15)
    .maxstack  4
    .locals init (int32 V_0)
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugDataSpaces()
    IL_0006:  ldarg.1
    IL_0007:  ldarg.2
    IL_0008:  ldloca.s   V_0
    IL_000a:  callvirt   instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::ReadVirtual(uint64,
                                                                                                                    valuetype [System.Runtime]System.Span`1<uint8>,
                                                                                                                    int32&)
    IL_000f:  brtrue.s   IL_0013

    IL_0011:  ldc.i4.0
    IL_0012:  ret

    IL_0013:  ldloc.0
    IL_0014:  ret
  } // end of method DbgEngIDataReader::Read

  .method public hidebysig instance class [System.Runtime]System.Version 
          GetVersionInfo(uint64 baseAddress,
                         uint32 moduleSize) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       376 (0x178)
    .maxstack  6
    .locals init (int32 V_0,
             uint8[] V_1,
             int32 V_2,
             int32 V_3,
             int32 V_4,
             class [System.Runtime]System.Version V_5,
             uint8[] V_6,
             uint64 V_7,
             uint8[] V_8,
             valuetype [System.Runtime]System.Span`1<uint8> V_9,
             int32 V_10,
             string V_11,
             int32 V_12)
    IL_0000:  ldarg.0
    IL_0001:  call       instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_TargetPlatform()
    IL_0006:  call       valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::get_Windows()
    IL_000b:  call       bool [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::op_Equality(valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform,
                                                                                                                                        valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform)
    IL_0010:  brfalse    IL_00ba

    IL_0015:  ldarg.0
    IL_0016:  ldarg.1
    IL_0017:  ldloca.s   V_0
    IL_0019:  call       instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::FindModuleIndex(uint64,
                                                                                                                         int32&)
    IL_001e:  brtrue.s   IL_0022

    IL_0020:  ldnull
    IL_0021:  ret

    IL_0022:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::get_Shared()
    IL_0027:  ldc.i4     0x100
    IL_002c:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::Rent(int32)
    IL_0031:  stloc.1
    .try
    {
      IL_0032:  ldarg.0
      IL_0033:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
      IL_0038:  ldloc.0
      IL_0039:  ldarg.1
      IL_003a:  ldstr      bytearray (5C 00 5C 00 00 00 )                               // \.\...
      IL_003f:  ldloc.1
      IL_0040:  call       valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<uint8>::op_Implicit(!0[])
      IL_0045:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleVersionInformation(int32,
                                                                                                                                    uint64,
                                                                                                                                    string,
                                                                                                                                    valuetype [System.Runtime]System.Span`1<uint8>)
      IL_004a:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
      IL_004f:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_0054:  brtrue.s   IL_0062

      IL_0056:  newobj     instance void [System.Runtime]System.Version::.ctor()
      IL_005b:  stloc.s    V_5
      IL_005d:  leave      IL_0175

      IL_0062:  ldloc.1
      IL_0063:  ldc.i4.8
      IL_0064:  ldelema    [System.Runtime]System.Byte
      IL_0069:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,uint16>(!!0&)
      IL_006e:  ldind.u2
      IL_006f:  stloc.2
      IL_0070:  ldloc.1
      IL_0071:  ldc.i4.s   10
      IL_0073:  ldelema    [System.Runtime]System.Byte
      IL_0078:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,uint16>(!!0&)
      IL_007d:  ldind.u2
      IL_007e:  ldloc.1
      IL_007f:  ldc.i4.s   12
      IL_0081:  ldelema    [System.Runtime]System.Byte
      IL_0086:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,uint16>(!!0&)
      IL_008b:  ldind.u2
      IL_008c:  stloc.3
      IL_008d:  ldloc.1
      IL_008e:  ldc.i4.s   14
      IL_0090:  ldelema    [System.Runtime]System.Byte
      IL_0095:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,uint16>(!!0&)
      IL_009a:  ldind.u2
      IL_009b:  stloc.s    V_4
      IL_009d:  ldloc.2
      IL_009e:  ldloc.s    V_4
      IL_00a0:  ldloc.3
      IL_00a1:  newobj     instance void [System.Runtime]System.Version::.ctor(int32,
                                                                               int32,
                                                                               int32,
                                                                               int32)
      IL_00a6:  stloc.s    V_5
      IL_00a8:  leave      IL_0175

    }  // end .try
    finally
    {
      IL_00ad:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::get_Shared()
      IL_00b2:  ldloc.1
      IL_00b3:  ldc.i4.0
      IL_00b4:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::Return(!0[],
                                                                                                         bool)
      IL_00b9:  endfinally
    }  // end handler
    IL_00ba:  call       class [System.Runtime]System.Text.Encoding [System.Runtime]System.Text.Encoding::get_ASCII()
    IL_00bf:  ldstr      "@(#)Version "
    IL_00c4:  callvirt   instance uint8[] [System.Runtime]System.Text.Encoding::GetBytes(string)
    IL_00c9:  stloc.s    V_6
    IL_00cb:  ldarg.0
    IL_00cc:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugDataSpaces()
    IL_00d1:  ldarg.1
    IL_00d2:  ldarg.2
    IL_00d3:  conv.u8
    IL_00d4:  ldloc.s    V_6
    IL_00d6:  call       valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<uint8>::op_Implicit(!0[])
    IL_00db:  ldc.i4.1
    IL_00dc:  ldloca.s   V_7
    IL_00de:  callvirt   instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::Search(uint64,
                                                                                                               uint64,
                                                                                                               valuetype [System.Runtime]System.Span`1<uint8>,
                                                                                                               int32,
                                                                                                               uint64&)
    IL_00e3:  brfalse    IL_0173

    IL_00e8:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::get_Shared()
    IL_00ed:  ldc.i4     0x100
    IL_00f2:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::Rent(int32)
    IL_00f7:  stloc.s    V_8
    IL_00f9:  ldloc.s    V_8
    IL_00fb:  call       valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<uint8>::op_Implicit(!0[])
    IL_0100:  stloc.s    V_9
    .try
    {
      IL_0102:  ldarg.0
      IL_0103:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugDataSpaces()
      IL_0108:  ldloc.s    V_7
      IL_010a:  ldstr      "@(#)Version "
      IL_010f:  call       instance int32 [System.Runtime]System.String::get_Length()
      IL_0114:  conv.u8
      IL_0115:  add
      IL_0116:  ldloc.s    V_9
      IL_0118:  ldloca.s   V_10
      IL_011a:  callvirt   instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::ReadVirtual(uint64,
                                                                                                                      valuetype [System.Runtime]System.Span`1<uint8>,
                                                                                                                      int32&)
      IL_011f:  brfalse.s  IL_0163

      IL_0121:  call       class [System.Runtime]System.Text.Encoding [System.Runtime]System.Text.Encoding::get_ASCII()
      IL_0126:  ldloca.s   V_9
      IL_0128:  ldc.i4.0
      IL_0129:  ldloc.s    V_10
      IL_012b:  call       instance valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<uint8>::Slice(int32,
                                                                                                                                      int32)
      IL_0130:  call       valuetype [System.Runtime]System.ReadOnlySpan`1<!0> valuetype [System.Runtime]System.Span`1<uint8>::op_Implicit(valuetype [System.Runtime]System.Span`1<!0>)
      IL_0135:  callvirt   instance string [System.Runtime]System.Text.Encoding::GetString(valuetype [System.Runtime]System.ReadOnlySpan`1<uint8>)
      IL_013a:  stloc.s    V_11
      IL_013c:  ldloc.s    V_11
      IL_013e:  ldc.i4.s   32
      IL_0140:  callvirt   instance int32 [System.Runtime]System.String::IndexOf(char)
      IL_0145:  stloc.s    V_12
      IL_0147:  ldloc.s    V_12
      IL_0149:  ldc.i4.0
      IL_014a:  ble.s      IL_0163

      IL_014c:  ldloc.s    V_11
      IL_014e:  ldc.i4.0
      IL_014f:  ldloc.s    V_12
      IL_0151:  callvirt   instance string [System.Runtime]System.String::Substring(int32,
                                                                                    int32)
      IL_0156:  stloc.s    V_11
      IL_0158:  ldloc.s    V_11
      IL_015a:  newobj     instance void [System.Runtime]System.Version::.ctor(string)
      IL_015f:  stloc.s    V_5
      IL_0161:  leave.s    IL_0175

      IL_0163:  leave.s    IL_0173

    }  // end .try
    finally
    {
      IL_0165:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::get_Shared()
      IL_016a:  ldloc.s    V_8
      IL_016c:  ldc.i4.0
      IL_016d:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<uint8>::Return(!0[],
                                                                                                         bool)
      IL_0172:  endfinally
    }  // end handler
    IL_0173:  ldnull
    IL_0174:  ret

    IL_0175:  ldloc.s    V_5
    IL_0177:  ret
  } // end of method DbgEngIDataReader::GetVersionInfo

  .method private hidebysig instance bool 
          FindModuleIndex(uint64 baseAddr,
                          [out] int32& index) cil managed
  {
    // Code size       39 (0x27)
    .maxstack  5
    .locals init (int32 V_0,
             uint64 V_1)
    IL_0000:  ldc.i4.0
    IL_0001:  stloc.0
    IL_0002:  ldarg.0
    IL_0003:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
    IL_0008:  ldarg.1
    IL_0009:  ldloc.0
    IL_000a:  ldarg.2
    IL_000b:  ldloca.s   V_1
    IL_000d:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleByOffset(uint64,
                                                                                                                        int32,
                                                                                                                        int32&,
                                                                                                                        uint64&)
    IL_0012:  ldc.i4.0
    IL_0013:  bge.s      IL_001a

    IL_0015:  ldarg.2
    IL_0016:  ldc.i4.0
    IL_0017:  stind.i4
    IL_0018:  ldc.i4.0
    IL_0019:  ret

    IL_001a:  ldloc.1
    IL_001b:  ldarg.1
    IL_001c:  bne.un.s   IL_0020

    IL_001e:  ldc.i4.1
    IL_001f:  ret

    IL_0020:  ldarg.2
    IL_0021:  ldind.i4
    IL_0022:  ldc.i4.1
    IL_0023:  add
    IL_0024:  stloc.0
    IL_0025:  br.s       IL_0002
  } // end of method DbgEngIDataReader::FindModuleIndex

  .method public hidebysig newslot virtual final 
          instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<uint32> 
          EnumerateOSThreadIds() cil managed
  {
    // Code size       67 (0x43)
    .maxstack  2
    .locals init (int32 V_0,
             uint32[] V_1)
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
    IL_0006:  ldloca.s   V_0
    IL_0008:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetNumberThreads(int32&)
    IL_000d:  pop
    IL_000e:  ldloc.0
    IL_000f:  brtrue.s   IL_0017

    IL_0011:  call       !!0[] [System.Runtime]System.Array::Empty<uint32>()
    IL_0016:  ret

    IL_0017:  ldloc.0
    IL_0018:  newarr     [System.Runtime]System.UInt32
    IL_001d:  stloc.1
    IL_001e:  ldarg.0
    IL_001f:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
    IL_0024:  ldloc.1
    IL_0025:  call       valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<uint32>::op_Implicit(!0[])
    IL_002a:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetThreadSystemIDs(valuetype [System.Runtime]System.Span`1<uint32>)
    IL_002f:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0034:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0039:  brfalse.s  IL_003d

    IL_003b:  ldloc.1
    IL_003c:  ret

    IL_003d:  call       !!0[] [System.Runtime]System.Array::Empty<uint32>()
    IL_0042:  ret
  } // end of method DbgEngIDataReader::EnumerateOSThreadIds

  .method public hidebysig newslot virtual final 
          instance uint64  GetThreadTeb(uint32 osThreadId) cil managed
  {
    // Code size       99 (0x63)
    .maxstack  3
    .locals init (int32 V_0,
             int32 V_1,
             uint64 V_2,
             uint64 V_3)
    IL_0000:  ldarg.0
    IL_0001:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
    IL_0006:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_CurrentThreadId()
    IL_000b:  stloc.0
    .try
    {
      IL_000c:  ldarg.0
      IL_000d:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0012:  ldarg.1
      IL_0013:  ldloca.s   V_1
      IL_0015:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetThreadIdBySystemId(int32,
                                                                                                                                    int32&)
      IL_001a:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
      IL_001f:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_0024:  brfalse.s  IL_004f

      IL_0026:  ldarg.0
      IL_0027:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_002c:  ldloc.1
      IL_002d:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId(int32)
      IL_0032:  ldarg.0
      IL_0033:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0038:  ldloca.s   V_2
      IL_003a:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetCurrentThreadTeb(uint64&)
      IL_003f:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
      IL_0044:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_0049:  brfalse.s  IL_004f

      IL_004b:  ldloc.2
      IL_004c:  stloc.3
      IL_004d:  leave.s    IL_0061

      IL_004f:  leave.s    IL_005e

    }  // end .try
    finally
    {
      IL_0051:  ldarg.0
      IL_0052:  call       instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
      IL_0057:  ldloc.0
      IL_0058:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId(int32)
      IL_005d:  endfinally
    }  // end handler
    IL_005e:  ldc.i4.0
    IL_005f:  conv.i8
    IL_0060:  ret

    IL_0061:  ldloc.3
    IL_0062:  ret
  } // end of method DbgEngIDataReader::GetThreadTeb

  .method public hidebysig newslot virtual final 
          instance bool  Read<valuetype .ctor (class [System.Runtime]System.ValueType modreq([System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedType)) T>(uint64 address,
                                                                                                                                                                               [out] !!T& 'value') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param type T 
    .custom instance void System.Runtime.CompilerServices.IsUnmanagedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       68 (0x44)
    .maxstack  3
    .locals init (valuetype [System.Runtime]System.Span`1<uint8> V_0,
             int32 V_1)
    IL_0000:  sizeof     !!T
    IL_0006:  stloc.1
    IL_0007:  ldloc.1
    IL_0008:  conv.u
    IL_0009:  localloc
    IL_000b:  ldloc.1
    IL_000c:  newobj     instance void valuetype [System.Runtime]System.Span`1<uint8>::.ctor(void*,
                                                                                             int32)
    IL_0011:  stloc.0
    IL_0012:  ldarg.0
    IL_0013:  ldarg.1
    IL_0014:  ldloc.0
    IL_0015:  call       instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::Read(uint64,
                                                                                                               valuetype [System.Runtime]System.Span`1<uint8>)
    IL_001a:  ldloca.s   V_0
    IL_001c:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_0021:  bne.un.s   IL_003b

    IL_0023:  ldarg.2
    IL_0024:  ldloc.0
    IL_0025:  call       !!0& [System.Memory]System.Runtime.InteropServices.MemoryMarshal::GetReference<uint8>(valuetype [System.Runtime]System.Span`1<!!0>)
    IL_002a:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,!!0>(!!0&)
    IL_002f:  ldobj      !!T
    IL_0034:  stobj      !!T
    IL_0039:  ldc.i4.1
    IL_003a:  ret

    IL_003b:  ldarg.2
    IL_003c:  initobj    !!T
    IL_0042:  ldc.i4.0
    IL_0043:  ret
  } // end of method DbgEngIDataReader::Read

  .method public hidebysig newslot virtual final 
          instance !!T  Read<valuetype .ctor (class [System.Runtime]System.ValueType modreq([System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedType)) T>(uint64 address) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param type T 
    .custom instance void System.Runtime.CompilerServices.IsUnmanagedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       12 (0xc)
    .maxstack  3
    .locals init (!!T V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  ldloca.s   V_0
    IL_0004:  call       instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::Read<!!0>(uint64,
                                                                                                                   !!0&)
    IL_0009:  pop
    IL_000a:  ldloc.0
    IL_000b:  ret
  } // end of method DbgEngIDataReader::Read

  .method public hidebysig newslot virtual final 
          instance bool  ReadPointer(uint64 address,
                                     [out] uint64& 'value') cil managed
  {
    // Code size       55 (0x37)
    .maxstack  3
    .locals init (valuetype [System.Runtime]System.Span`1<uint8> V_0,
             int32 V_1)
    IL_0000:  call       int32 [System.Runtime]System.IntPtr::get_Size()
    IL_0005:  stloc.1
    IL_0006:  ldloc.1
    IL_0007:  conv.u
    IL_0008:  localloc
    IL_000a:  ldloc.1
    IL_000b:  newobj     instance void valuetype [System.Runtime]System.Span`1<uint8>::.ctor(void*,
                                                                                             int32)
    IL_0010:  stloc.0
    IL_0011:  ldarg.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.0
    IL_0014:  call       instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::Read(uint64,
                                                                                                               valuetype [System.Runtime]System.Span`1<uint8>)
    IL_0019:  call       int32 [System.Runtime]System.IntPtr::get_Size()
    IL_001e:  bne.un.s   IL_0031

    IL_0020:  ldarg.2
    IL_0021:  ldloc.0
    IL_0022:  call       !!0& [System.Memory]System.Runtime.InteropServices.MemoryMarshal::GetReference<uint8>(valuetype [System.Runtime]System.Span`1<!!0>)
    IL_0027:  call       !!1& [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::As<uint8,native uint>(!!0&)
    IL_002c:  ldind.i
    IL_002d:  conv.u8
    IL_002e:  stind.i8
    IL_002f:  ldc.i4.1
    IL_0030:  ret

    IL_0031:  ldarg.2
    IL_0032:  ldc.i4.0
    IL_0033:  conv.i8
    IL_0034:  stind.i8
    IL_0035:  ldc.i4.0
    IL_0036:  ret
  } // end of method DbgEngIDataReader::ReadPointer

  .method public hidebysig newslot virtual final 
          instance uint64  ReadPointer(uint64 address) cil managed
  {
    // Code size       12 (0xc)
    .maxstack  3
    .locals init (uint64 V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  ldloca.s   V_0
    IL_0004:  call       instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::ReadPointer(uint64,
                                                                                                                     uint64&)
    IL_0009:  pop
    IL_000a:  ldloc.0
    IL_000b:  ret
  } // end of method DbgEngIDataReader::ReadPointer

  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
          DebugClient()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugClient()
  } // end of property DbgEngIDataReader::DebugClient
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
          DebugControl()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugControl()
  } // end of property DbgEngIDataReader::DebugControl
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
          DebugDataSpaces()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugDataSpaces()
  } // end of property DbgEngIDataReader::DebugDataSpaces
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
          DebugAdvanced()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugAdvanced()
  } // end of property DbgEngIDataReader::DebugAdvanced
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
          DebugSymbols()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSymbols()
  } // end of property DbgEngIDataReader::DebugSymbols
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
          DebugSystemObjects()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DebugSystemObjects()
  } // end of property DbgEngIDataReader::DebugSystemObjects
  .property instance string DisplayName()
  {
    .get instance string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_DisplayName()
  } // end of property DbgEngIDataReader::DisplayName
  .property instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform
          TargetPlatform()
  {
    .get instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_TargetPlatform()
  } // end of property DbgEngIDataReader::TargetPlatform
  .property instance bool IsThreadSafe()
  {
    .get instance bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_IsThreadSafe()
  } // end of property DbgEngIDataReader::IsThreadSafe
  .property instance int32 ProcessId()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_ProcessId()
  } // end of property DbgEngIDataReader::ProcessId
  .property instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture
          Architecture()
  {
    .get instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.Architecture Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_Architecture()
  } // end of property DbgEngIDataReader::Architecture
  .property instance int32 PointerSize()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::get_PointerSize()
  } // end of property DbgEngIDataReader::PointerSize
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader

.class public auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder
       extends [System.Runtime]System.Object
       implements [System.Runtime]System.IDisposable,
                  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks
{
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient _client
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .field private initonly native int _previous
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool _disposed
  .field private valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT '<InterestMask>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT> OutputReceived
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 02 01 00 00 ) 
  .method public hidebysig specialname instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 
          get_InterestMask() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::'<InterestMask>k__BackingField'
    IL_0006:  ret
  } // end of method DbgEngOutputHolder::get_InterestMask

  .method public hidebysig specialname instance void 
          set_InterestMask(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 'value') cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::'<InterestMask>k__BackingField'
    IL_0007:  ret
  } // end of method DbgEngOutputHolder::set_InterestMask

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient client,
                               [opt] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT interestMask) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2] = uint32(0x00000001)
    // Code size       51 (0x33)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_client
    IL_000d:  ldarg.0
    IL_000e:  ldarg.2
    IL_000f:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::set_InterestMask(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT)
    IL_0014:  ldarg.0
    IL_0015:  ldarg.0
    IL_0016:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_client
    IL_001b:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::GetOutputCallbacks()
    IL_0020:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_previous
    IL_0025:  ldarg.0
    IL_0026:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_client
    IL_002b:  ldarg.0
    IL_002c:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetOutputCallbacks(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks)
    IL_0031:  pop
    IL_0032:  ret
  } // end of method DbgEngOutputHolder::.ctor

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       34 (0x22)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_disposed
    IL_0006:  brtrue.s   IL_001a

    IL_0008:  ldarg.0
    IL_0009:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_client
    IL_000e:  ldarg.0
    IL_000f:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_previous
    IL_0014:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetOutputCallbacks(native int)
    IL_0019:  pop
    IL_001a:  ldarg.0
    IL_001b:  ldc.i4.1
    IL_001c:  stfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::_disposed
    IL_0021:  ret
  } // end of method DbgEngOutputHolder::Dispose

  .method public hidebysig newslot virtual final 
          instance void  OnText(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 'flags',
                                string text,
                                uint64 args) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::get_InterestMask()
    IL_0006:  ldarg.1
    IL_0007:  and
    IL_0008:  brfalse.s  IL_001f

    IL_000a:  ldarg.2
    IL_000b:  brfalse.s  IL_001f

    IL_000d:  ldarg.0
    IL_000e:  ldfld      class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::OutputReceived
    IL_0013:  dup
    IL_0014:  brtrue.s   IL_0018

    IL_0016:  pop
    IL_0017:  ret

    IL_0018:  ldarg.2
    IL_0019:  ldarg.1
    IL_001a:  callvirt   instance void class [System.Runtime]System.Action`2<string,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT>::Invoke(!0,
                                                                                                                                                                   !1)
    IL_001f:  ret
  } // end of method DbgEngOutputHolder::OnText

  .property instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT
          InterestMask()
  {
    .get instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::get_InterestMask()
    .set instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder::set_InterestMask(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT)
  } // end of property DbgEngOutputHolder::InterestMask
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputHolder

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream
       extends [System.Runtime]System.IO.TextWriter
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient _client
  .field private initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl _control
  .field private initonly valuetype [System.Runtime]System.Nullable`1<native int> _previousCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class [System.Runtime]System.IO.TextWriter _previousConsoleOut
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient client,
                               class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl control) cil managed
  {
    // Code size       55 (0x37)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.IO.TextWriter::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_client
    IL_000d:  ldarg.0
    IL_000e:  ldarg.2
    IL_000f:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_control
    IL_0014:  ldarg.0
    IL_0015:  ldarg.1
    IL_0016:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::GetOutputCallbacks()
    IL_001b:  newobj     instance void valuetype [System.Runtime]System.Nullable`1<native int>::.ctor(!0)
    IL_0020:  stfld      valuetype [System.Runtime]System.Nullable`1<native int> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_previousCallbacks
    IL_0025:  ldarg.0
    IL_0026:  call       class [System.Runtime]System.IO.TextWriter [System.Console]System.Console::get_Out()
    IL_002b:  stfld      class [System.Runtime]System.IO.TextWriter Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_previousConsoleOut
    IL_0030:  ldarg.0
    IL_0031:  call       void [System.Console]System.Console::SetOut(class [System.Runtime]System.IO.TextWriter)
    IL_0036:  ret
  } // end of method DbgEngOutputStream::.ctor

  .method public hidebysig virtual instance void 
          Write(string 'value') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  brfalse.s  IL_0010

    IL_0003:  ldarg.0
    IL_0004:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_control
    IL_0009:  ldc.i4.1
    IL_000a:  ldarg.1
    IL_000b:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Write(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
                                                                                                           string)
    IL_0010:  ret
  } // end of method DbgEngOutputStream::Write

  .method public hidebysig specialname virtual 
          instance class [System.Runtime]System.Text.Encoding 
          get_Encoding() cil managed
  {
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  call       class [System.Runtime]System.Text.Encoding [System.Runtime]System.Text.Encoding::get_Unicode()
    IL_0005:  ret
  } // end of method DbgEngOutputStream::get_Encoding

  .method family hidebysig virtual instance void 
          Dispose(bool disposing) cil managed
  {
    // Code size       52 (0x34)
    .maxstack  2
    .locals init (native int V_0,
             valuetype [System.Runtime]System.Nullable`1<native int> V_1)
    IL_0000:  ldarg.1
    IL_0001:  brfalse.s  IL_0033

    IL_0003:  ldarg.0
    IL_0004:  ldfld      class [System.Runtime]System.IO.TextWriter Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_previousConsoleOut
    IL_0009:  call       void [System.Console]System.Console::SetOut(class [System.Runtime]System.IO.TextWriter)
    IL_000e:  ldarg.0
    IL_000f:  ldfld      valuetype [System.Runtime]System.Nullable`1<native int> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_previousCallbacks
    IL_0014:  stloc.1
    IL_0015:  ldloca.s   V_1
    IL_0017:  call       instance bool valuetype [System.Runtime]System.Nullable`1<native int>::get_HasValue()
    IL_001c:  brfalse.s  IL_0033

    IL_001e:  ldloca.s   V_1
    IL_0020:  call       instance !0 valuetype [System.Runtime]System.Nullable`1<native int>::GetValueOrDefault()
    IL_0025:  stloc.0
    IL_0026:  ldarg.0
    IL_0027:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_client
    IL_002c:  ldloc.0
    IL_002d:  callvirt   instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetOutputCallbacks(native int)
    IL_0032:  pop
    IL_0033:  ret
  } // end of method DbgEngOutputStream::Dispose

  .method public hidebysig virtual instance void 
          WriteLine() cil managed
  {
    // Code size       18 (0x12)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::_control
    IL_0006:  ldc.i4.1
    IL_0007:  ldstr      "\n"
    IL_000c:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Write(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
                                                                                                           string)
    IL_0011:  ret
  } // end of method DbgEngOutputStream::WriteLine

  .property instance class [System.Runtime]System.Text.Encoding
          Encoding()
  {
    .get instance class [System.Runtime]System.Text.Encoding Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream::get_Encoding()
  } // end of property DbgEngOutputStream::Encoding
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngOutputStream

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext
       extends [System.Runtime]System.Object
       implements [System.Runtime]System.IDisposable
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .interfaceimpl type [System.Runtime]System.IDisposable
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private static class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext s_current
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private initonly native int '<IUnknown>k__BackingField'
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool _weOwnDbgEng
  .field private class [System.Runtime]System.IDisposable _dbgeng
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient _client
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl _control
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced _advanced
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects _systemObjects
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols _symbols
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces _dataSpaces
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget _dataTarget
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field private class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] _runtimes
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 02 01 00 00 ) 
  .field private class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] _failures
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 02 01 00 00 ) 
  .method private hidebysig specialname instance native int 
          get_IUnknown() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::'<IUnknown>k__BackingField'
    IL_0006:  ret
  } // end of method ExtensionContext::get_IUnknown

  .method public hidebysig specialname instance object 
          get_DbgEng() cil managed
  {
    // Code size       46 (0x2e)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_0006:  brfalse.s  IL_000f

    IL_0008:  ldarg.0
    IL_0009:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_000e:  ret

    IL_000f:  ldarg.0
    IL_0010:  ldc.i4.1
    IL_0011:  stfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_weOwnDbgEng
    IL_0016:  ldarg.0
    IL_0017:  ldarg.0
    IL_0018:  call       instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_IUnknown()
    IL_001d:  call       class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::Create(native int)
    IL_0022:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_0027:  ldarg.0
    IL_0028:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_002d:  ret
  } // end of method ExtensionContext::get_DbgEng

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient 
          get_DebugClient() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_client
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_client
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugClient

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl 
          get_DebugControl() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_control
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_control
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugControl

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced 
          get_DebugAdvanced() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_advanced
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_advanced
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugAdvanced

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects 
          get_DebugSystemObjects() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_systemObjects
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_systemObjects
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugSystemObjects

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces 
          get_DebugDataSpaces() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dataSpaces
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dataSpaces
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugDataSpaces

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols 
          get_DebugSymbols() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_symbols
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_symbols
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DebugSymbols

  .method public hidebysig specialname instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget 
          get_DataTarget() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  3
    .locals init (class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dataTarget
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_001e

    IL_0009:  pop
    IL_000a:  ldarg.0
    IL_000b:  ldarg.0
    IL_000c:  call       instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
    IL_0011:  call       class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngIDataReader::CreateDataTarget(object)
    IL_0016:  dup
    IL_0017:  stloc.0
    IL_0018:  stfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dataTarget
    IL_001d:  ldloc.0
    IL_001e:  ret
  } // end of method ExtensionContext::get_DataTarget

  .method public hidebysig specialname instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] 
          get_Runtimes() cil managed
  {
    // Code size       26 (0x1a)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_0006:  brtrue.s   IL_000e

    IL_0008:  ldarg.0
    IL_0009:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::InitRuntimes()
    IL_000e:  ldarg.0
    IL_000f:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_0014:  call       !!0[] [System.Linq]System.Linq.Enumerable::ToArray<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
    IL_0019:  ret
  } // end of method ExtensionContext::get_Runtimes

  .method public hidebysig specialname instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] 
          get_RuntimeLoadErrors() cil managed
  {
    // Code size       26 (0x1a)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_failures
    IL_0006:  brtrue.s   IL_000e

    IL_0008:  ldarg.0
    IL_0009:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::InitRuntimes()
    IL_000e:  ldarg.0
    IL_000f:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_failures
    IL_0014:  call       !!0[] [System.Linq]System.Linq.Enumerable::ToArray<class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>)
    IL_0019:  ret
  } // end of method ExtensionContext::get_RuntimeLoadErrors

  .method private hidebysig instance void 
          InitRuntimes() cil managed
  {
    // Code size       119 (0x77)
    .maxstack  3
    .locals init (class [System.Collections]System.Collections.Generic.List`1<class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure> V_0,
             class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime> V_1,
             valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1/Enumerator<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo> V_2,
             valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo> V_3,
             class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo V_4,
             class [System.Runtime]System.Exception V_5)
    IL_0000:  newobj     instance void class [System.Collections]System.Collections.Generic.List`1<class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure>::.ctor()
    IL_0005:  stloc.0
    IL_0006:  newobj     instance void class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime>::.ctor()
    IL_000b:  stloc.1
    IL_000c:  ldarg.0
    IL_000d:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_0012:  brtrue.s   IL_005e

    IL_0014:  ldarg.0
    IL_0015:  call       instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DataTarget()
    IL_001a:  callvirt   instance valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo> [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget::get_ClrVersions()
    IL_001f:  stloc.3
    IL_0020:  ldloca.s   V_3
    IL_0022:  call       instance valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1/Enumerator<!0> valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo>::GetEnumerator()
    IL_0027:  stloc.2
    IL_0028:  br.s       IL_0055

    IL_002a:  ldloca.s   V_2
    IL_002c:  call       instance !0 valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1/Enumerator<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo>::get_Current()
    IL_0031:  stloc.s    V_4
    .try
    {
      IL_0033:  ldloc.1
      IL_0034:  ldloc.s    V_4
      IL_0036:  callvirt   instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo::CreateRuntime()
      IL_003b:  callvirt   instance void class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime>::Add(!0)
      IL_0040:  leave.s    IL_0055

    }  // end .try
    catch [System.Runtime]System.Exception 
    {
      IL_0042:  stloc.s    V_5
      IL_0044:  ldloc.0
      IL_0045:  ldloc.s    V_4
      IL_0047:  ldloc.s    V_5
      IL_0049:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure::.ctor(class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo,
                                                                                                              class [System.Runtime]System.Exception)
      IL_004e:  callvirt   instance void class [System.Collections]System.Collections.Generic.List`1<class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure>::Add(!0)
      IL_0053:  leave.s    IL_0055

    }  // end handler
    IL_0055:  ldloca.s   V_2
    IL_0057:  call       instance bool valuetype [System.Collections.Immutable]System.Collections.Immutable.ImmutableArray`1/Enumerator<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrInfo>::MoveNext()
    IL_005c:  brtrue.s   IL_002a

    IL_005e:  ldarg.0
    IL_005f:  ldloc.1
    IL_0060:  callvirt   instance !0[] class [System.Collections]System.Collections.Generic.List`1<class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime>::ToArray()
    IL_0065:  stfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_006a:  ldarg.0
    IL_006b:  ldloc.0
    IL_006c:  callvirt   instance !0[] class [System.Collections]System.Collections.Generic.List`1<class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure>::ToArray()
    IL_0071:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_failures
    IL_0076:  ret
  } // end of method ExtensionContext::InitRuntimes

  .method public hidebysig static class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext 
          Create(native int pUnknown) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       68 (0x44)
    .maxstack  2
    IL_0000:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0005:  brtrue.s   IL_0014

    IL_0007:  ldarg.0
    IL_0008:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::.ctor(native int)
    IL_000d:  dup
    IL_000e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0013:  ret

    IL_0014:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0019:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_IUnknown()
    IL_001e:  ldarg.0
    IL_001f:  bne.un.s   IL_0027

    IL_0021:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0026:  ret

    IL_0027:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_002c:  dup
    IL_002d:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0032:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::Dispose()
    IL_0037:  ldarg.0
    IL_0038:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::.ctor(native int)
    IL_003d:  dup
    IL_003e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0043:  ret
  } // end of method ExtensionContext::Create

  .method public hidebysig static class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext 
          Create(class [System.Runtime]System.IDisposable dbgeng) cil managed
  {
    // Code size       68 (0x44)
    .maxstack  2
    IL_0000:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0005:  brtrue.s   IL_0014

    IL_0007:  ldarg.0
    IL_0008:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::.ctor(class [System.Runtime]System.IDisposable)
    IL_000d:  dup
    IL_000e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0013:  ret

    IL_0014:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0019:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_001e:  ldarg.0
    IL_001f:  bne.un.s   IL_0027

    IL_0021:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0026:  ret

    IL_0027:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_002c:  dup
    IL_002d:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0032:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::Dispose()
    IL_0037:  ldarg.0
    IL_0038:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::.ctor(class [System.Runtime]System.IDisposable)
    IL_003d:  dup
    IL_003e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0043:  ret
  } // end of method ExtensionContext::Create

  .method private hidebysig specialname rtspecialname 
          instance void  .ctor(native int pUnknown) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::'<IUnknown>k__BackingField'
    IL_000d:  ret
  } // end of method ExtensionContext::.ctor

  .method private hidebysig specialname rtspecialname 
          instance void  .ctor(class [System.Runtime]System.IDisposable dbgeng) cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_000d:  ret
  } // end of method ExtensionContext::.ctor

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       92 (0x5c)
    .maxstack  3
    .locals init (class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] V_0,
             int32 V_1)
    IL_0000:  ldsflda    class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::s_current
    IL_0005:  ldnull
    IL_0006:  ldarg.0
    IL_0007:  call       !!0 [System.Threading]System.Threading.Interlocked::CompareExchange<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext>(!!0&,
                                                                                                                                                                    !!0,
                                                                                                                                                                    !!0)
    IL_000c:  pop
    IL_000d:  ldarg.0
    IL_000e:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_0013:  brfalse.s  IL_0032

    IL_0015:  ldarg.0
    IL_0016:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_runtimes
    IL_001b:  stloc.0
    IL_001c:  ldc.i4.0
    IL_001d:  stloc.1
    IL_001e:  br.s       IL_002c

    IL_0020:  ldloc.0
    IL_0021:  ldloc.1
    IL_0022:  ldelem.ref
    IL_0023:  callvirt   instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime::Dispose()
    IL_0028:  ldloc.1
    IL_0029:  ldc.i4.1
    IL_002a:  add
    IL_002b:  stloc.1
    IL_002c:  ldloc.1
    IL_002d:  ldloc.0
    IL_002e:  ldlen
    IL_002f:  conv.i4
    IL_0030:  blt.s      IL_0020

    IL_0032:  ldarg.0
    IL_0033:  ldfld      class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dataTarget
    IL_0038:  dup
    IL_0039:  brtrue.s   IL_003e

    IL_003b:  pop
    IL_003c:  br.s       IL_0043

    IL_003e:  call       instance void [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget::Dispose()
    IL_0043:  ldarg.0
    IL_0044:  ldfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_weOwnDbgEng
    IL_0049:  brfalse.s  IL_005b

    IL_004b:  ldarg.0
    IL_004c:  ldfld      class [System.Runtime]System.IDisposable Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::_dbgeng
    IL_0051:  dup
    IL_0052:  brtrue.s   IL_0056

    IL_0054:  pop
    IL_0055:  ret

    IL_0056:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
    IL_005b:  ret
  } // end of method ExtensionContext::Dispose

  .property instance native int IUnknown()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_IUnknown()
  } // end of property ExtensionContext::IUnknown
  .property instance object DbgEng()
  {
    .get instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DbgEng()
  } // end of property ExtensionContext::DbgEng
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
          DebugClient()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugClient()
  } // end of property ExtensionContext::DebugClient
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
          DebugControl()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugControl()
  } // end of property ExtensionContext::DebugControl
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
          DebugAdvanced()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugAdvanced()
  } // end of property ExtensionContext::DebugAdvanced
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
          DebugSystemObjects()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugSystemObjects()
  } // end of property ExtensionContext::DebugSystemObjects
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
          DebugDataSpaces()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugDataSpaces()
  } // end of property ExtensionContext::DebugDataSpaces
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
          DebugSymbols()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DebugSymbols()
  } // end of property ExtensionContext::DebugSymbols
  .property instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget
          DataTarget()
  {
    .get instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.DataTarget Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_DataTarget()
  } // end of property ExtensionContext::DataTarget
  .property instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[]
          Runtimes()
  {
    .get instance class [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.ClrRuntime[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_Runtimes()
  } // end of property ExtensionContext::Runtimes
  .property instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[]
          RuntimeLoadErrors()
  {
    .get instance class Microsoft.Diagnostics.Runtime.Utilities.ClrRuntimeInitFailure[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext::get_RuntimeLoadErrors()
  } // end of property ExtensionContext::RuntimeLoadErrors
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.ExtensionContext

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
{
  .method public hidebysig newslot abstract virtual 
          instance int32  GetThreadContext(valuetype [System.Runtime]System.Span`1<uint8> buffer) cil managed
  {
  } // end of method IDebugAdvanced::GetThreadContext

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCommentWide([out] string& comment) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugAdvanced::GetCommentWide

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .field private static initonly class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers '<DbgEngComWrappers>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname static 
          class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers 
          get_DbgEngComWrappers() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldsfld     class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::'<DbgEngComWrappers>k__BackingField'
    IL_0005:  ret
  } // end of method IDebugClient::get_DbgEngComWrappers

  .method public hidebysig static class [System.Runtime]System.IDisposable 
          Create([opt] string dbgengDirectory) cil managed
  {
    .param [1] = nullref
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       233 (0xe9)
    .maxstack  4
    .locals init (string V_0,
             native int V_1,
             object V_2,
             valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_3)
    IL_0000:  ldstr      "dbgeng.dll"
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  brfalse    IL_00a1

    IL_000c:  ldarg.0
    IL_000d:  call       bool [System.Runtime]System.IO.Directory::Exists(string)
    IL_0012:  brtrue.s   IL_001b

    IL_0014:  ldarg.0
    IL_0015:  newobj     instance void [System.Runtime]System.IO.DirectoryNotFoundException::.ctor(string)
    IL_001a:  throw

    IL_001b:  ldarg.0
    IL_001c:  ldstr      "dbgeng.dll"
    IL_0021:  call       string [System.Runtime]System.IO.Path::Combine(string,
                                                                        string)
    IL_0026:  stloc.0
    IL_0027:  ldloc.0
    IL_0028:  call       bool [System.Runtime]System.IO.File::Exists(string)
    IL_002d:  brtrue.s   IL_007f

    IL_002f:  ldloca.s   V_3
    IL_0031:  ldc.i4.s   20
    IL_0033:  ldc.i4.2
    IL_0034:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32,
                                                                                                                               int32)
    IL_0039:  ldloca.s   V_3
    IL_003b:  ldstr      "Did not find "
    IL_0040:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_0045:  ldloca.s   V_3
    IL_0047:  ldstr      "dbgeng.dll"
    IL_004c:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted(string)
    IL_0051:  ldloca.s   V_3
    IL_0053:  ldstr      " in '"
    IL_0058:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_005d:  ldloca.s   V_3
    IL_005f:  ldloc.0
    IL_0060:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted(string)
    IL_0065:  ldloca.s   V_3
    IL_0067:  ldstr      "'."
    IL_006c:  call       instance void [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_0071:  ldloca.s   V_3
    IL_0073:  call       instance string [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0078:  ldloc.0
    IL_0079:  newobj     instance void [System.Runtime]System.IO.FileNotFoundException::.ctor(string,
                                                                                              string)
    IL_007e:  throw

    IL_007f:  ldarg.0
    IL_0080:  ldstr      "dbgcore.dll"
    IL_0085:  call       string [System.Runtime]System.IO.Path::Combine(string,
                                                                        string)
    IL_008a:  call       native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods::LoadLibrary(string)
    IL_008f:  pop
    IL_0090:  ldarg.0
    IL_0091:  ldstr      "dbghelp.dll"
    IL_0096:  call       string [System.Runtime]System.IO.Path::Combine(string,
                                                                        string)
    IL_009b:  call       native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods::LoadLibrary(string)
    IL_00a0:  pop
    IL_00a1:  ldloc.0
    IL_00a2:  call       native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods::LoadLibrary(string)
    IL_00a7:  brtrue.s   IL_00bf

    IL_00a9:  ldstr      "Could not load '"
    IL_00ae:  ldloc.0
    IL_00af:  ldstr      "'."
    IL_00b4:  call       string [System.Runtime]System.String::Concat(string,
                                                                      string,
                                                                      string)
    IL_00b9:  newobj     instance void [System.Runtime]System.IO.FileLoadException::.ctor(string)
    IL_00be:  throw

    IL_00bf:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugClient5
    IL_00c4:  ldloca.s   V_1
    IL_00c6:  call       int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods::DebugCreate(valuetype [System.Runtime]System.Guid&,
                                                                                                         native int&)
    IL_00cb:  call       class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::get_DbgEngComWrappers()
    IL_00d0:  ldloc.1
    IL_00d1:  ldc.i4.2
    IL_00d2:  callvirt   instance object [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetOrCreateObjectForComInstance(native int,
                                                                                                                                                     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateObjectFlags)
    IL_00d7:  stloc.2
    IL_00d8:  ldc.i4.0
    IL_00d9:  ble.s      IL_00e2

    IL_00db:  ldloc.1
    IL_00dc:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_00e1:  pop
    IL_00e2:  ldloc.2
    IL_00e3:  castclass  [System.Runtime]System.IDisposable
    IL_00e8:  ret
  } // end of method IDebugClient::Create

  .method public hidebysig static class [System.Runtime]System.IDisposable 
          Create(native int pDebugClient) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       18 (0x12)
    .maxstack  8
    IL_0000:  call       class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::get_DbgEngComWrappers()
    IL_0005:  ldarg.0
    IL_0006:  ldc.i4.2
    IL_0007:  callvirt   instance object [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetOrCreateObjectForComInstance(native int,
                                                                                                                                                     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateObjectFlags)
    IL_000c:  castclass  [System.Runtime]System.IDisposable
    IL_0011:  ret
  } // end of method IDebugClient::Create

  .method public hidebysig newslot abstract virtual 
          instance int32  CreateProcessAndAttach(string commandLine,
                                                 string directory,
                                                 valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags',
                                                 [in] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) options) cil managed
  {
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [4]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::CreateProcessAndAttach

  .method public hidebysig newslot abstract virtual 
          instance int32  CreateProcessAndAttach(string commandLine,
                                                 string directory,
                                                 class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>> environment,
                                                 valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags',
                                                 [in] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) options) cil managed
  {
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 04 00 00 00 01 00 01 01 00 00 ) 
    .param [5]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::CreateProcessAndAttach

  .method public hidebysig newslot abstract virtual 
          instance int32  AttachProcess(int32 processId,
                                        valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags') cil managed
  {
  } // end of method IDebugClient::AttachProcess

  .method public hidebysig newslot abstract virtual 
          instance int32  DetachProcesses() cil managed
  {
  } // end of method IDebugClient::DetachProcesses

  .method public hidebysig newslot abstract virtual 
          instance int32  EndSession(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END 'flags') cil managed
  {
  } // end of method IDebugClient::EndSession

  .method public hidebysig newslot abstract virtual 
          instance int32  OpenDumpFile(string filename) cil managed
  {
  } // end of method IDebugClient::OpenDumpFile

  .method public hidebysig newslot abstract virtual 
          instance void  WriteDumpFile(string filename,
                                       valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP qualifier,
                                       valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT format,
                                       string comment) cil managed
  {
    .param [4]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugClient::WriteDumpFile

  .method public hidebysig newslot abstract virtual 
          instance native int  GetOutputCallbacks() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::GetOutputCallbacks

  .method public hidebysig newslot abstract virtual 
          instance int32  SetOutputCallbacks(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks callbacks) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugClient::SetOutputCallbacks

  .method public hidebysig newslot abstract virtual 
          instance int32  SetOutputCallbacks(native int pCallbacks) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::SetOutputCallbacks

  .method public hidebysig newslot abstract virtual 
          instance native int  GetEventCallbacks() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::GetEventCallbacks

  .method public hidebysig newslot abstract virtual 
          instance int32  SetEventCallbacks(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks callbacks) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugClient::SetEventCallbacks

  .method public hidebysig newslot abstract virtual 
          instance int32  SetEventCallbacks(native int pCallbacks) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDebugClient::SetEventCallbacks

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngCom::.ctor()
    IL_0005:  stsfld     class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::'<DbgEngComWrappers>k__BackingField'
    IL_000a:  ret
  } // end of method IDebugClient::.cctor

  .property class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers
          DbgEngComWrappers()
  {
    .get class [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::get_DbgEngComWrappers()
  } // end of property IDebugClient::DbgEngComWrappers
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .method public hidebysig newslot specialname abstract virtual 
          instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform 
          get_OSPlatform() cil managed
  {
  } // end of method IDebugControl::get_OSPlatform

  .method public hidebysig newslot specialname abstract virtual 
          instance int32  get_PointerSize() cil managed
  {
  } // end of method IDebugControl::get_PointerSize

  .method public hidebysig newslot specialname abstract virtual 
          instance valuetype [System.Runtime]System.Reflection.ImageFileMachine 
          get_CpuType() cil managed
  {
  } // end of method IDebugControl::get_CpuType

  .method public hidebysig newslot abstract virtual 
          instance int32  AddEngineOptions(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT options) cil managed
  {
  } // end of method IDebugControl::AddEngineOptions

  .method public hidebysig newslot abstract virtual 
          instance int32  WaitForEvent(valuetype [System.Runtime]System.TimeSpan timeout) cil managed
  {
  } // end of method IDebugControl::WaitForEvent

  .method public hidebysig newslot abstract virtual 
          instance void  Write(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT mask,
                               string text) cil managed
  {
  } // end of method IDebugControl::Write

  .method public hidebysig newslot virtual 
          instance void  WriteLine(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT mask,
                                   string text) cil managed
  {
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  ldarg.2
    IL_0003:  ldstr      "\n"
    IL_0008:  call       string [System.Runtime]System.String::Concat(string,
                                                                      string)
    IL_000d:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Write(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
                                                                                                           string)
    IL_0012:  ret
  } // end of method IDebugControl::WriteLine

  .method public hidebysig newslot abstract virtual 
          instance int32  GetExecutionStatus([out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& status) cil managed
  {
  } // end of method IDebugControl::GetExecutionStatus

  .method public hidebysig newslot abstract virtual 
          instance int32  Execute(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL outputControl,
                                  string command,
                                  valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE 'flags') cil managed
  {
  } // end of method IDebugControl::Execute

  .method public hidebysig newslot abstract virtual 
          instance void  ControlledOutput(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL outCtl,
                                          valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT dbgOutput,
                                          string message) cil managed
  {
  } // end of method IDebugControl::ControlledOutput

  .method public hidebysig newslot abstract virtual 
          instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX> 
          EnumerateStackTrace([opt] int32 maxFrames) cil managed
  {
    .param [1] = int32(0x00001000)
  } // end of method IDebugControl::EnumerateStackTrace

  .method public hidebysig newslot abstract virtual 
          instance bool  GetLastEvent([out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION& ex,
                                      [out] uint32& tid,
                                      [out] string& description) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
  } // end of method IDebugControl::GetLastEvent

  .method public hidebysig newslot abstract virtual 
          instance int32  GetNumberProcessors([out] uint32& numberProcessors) cil managed
  {
  } // end of method IDebugControl::GetNumberProcessors

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentTimeDate([out] valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.DateTime>& timeDate) cil managed
  {
  } // end of method IDebugControl::GetCurrentTimeDate

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentSystemUpTime([out] valuetype [System.Runtime]System.TimeSpan& upTime) cil managed
  {
  } // end of method IDebugControl::GetCurrentSystemUpTime

  .property instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform
          OSPlatform()
  {
    .get instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_OSPlatform()
  } // end of property IDebugControl::OSPlatform
  .property instance int32 PointerSize()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_PointerSize()
  } // end of property IDebugControl::PointerSize
  .property instance valuetype [System.Runtime]System.Reflection.ImageFileMachine
          CpuType()
  {
    .get instance valuetype [System.Runtime]System.Reflection.ImageFileMachine Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_CpuType()
  } // end of property IDebugControl::CpuType
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
{
  .method public hidebysig newslot abstract virtual 
          instance bool  ReadVirtual(uint64 address,
                                     valuetype [System.Runtime]System.Span`1<uint8> buffer,
                                     [out] int32& read) cil managed
  {
  } // end of method IDebugDataSpaces::ReadVirtual

  .method public hidebysig newslot abstract virtual 
          instance int32  WriteVirtual(uint64 address,
                                       valuetype [System.Runtime]System.Span`1<uint8> buffer,
                                       [out] int32& written) cil managed
  {
  } // end of method IDebugDataSpaces::WriteVirtual

  .method public hidebysig newslot abstract virtual 
          instance bool  Search(uint64 offset,
                                uint64 length,
                                valuetype [System.Runtime]System.Span`1<uint8> pattern,
                                int32 granularity,
                                [out] uint64& offsetFound) cil managed
  {
  } // end of method IDebugDataSpaces::Search

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .method public hidebysig newslot specialname virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT 
          get_EventInterestMask() cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::get_EventInterestMask

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnBreakpoint(native int breakpoint) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnBreakpoint

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnException([in] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) exception,
                      bool firstChance) cil managed
  {
    .param [1]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnException

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnCreateThread(uint64 handle,
                         uint64 dataOffset,
                         uint64 startOffset) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnCreateThread

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnExitThread(int32 exitCode) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnExitThread

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnCreateProcess(uint64 imageFileHandle,
                          uint64 handle,
                          uint64 baseAddress,
                          uint32 moduleSize,
                          string moduleName,
                          string imageName,
                          uint32 checkSum,
                          uint32 timeDateStamp,
                          uint64 initialThreadHandle,
                          uint64 threadDataOffset,
                          uint64 startOffset) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnCreateProcess

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnExitProcess(int32 exitCode) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnExitProcess

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnLoadModule(uint64 imageFileHandle,
                       uint64 baseAddress,
                       uint32 moduleSize,
                       string moduleName,
                       string imageName,
                       uint32 checkSum,
                       uint32 timeDateStamp) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnLoadModule

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnUnloadModule(string imageBaseName,
                         uint64 baseAddress) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnUnloadModule

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnSystemError(uint32 'error',
                        uint32 level) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnSystemError

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnSessionStatus(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION status) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnSessionStatus

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnDebuggeeChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS 'flags',
                                uint64 argument) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnDebuggeeChangeState

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnEngineChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES 'flags',
                              uint64 argument) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnEngineChangeState

  .method public hidebysig newslot virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
          OnSymbolChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS 'flags',
                              uint64 argument) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ret
  } // end of method IDebugEventCallbacks::OnSymbolChangeState

  .property instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT
          EventInterestMask()
  {
    .get instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::get_EventInterestMask()
  } // end of property IDebugEventCallbacks::EventInterestMask
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM
       extends [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers
{
  .class abstract auto ansi sealed nested private beforefieldinit IDebugEventCallbacksWideVtable
         extends [System.Runtime]System.Object
  {
    .method public hidebysig static native int 
            Create(native int qi,
                   native int addref,
                   native int release) cil managed
    {
      .param [0]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [2]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [3]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       393 (0x189)
      .maxstack  4
      .locals init (int32 V_0,
               native int* V_1)
      IL_0000:  ldc.i4.0
      IL_0001:  stloc.0
      IL_0002:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable
      IL_0007:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
      IL_000c:  sizeof     [System.Runtime]System.IntPtr
      IL_0012:  ldc.i4.s   17
      IL_0014:  mul
      IL_0015:  call       native int [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::AllocateTypeAssociatedMemory(class [System.Runtime]System.Type,
                                                                                                                                   int32)
      IL_001a:  call       void* [System.Runtime]System.IntPtr::op_Explicit(native int)
      IL_001f:  stloc.1
      IL_0020:  ldloc.1
      IL_0021:  ldloc.0
      IL_0022:  dup
      IL_0023:  ldc.i4.1
      IL_0024:  add
      IL_0025:  stloc.0
      IL_0026:  conv.i
      IL_0027:  sizeof     [System.Runtime]System.IntPtr
      IL_002d:  mul
      IL_002e:  add
      IL_002f:  ldarg.0
      IL_0030:  stind.i
      IL_0031:  ldloc.1
      IL_0032:  ldloc.0
      IL_0033:  dup
      IL_0034:  ldc.i4.1
      IL_0035:  add
      IL_0036:  stloc.0
      IL_0037:  conv.i
      IL_0038:  sizeof     [System.Runtime]System.IntPtr
      IL_003e:  mul
      IL_003f:  add
      IL_0040:  ldarg.1
      IL_0041:  stind.i
      IL_0042:  ldloc.1
      IL_0043:  ldloc.0
      IL_0044:  dup
      IL_0045:  ldc.i4.1
      IL_0046:  add
      IL_0047:  stloc.0
      IL_0048:  conv.i
      IL_0049:  sizeof     [System.Runtime]System.IntPtr
      IL_004f:  mul
      IL_0050:  add
      IL_0051:  ldarg.2
      IL_0052:  stind.i
      IL_0053:  ldloc.1
      IL_0054:  ldloc.0
      IL_0055:  dup
      IL_0056:  ldc.i4.1
      IL_0057:  add
      IL_0058:  stloc.0
      IL_0059:  conv.i
      IL_005a:  sizeof     [System.Runtime]System.IntPtr
      IL_0060:  mul
      IL_0061:  add
      IL_0062:  ldftn      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::GetInterestMask(native int,
                                                                                                                                                       valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT*)
      IL_0068:  stind.i
      IL_0069:  ldloc.1
      IL_006a:  ldloc.0
      IL_006b:  dup
      IL_006c:  ldc.i4.1
      IL_006d:  add
      IL_006e:  stloc.0
      IL_006f:  conv.i
      IL_0070:  sizeof     [System.Runtime]System.IntPtr
      IL_0076:  mul
      IL_0077:  add
      IL_0078:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::Breakpoint(native int,
                                                                                                                                                                                                                  native int)
      IL_007e:  stind.i
      IL_007f:  ldloc.1
      IL_0080:  ldloc.0
      IL_0081:  dup
      IL_0082:  ldc.i4.1
      IL_0083:  add
      IL_0084:  stloc.0
      IL_0085:  conv.i
      IL_0086:  sizeof     [System.Runtime]System.IntPtr
      IL_008c:  mul
      IL_008d:  add
      IL_008e:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::Exception(native int,
                                                                                                                                                                                                                 valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64*,
                                                                                                                                                                                                                 uint32)
      IL_0094:  stind.i
      IL_0095:  ldloc.1
      IL_0096:  ldloc.0
      IL_0097:  dup
      IL_0098:  ldc.i4.1
      IL_0099:  add
      IL_009a:  stloc.0
      IL_009b:  conv.i
      IL_009c:  sizeof     [System.Runtime]System.IntPtr
      IL_00a2:  mul
      IL_00a3:  add
      IL_00a4:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::CreateThread(native int,
                                                                                                                                                                                                                    uint64,
                                                                                                                                                                                                                    uint64,
                                                                                                                                                                                                                    uint64)
      IL_00aa:  stind.i
      IL_00ab:  ldloc.1
      IL_00ac:  ldloc.0
      IL_00ad:  dup
      IL_00ae:  ldc.i4.1
      IL_00af:  add
      IL_00b0:  stloc.0
      IL_00b1:  conv.i
      IL_00b2:  sizeof     [System.Runtime]System.IntPtr
      IL_00b8:  mul
      IL_00b9:  add
      IL_00ba:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::ExitThread(native int,
                                                                                                                                                                                                                  int32)
      IL_00c0:  stind.i
      IL_00c1:  ldloc.1
      IL_00c2:  ldloc.0
      IL_00c3:  dup
      IL_00c4:  ldc.i4.1
      IL_00c5:  add
      IL_00c6:  stloc.0
      IL_00c7:  conv.i
      IL_00c8:  sizeof     [System.Runtime]System.IntPtr
      IL_00ce:  mul
      IL_00cf:  add
      IL_00d0:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::CreateProcess(native int,
                                                                                                                                                                                                                     uint64,
                                                                                                                                                                                                                     uint64,
                                                                                                                                                                                                                     uint64,
                                                                                                                                                                                                                     uint32,
                                                                                                                                                                                                                     native int,
                                                                                                                                                                                                                     native int,
                                                                                                                                                                                                                     uint32,
                                                                                                                                                                                                                     uint32,
                                                                                                                                                                                                                     uint64,
                                                                                                                                                                                                                     uint64,
                                                                                                                                                                                                                     uint64)
      IL_00d6:  stind.i
      IL_00d7:  ldloc.1
      IL_00d8:  ldloc.0
      IL_00d9:  dup
      IL_00da:  ldc.i4.1
      IL_00db:  add
      IL_00dc:  stloc.0
      IL_00dd:  conv.i
      IL_00de:  sizeof     [System.Runtime]System.IntPtr
      IL_00e4:  mul
      IL_00e5:  add
      IL_00e6:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::ExitProcess(native int,
                                                                                                                                                                                                                   int32)
      IL_00ec:  stind.i
      IL_00ed:  ldloc.1
      IL_00ee:  ldloc.0
      IL_00ef:  dup
      IL_00f0:  ldc.i4.1
      IL_00f1:  add
      IL_00f2:  stloc.0
      IL_00f3:  conv.i
      IL_00f4:  sizeof     [System.Runtime]System.IntPtr
      IL_00fa:  mul
      IL_00fb:  add
      IL_00fc:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::LoadModule(native int,
                                                                                                                                                                                                                  uint64,
                                                                                                                                                                                                                  uint64,
                                                                                                                                                                                                                  uint32,
                                                                                                                                                                                                                  native int,
                                                                                                                                                                                                                  native int,
                                                                                                                                                                                                                  uint32,
                                                                                                                                                                                                                  uint32)
      IL_0102:  stind.i
      IL_0103:  ldloc.1
      IL_0104:  ldloc.0
      IL_0105:  dup
      IL_0106:  ldc.i4.1
      IL_0107:  add
      IL_0108:  stloc.0
      IL_0109:  conv.i
      IL_010a:  sizeof     [System.Runtime]System.IntPtr
      IL_0110:  mul
      IL_0111:  add
      IL_0112:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::UnloadModule(native int,
                                                                                                                                                                                                                    native int,
                                                                                                                                                                                                                    uint64)
      IL_0118:  stind.i
      IL_0119:  ldloc.1
      IL_011a:  ldloc.0
      IL_011b:  dup
      IL_011c:  ldc.i4.1
      IL_011d:  add
      IL_011e:  stloc.0
      IL_011f:  conv.i
      IL_0120:  sizeof     [System.Runtime]System.IntPtr
      IL_0126:  mul
      IL_0127:  add
      IL_0128:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::SystemError(native int,
                                                                                                                                                                                                                   uint32,
                                                                                                                                                                                                                   uint32)
      IL_012e:  stind.i
      IL_012f:  ldloc.1
      IL_0130:  ldloc.0
      IL_0131:  dup
      IL_0132:  ldc.i4.1
      IL_0133:  add
      IL_0134:  stloc.0
      IL_0135:  conv.i
      IL_0136:  sizeof     [System.Runtime]System.IntPtr
      IL_013c:  mul
      IL_013d:  add
      IL_013e:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::SessionStatus(native int,
                                                                                                                                                                                                                     valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION)
      IL_0144:  stind.i
      IL_0145:  ldloc.1
      IL_0146:  ldloc.0
      IL_0147:  dup
      IL_0148:  ldc.i4.1
      IL_0149:  add
      IL_014a:  stloc.0
      IL_014b:  conv.i
      IL_014c:  sizeof     [System.Runtime]System.IntPtr
      IL_0152:  mul
      IL_0153:  add
      IL_0154:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::ChangeDebuggeeState(native int,
                                                                                                                                                                                                                           valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS,
                                                                                                                                                                                                                           uint64)
      IL_015a:  stind.i
      IL_015b:  ldloc.1
      IL_015c:  ldloc.0
      IL_015d:  dup
      IL_015e:  ldc.i4.1
      IL_015f:  add
      IL_0160:  stloc.0
      IL_0161:  conv.i
      IL_0162:  sizeof     [System.Runtime]System.IntPtr
      IL_0168:  mul
      IL_0169:  add
      IL_016a:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::ChangeEngineState(native int,
                                                                                                                                                                                                                         valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES,
                                                                                                                                                                                                                         uint64)
      IL_0170:  stind.i
      IL_0171:  ldloc.1
      IL_0172:  ldloc.0
      IL_0173:  dup
      IL_0174:  ldc.i4.1
      IL_0175:  add
      IL_0176:  stloc.0
      IL_0177:  conv.i
      IL_0178:  sizeof     [System.Runtime]System.IntPtr
      IL_017e:  mul
      IL_017f:  add
      IL_0180:  ldftn      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::ChangeSymbolState(native int,
                                                                                                                                                                                                                         valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS,
                                                                                                                                                                                                                         uint64)
      IL_0186:  stind.i
      IL_0187:  ldloc.1
      IL_0188:  ret
    } // end of method IDebugEventCallbacksWideVtable::Create

    .method private hidebysig static int32 
            GetInterestMask(native int self,
                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT* pMask) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       17 (0x11)
      .maxstack  2
      .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks V_0)
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  stloc.0
      IL_0007:  ldarg.1
      IL_0008:  ldloc.0
      IL_0009:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::get_EventInterestMask()
      IL_000e:  stind.i4
      IL_000f:  ldc.i4.0
      IL_0010:  ret
    } // end of method IDebugEventCallbacksWideVtable::GetInterestMask

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            Breakpoint(native int self,
                       native int pBreakpoint) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [2]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       13 (0xd)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnBreakpoint(native int)
      IL_000c:  ret
    } // end of method IDebugEventCallbacksWideVtable::Breakpoint

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            Exception(native int self,
                      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64* pException,
                      uint32 firstChance) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       17 (0x11)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldc.i4.0
      IL_0009:  cgt.un
      IL_000b:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnException(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute),
                                                                                                                                                                                           bool)
      IL_0010:  ret
    } // end of method IDebugEventCallbacksWideVtable::Exception

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            CreateThread(native int self,
                         uint64 handle,
                         uint64 dataOffset,
                         uint64 startOffset) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       15 (0xf)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldarg.3
      IL_0009:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnCreateThread(uint64,
                                                                                                                                                                                              uint64,
                                                                                                                                                                                              uint64)
      IL_000e:  ret
    } // end of method IDebugEventCallbacksWideVtable::CreateThread

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            ExitThread(native int self,
                       int32 exitCode) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       13 (0xd)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnExitThread(int32)
      IL_000c:  ret
    } // end of method IDebugEventCallbacksWideVtable::ExitThread

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            CreateProcess(native int self,
                          uint64 imageFileHandle,
                          uint64 handle,
                          uint64 baseAddress,
                          uint32 moduleSize,
                          native int moduleNamePtr,
                          native int imageNamePtr,
                          uint32 checkSum,
                          uint32 timeDateStamp,
                          uint64 initialThreadHandle,
                          uint64 threadDataOffset,
                          uint64 startOffset) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [6]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [7]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       45 (0x2d)
      .maxstack  12
      .locals init (string V_0,
               string V_1)
      IL_0000:  ldarg.s    moduleNamePtr
      IL_0002:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_0007:  stloc.0
      IL_0008:  ldarg.s    imageNamePtr
      IL_000a:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_000f:  stloc.1
      IL_0010:  ldarg.0
      IL_0011:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0016:  ldarg.1
      IL_0017:  ldarg.2
      IL_0018:  ldarg.3
      IL_0019:  ldarg.s    moduleSize
      IL_001b:  ldloc.0
      IL_001c:  ldloc.1
      IL_001d:  ldarg.s    checkSum
      IL_001f:  ldarg.s    timeDateStamp
      IL_0021:  ldarg.s    initialThreadHandle
      IL_0023:  ldarg.s    threadDataOffset
      IL_0025:  ldarg.s    startOffset
      IL_0027:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnCreateProcess(uint64,
                                                                                                                                                                                               uint64,
                                                                                                                                                                                               uint64,
                                                                                                                                                                                               uint32,
                                                                                                                                                                                               string,
                                                                                                                                                                                               string,
                                                                                                                                                                                               uint32,
                                                                                                                                                                                               uint32,
                                                                                                                                                                                               uint64,
                                                                                                                                                                                               uint64,
                                                                                                                                                                                               uint64)
      IL_002c:  ret
    } // end of method IDebugEventCallbacksWideVtable::CreateProcess

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            ExitProcess(native int self,
                        int32 exitCode) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       13 (0xd)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnExitProcess(int32)
      IL_000c:  ret
    } // end of method IDebugEventCallbacksWideVtable::ExitProcess

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            LoadModule(native int self,
                       uint64 imageFileHandle,
                       uint64 baseAddress,
                       uint32 moduleSize,
                       native int moduleNamePtr,
                       native int imageNamePtr,
                       uint32 checkSum,
                       uint32 timeDateStamp) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [5]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [6]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       37 (0x25)
      .maxstack  8
      .locals init (string V_0,
               string V_1)
      IL_0000:  ldarg.s    moduleNamePtr
      IL_0002:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_0007:  stloc.0
      IL_0008:  ldarg.s    imageNamePtr
      IL_000a:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_000f:  stloc.1
      IL_0010:  ldarg.0
      IL_0011:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0016:  ldarg.1
      IL_0017:  ldarg.2
      IL_0018:  ldarg.3
      IL_0019:  ldloc.0
      IL_001a:  ldloc.1
      IL_001b:  ldarg.s    checkSum
      IL_001d:  ldarg.s    timeDateStamp
      IL_001f:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnLoadModule(uint64,
                                                                                                                                                                                            uint64,
                                                                                                                                                                                            uint32,
                                                                                                                                                                                            string,
                                                                                                                                                                                            string,
                                                                                                                                                                                            uint32,
                                                                                                                                                                                            uint32)
      IL_0024:  ret
    } // end of method IDebugEventCallbacksWideVtable::LoadModule

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            UnloadModule(native int self,
                         native int imageBaseNamePtr,
                         uint64 baseAddress) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [2]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       21 (0x15)
      .maxstack  3
      .locals init (string V_0)
      IL_0000:  ldarg.1
      IL_0001:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_0006:  stloc.0
      IL_0007:  ldarg.0
      IL_0008:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_000d:  ldloc.0
      IL_000e:  ldarg.2
      IL_000f:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnUnloadModule(string,
                                                                                                                                                                                              uint64)
      IL_0014:  ret
    } // end of method IDebugEventCallbacksWideVtable::UnloadModule

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            SystemError(native int self,
                        uint32 'error',
                        uint32 level) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnSystemError(uint32,
                                                                                                                                                                                             uint32)
      IL_000d:  ret
    } // end of method IDebugEventCallbacksWideVtable::SystemError

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            SessionStatus(native int self,
                          valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION status) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       13 (0xd)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnSessionStatus(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION)
      IL_000c:  ret
    } // end of method IDebugEventCallbacksWideVtable::SessionStatus

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            ChangeDebuggeeState(native int self,
                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS 'flags',
                                uint64 argument) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnDebuggeeChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS,
                                                                                                                                                                                                     uint64)
      IL_000d:  ret
    } // end of method IDebugEventCallbacksWideVtable::ChangeDebuggeeState

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            ChangeEngineState(native int self,
                              valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES 'flags',
                              uint64 argument) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnEngineChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES,
                                                                                                                                                                                                   uint64)
      IL_000d:  ret
    } // end of method IDebugEventCallbacksWideVtable::ChangeEngineState

    .method private hidebysig static valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS 
            ChangeSymbolState(native int self,
                              valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS 'flags',
                              uint64 argument) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks::OnSymbolChangeState(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS,
                                                                                                                                                                                                   uint64)
      IL_000d:  ret
    } // end of method IDebugEventCallbacksWideVtable::ChangeSymbolState

  } // end of class IDebugEventCallbacksWideVtable

  .field static assembly valuetype [System.Runtime]System.Guid IID_IDebugEventCallbacksWide
  .field private static initonly valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* s_wrapperEntry
  .field private static initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM '<Instance>k__BackingField'
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname static 
          class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM 
          get_Instance() cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::'<Instance>k__BackingField'
    IL_0005:  ret
  } // end of method DebugEventCallbacksCOM::get_Instance

  .method private hidebysig static valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* 
          InitializeComInterfaceEntry() cil managed
  {
    // Code size       65 (0x41)
    .maxstack  4
    .locals init (native int V_0,
             native int V_1,
             native int V_2,
             valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* V_3)
    IL_0000:  ldloca.s   V_0
    IL_0002:  ldloca.s   V_1
    IL_0004:  ldloca.s   V_2
    IL_0006:  call       void [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetIUnknownImpl(native int&,
                                                                                                                          native int&,
                                                                                                                          native int&)
    IL_000b:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM
    IL_0010:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0015:  sizeof     [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry
    IL_001b:  call       native int [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::AllocateTypeAssociatedMemory(class [System.Runtime]System.Type,
                                                                                                                                 int32)
    IL_0020:  call       void* [System.Runtime]System.IntPtr::op_Explicit(native int)
    IL_0025:  stloc.3
    IL_0026:  ldloc.3
    IL_0027:  ldsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::IID_IDebugEventCallbacksWide
    IL_002c:  stfld      valuetype [System.Runtime]System.Guid [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry::IID
    IL_0031:  ldloc.3
    IL_0032:  ldloc.0
    IL_0033:  ldloc.1
    IL_0034:  ldloc.2
    IL_0035:  call       native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM/IDebugEventCallbacksWideVtable::Create(native int,
                                                                                                                                                 native int,
                                                                                                                                                 native int)
    IL_003a:  stfld      native int [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry::Vtable
    IL_003f:  ldloc.3
    IL_0040:  ret
  } // end of method DebugEventCallbacksCOM::InitializeComInterfaceEntry

  .method family hidebysig virtual instance valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* 
          ComputeVtables(object obj,
                         valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateComInterfaceFlags 'flags',
                         [out] int32& count) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       49 (0x31)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  isinst     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks
    IL_0006:  brtrue.s   IL_0028

    IL_0008:  ldstr      "Type '"
    IL_000d:  ldarg.1
    IL_000e:  callvirt   instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
    IL_0013:  callvirt   instance string [System.Runtime]System.Type::get_FullName()
    IL_0018:  ldstr      "' is not an instance of IDebugEventCallbacks"
    IL_001d:  call       string [System.Runtime]System.String::Concat(string,
                                                                      string,
                                                                      string)
    IL_0022:  newobj     instance void [System.Runtime]System.InvalidOperationException::.ctor(string)
    IL_0027:  throw

    IL_0028:  ldarg.3
    IL_0029:  ldc.i4.1
    IL_002a:  stind.i4
    IL_002b:  ldsfld     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::s_wrapperEntry
    IL_0030:  ret
  } // end of method DebugEventCallbacksCOM::ComputeVtables

  .method family hidebysig virtual instance object 
          CreateObject(native int externalComObject,
                       valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateObjectFlags 'flags') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method DebugEventCallbacksCOM::CreateObject

  .method family hidebysig virtual instance void 
          ReleaseObjects(class [System.Runtime]System.Collections.IEnumerable objects) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method DebugEventCallbacksCOM::ReleaseObjects

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::.ctor()
    IL_0006:  ret
  } // end of method DebugEventCallbacksCOM::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       36 (0x24)
    .maxstack  8
    IL_0000:  ldstr      "0690e046-9c23-45ac-a04f-987ac29ad0d3"
    IL_0005:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_000a:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::IID_IDebugEventCallbacksWide
    IL_000f:  call       valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::InitializeComInterfaceEntry()
    IL_0014:  stsfld     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::s_wrapperEntry
    IL_0019:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::.ctor()
    IL_001e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::'<Instance>k__BackingField'
    IL_0023:  ret
  } // end of method DebugEventCallbacksCOM::.cctor

  .property class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM
          Instance()
  {
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .get class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::get_Instance()
  } // end of property DebugEventCallbacksCOM::Instance
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .method public hidebysig newslot specialname virtual 
          instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI 
          get_OutputInterestFlags() cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.3
    IL_0001:  ret
  } // end of method IDebugOutputCallbacks::get_OutputInterestFlags

  .method public hidebysig newslot virtual 
          instance void  OnFlush() cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method IDebugOutputCallbacks::OnFlush

  .method public hidebysig newslot abstract virtual 
          instance void  OnText(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 'flags',
                                string text,
                                uint64 args) cil managed
  {
  } // end of method IDebugOutputCallbacks::OnText

  .method public hidebysig newslot virtual 
          instance void  OnDml(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB cbf,
                               string dml,
                               uint64 args) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method IDebugOutputCallbacks::OnDml

  .property instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI
          OutputInterestFlags()
  {
    .get instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks::get_OutputInterestFlags()
  } // end of property IDebugOutputCallbacks::OutputInterestFlags
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM
       extends [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers
{
  .class abstract auto ansi sealed nested private beforefieldinit IDebugOutputCallbacksVtbl
         extends [System.Runtime]System.Object
  {
    .method public hidebysig static native int 
            Create(native int qi,
                   native int addref,
                   native int release) cil managed
    {
      .param [0]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [2]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [3]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       150 (0x96)
      .maxstack  4
      .locals init (int32 V_0,
               native int* V_1)
      IL_0000:  ldc.i4.0
      IL_0001:  stloc.0
      IL_0002:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM/IDebugOutputCallbacksVtbl
      IL_0007:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
      IL_000c:  sizeof     [System.Runtime]System.IntPtr
      IL_0012:  ldc.i4.6
      IL_0013:  mul
      IL_0014:  call       native int [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::AllocateTypeAssociatedMemory(class [System.Runtime]System.Type,
                                                                                                                                   int32)
      IL_0019:  call       void* [System.Runtime]System.IntPtr::op_Explicit(native int)
      IL_001e:  stloc.1
      IL_001f:  ldloc.1
      IL_0020:  ldloc.0
      IL_0021:  dup
      IL_0022:  ldc.i4.1
      IL_0023:  add
      IL_0024:  stloc.0
      IL_0025:  conv.i
      IL_0026:  sizeof     [System.Runtime]System.IntPtr
      IL_002c:  mul
      IL_002d:  add
      IL_002e:  ldarg.0
      IL_002f:  stind.i
      IL_0030:  ldloc.1
      IL_0031:  ldloc.0
      IL_0032:  dup
      IL_0033:  ldc.i4.1
      IL_0034:  add
      IL_0035:  stloc.0
      IL_0036:  conv.i
      IL_0037:  sizeof     [System.Runtime]System.IntPtr
      IL_003d:  mul
      IL_003e:  add
      IL_003f:  ldarg.1
      IL_0040:  stind.i
      IL_0041:  ldloc.1
      IL_0042:  ldloc.0
      IL_0043:  dup
      IL_0044:  ldc.i4.1
      IL_0045:  add
      IL_0046:  stloc.0
      IL_0047:  conv.i
      IL_0048:  sizeof     [System.Runtime]System.IntPtr
      IL_004e:  mul
      IL_004f:  add
      IL_0050:  ldarg.2
      IL_0051:  stind.i
      IL_0052:  ldloc.1
      IL_0053:  ldloc.0
      IL_0054:  dup
      IL_0055:  ldc.i4.1
      IL_0056:  add
      IL_0057:  stloc.0
      IL_0058:  conv.i
      IL_0059:  sizeof     [System.Runtime]System.IntPtr
      IL_005f:  mul
      IL_0060:  add
      IL_0061:  ldftn      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM/IDebugOutputCallbacksVtbl::Ignore(native int)
      IL_0067:  stind.i
      IL_0068:  ldloc.1
      IL_0069:  ldloc.0
      IL_006a:  dup
      IL_006b:  ldc.i4.1
      IL_006c:  add
      IL_006d:  stloc.0
      IL_006e:  conv.i
      IL_006f:  sizeof     [System.Runtime]System.IntPtr
      IL_0075:  mul
      IL_0076:  add
      IL_0077:  ldftn      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM/IDebugOutputCallbacksVtbl::GetInterestMask(native int,
                                                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI*)
      IL_007d:  stind.i
      IL_007e:  ldloc.1
      IL_007f:  ldloc.0
      IL_0080:  dup
      IL_0081:  ldc.i4.1
      IL_0082:  add
      IL_0083:  stloc.0
      IL_0084:  conv.i
      IL_0085:  sizeof     [System.Runtime]System.IntPtr
      IL_008b:  mul
      IL_008c:  add
      IL_008d:  ldftn      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM/IDebugOutputCallbacksVtbl::Output(native int,
                                                                                                                                          valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB,
                                                                                                                                          valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
                                                                                                                                          uint64,
                                                                                                                                          native int)
      IL_0093:  stind.i
      IL_0094:  ldloc.1
      IL_0095:  ret
    } // end of method IDebugOutputCallbacksVtbl::Create

    .method private hidebysig static int32 
            Ignore(native int self) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       2 (0x2)
      .maxstack  8
      IL_0000:  ldc.i4.0
      IL_0001:  ret
    } // end of method IDebugOutputCallbacksVtbl::Ignore

    .method private hidebysig static int32 
            GetInterestMask(native int self,
                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI* pInterest) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       17 (0x11)
      .maxstack  2
      .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks V_0)
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  stloc.0
      IL_0007:  ldarg.1
      IL_0008:  ldloc.0
      IL_0009:  callvirt   instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks::get_OutputInterestFlags()
      IL_000e:  stind.i4
      IL_000f:  ldc.i4.0
      IL_0010:  ret
    } // end of method IDebugOutputCallbacksVtbl::GetInterestMask

    .method private hidebysig static int32 
            Output(native int self,
                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB cb,
                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT 'flags',
                   uint64 args,
                   native int textPtr) cil managed
    {
      .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [1]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [5]
      .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       38 (0x26)
      .maxstack  4
      .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks V_0,
               string V_1)
      IL_0000:  ldarg.0
      IL_0001:  call       !!0 [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch::GetInstance<class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks>(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceDispatch*)
      IL_0006:  stloc.0
      IL_0007:  ldarg.1
      IL_0008:  ldc.i4.1
      IL_0009:  bne.un.s   IL_0013

      IL_000b:  ldloc.0
      IL_000c:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks::OnFlush()
      IL_0011:  br.s       IL_0024

      IL_0013:  ldarg.s    textPtr
      IL_0015:  call       string [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::PtrToStringUni(native int)
      IL_001a:  stloc.1
      IL_001b:  ldloc.0
      IL_001c:  ldarg.2
      IL_001d:  ldloc.1
      IL_001e:  ldarg.3
      IL_001f:  callvirt   instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks::OnText(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
                                                                                                                      string,
                                                                                                                      uint64)
      IL_0024:  ldc.i4.0
      IL_0025:  ret
    } // end of method IDebugOutputCallbacksVtbl::Output

  } // end of class IDebugOutputCallbacksVtbl

  .field static assembly valuetype [System.Runtime]System.Guid IID_IOutputCallbacks2
  .field private static initonly valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* s_wrapperEntry
  .field private static initonly class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM '<Instance>k__BackingField'
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname static 
          class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM 
          get_Instance() cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::'<Instance>k__BackingField'
    IL_0005:  ret
  } // end of method DebugOutputCallbacksCOM::get_Instance

  .method private hidebysig static valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* 
          InitializeComInterfaceEntry() cil managed
  {
    // Code size       65 (0x41)
    .maxstack  4
    .locals init (native int V_0,
             native int V_1,
             native int V_2,
             valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* V_3)
    IL_0000:  ldloca.s   V_0
    IL_0002:  ldloca.s   V_1
    IL_0004:  ldloca.s   V_2
    IL_0006:  call       void [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetIUnknownImpl(native int&,
                                                                                                                          native int&,
                                                                                                                          native int&)
    IL_000b:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM
    IL_0010:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0015:  sizeof     [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry
    IL_001b:  call       native int [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::AllocateTypeAssociatedMemory(class [System.Runtime]System.Type,
                                                                                                                                 int32)
    IL_0020:  call       void* [System.Runtime]System.IntPtr::op_Explicit(native int)
    IL_0025:  stloc.3
    IL_0026:  ldloc.3
    IL_0027:  ldsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::IID_IOutputCallbacks2
    IL_002c:  stfld      valuetype [System.Runtime]System.Guid [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry::IID
    IL_0031:  ldloc.3
    IL_0032:  ldloc.0
    IL_0033:  ldloc.1
    IL_0034:  ldloc.2
    IL_0035:  call       native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM/IDebugOutputCallbacksVtbl::Create(native int,
                                                                                                                                             native int,
                                                                                                                                             native int)
    IL_003a:  stfld      native int [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry::Vtable
    IL_003f:  ldloc.3
    IL_0040:  ret
  } // end of method DebugOutputCallbacksCOM::InitializeComInterfaceEntry

  .method family hidebysig virtual instance valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* 
          ComputeVtables(object obj,
                         valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateComInterfaceFlags 'flags',
                         [out] int32& count) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       49 (0x31)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  isinst     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks
    IL_0006:  brtrue.s   IL_0028

    IL_0008:  ldstr      "Type '"
    IL_000d:  ldarg.1
    IL_000e:  callvirt   instance class [System.Runtime]System.Type [System.Runtime]System.Object::GetType()
    IL_0013:  callvirt   instance string [System.Runtime]System.Type::get_FullName()
    IL_0018:  ldstr      "' is not an instance of IDebugOutputCallbacks"
    IL_001d:  call       string [System.Runtime]System.String::Concat(string,
                                                                      string,
                                                                      string)
    IL_0022:  newobj     instance void [System.Runtime]System.InvalidOperationException::.ctor(string)
    IL_0027:  throw

    IL_0028:  ldarg.3
    IL_0029:  ldc.i4.1
    IL_002a:  stind.i4
    IL_002b:  ldsfld     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::s_wrapperEntry
    IL_0030:  ret
  } // end of method DebugOutputCallbacksCOM::ComputeVtables

  .method family hidebysig virtual instance object 
          CreateObject(native int externalComObject,
                       valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateObjectFlags 'flags') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method DebugOutputCallbacksCOM::CreateObject

  .method family hidebysig virtual instance void 
          ReleaseObjects(class [System.Runtime]System.Collections.IEnumerable objects) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method DebugOutputCallbacksCOM::ReleaseObjects

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::.ctor()
    IL_0006:  ret
  } // end of method DebugOutputCallbacksCOM::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       36 (0x24)
    .maxstack  8
    IL_0000:  ldstr      "67721fe9-56d2-4a44-a325-2b65513ce6eb"
    IL_0005:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_000a:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::IID_IOutputCallbacks2
    IL_000f:  call       valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::InitializeComInterfaceEntry()
    IL_0014:  stsfld     valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::s_wrapperEntry
    IL_0019:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::.ctor()
    IL_001e:  stsfld     class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::'<Instance>k__BackingField'
    IL_0023:  ret
  } // end of method DebugOutputCallbacksCOM::.cctor

  .property class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM
          Instance()
  {
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .get class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::get_Instance()
  } // end of property DebugOutputCallbacksCOM::Instance
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .field public static literal int32 DEBUG_ANY_ID = int32(0xFFFFFFFF)
  .method public hidebysig newslot specialname abstract virtual 
          instance string  get_SymbolPath() cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugSymbols::get_SymbolPath

  .method public hidebysig newslot specialname abstract virtual 
          instance void  set_SymbolPath(string 'value') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugSymbols::set_SymbolPath

  .method public hidebysig newslot abstract virtual 
          instance int32  GetNumberModules([out] int32& modules,
                                           [out] int32& unloadedModules) cil managed
  {
  } // end of method IDebugSymbols::GetNumberModules

  .method public hidebysig newslot abstract virtual 
          instance int32  GetImageBase(int32 index,
                                       [out] uint64& baseAddress) cil managed
  {
  } // end of method IDebugSymbols::GetImageBase

  .method public hidebysig newslot abstract virtual 
          instance int32  Reload(string module) cil managed
  {
  } // end of method IDebugSymbols::Reload

  .method public hidebysig newslot abstract virtual 
          instance int32  GetModuleParameters(valuetype [System.Runtime]System.ReadOnlySpan`1<uint64> baseAddresses,
                                              valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS> parameters) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  } // end of method IDebugSymbols::GetModuleParameters

  .method public hidebysig newslot abstract virtual 
          instance int32  GetModuleParameters(uint64 baseAddress,
                                              [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS& parameters) cil managed
  {
  } // end of method IDebugSymbols::GetModuleParameters

  .method public hidebysig newslot abstract virtual 
          instance int32  GetModuleVersionInformation(int32 index,
                                                      uint64 address,
                                                      string item,
                                                      valuetype [System.Runtime]System.Span`1<uint8> buffer) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param [3]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  } // end of method IDebugSymbols::GetModuleVersionInformation

  .method public hidebysig newslot abstract virtual 
          instance int32  GetModuleName(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME which,
                                        uint64 baseAddress,
                                        [out] string& name) cil managed
  {
  } // end of method IDebugSymbols::GetModuleName

  .method public hidebysig newslot abstract virtual 
          instance int32  GetModuleByOffset(uint64 baseAddr,
                                            int32 nextIndex,
                                            [out] int32& index,
                                            [out] uint64& claimedBaseAddr) cil managed
  {
  } // end of method IDebugSymbols::GetModuleByOffset

  .method public hidebysig newslot abstract virtual 
          instance bool  GetNameByOffset(uint64 address,
                                         [out] string& name,
                                         [out] uint64& displacement) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [2]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
  } // end of method IDebugSymbols::GetNameByOffset

  .method public hidebysig newslot abstract virtual 
          instance bool  GetNameByInlineContext(uint64 offset,
                                                uint32 inlineContext,
                                                [out] string& name,
                                                [out] uint64& displacement) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
  } // end of method IDebugSymbols::GetNameByInlineContext

  .method public hidebysig newslot abstract virtual 
          instance bool  GetOffsetByName(string name,
                                         [out] uint64& offset) cil managed
  {
  } // end of method IDebugSymbols::GetOffsetByName

  .method public hidebysig newslot abstract virtual 
          instance int32  GetTypeId(uint64 moduleBase,
                                    string name,
                                    [out] uint64& typeId) cil managed
  {
  } // end of method IDebugSymbols::GetTypeId

  .method public hidebysig newslot abstract virtual 
          instance int32  GetFieldOffset(uint64 moduleBase,
                                         uint64 typeId,
                                         string name,
                                         [out] uint64& offset) cil managed
  {
  } // end of method IDebugSymbols::GetFieldOffset

  .property instance string SymbolPath()
  {
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .get instance string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::get_SymbolPath()
    .set instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::set_SymbolPath(string)
  } // end of property IDebugSymbols::SymbolPath
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols

.class interface public abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
{
  .method public hidebysig newslot specialname abstract virtual 
          instance int32  get_ProcessSystemId() cil managed
  {
  } // end of method IDebugSystemObjects::get_ProcessSystemId

  .method public hidebysig newslot specialname abstract virtual 
          instance int32  get_CurrentThreadId() cil managed
  {
  } // end of method IDebugSystemObjects::get_CurrentThreadId

  .method public hidebysig newslot specialname abstract virtual 
          instance void  set_CurrentThreadId(int32 'value') cil managed
  {
  } // end of method IDebugSystemObjects::set_CurrentThreadId

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentThreadTeb([out] uint64& teb) cil managed
  {
  } // end of method IDebugSystemObjects::GetCurrentThreadTeb

  .method public hidebysig newslot abstract virtual 
          instance int32  GetNumberThreads([out] int32& threadCount) cil managed
  {
  } // end of method IDebugSystemObjects::GetNumberThreads

  .method public hidebysig newslot abstract virtual 
          instance int32  GetThreadIdBySystemId(int32 systemId,
                                                [out] int32& threadId) cil managed
  {
  } // end of method IDebugSystemObjects::GetThreadIdBySystemId

  .method public hidebysig newslot abstract virtual 
          instance int32  GetThreadSystemIDs(valuetype [System.Runtime]System.Span`1<uint32> sysIds) cil managed
  {
  } // end of method IDebugSystemObjects::GetThreadSystemIDs

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentProcessUpTime([out] valuetype [System.Runtime]System.TimeSpan& upTime) cil managed
  {
  } // end of method IDebugSystemObjects::GetCurrentProcessUpTime

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentProcessExecutableNameWide([out] string& exeName) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  } // end of method IDebugSystemObjects::GetCurrentProcessExecutableNameWide

  .method public hidebysig newslot abstract virtual 
          instance int32  GetCurrentProcessTeb([out] uint64& teb) cil managed
  {
  } // end of method IDebugSystemObjects::GetCurrentProcessTeb

  .property instance int32 ProcessSystemId()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_ProcessSystemId()
  } // end of property IDebugSystemObjects::ProcessSystemId
  .property instance int32 CurrentThreadId()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_CurrentThreadId()
    .set instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId(int32)
  } // end of property IDebugSystemObjects::CurrentThreadId
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects

.class private abstract auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods
       extends [System.Runtime]System.Object
{
  .method assembly hidebysig static pinvokeimpl("dbgeng.dll" winapi) 
          int32  DebugCreate([in] valuetype [System.Runtime]System.Guid& riid,
                             [out] native int& pDebugClient) cil managed preservesig
  {
    .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DefaultDllImportSearchPathsAttribute::.ctor(valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.DllImportSearchPath) = ( 01 00 00 00 00 00 00 00 ) 
    .param [1]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  }
  .method assembly hidebysig static pinvokeimpl("kernel32" ansi lasterr winapi) 
          native int  LoadLibrary(string  marshal( lpstr) lpFileName) cil managed preservesig
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  }
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.NativeMethods

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH KERNEL_CONNECTION = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH LOCAL_KERNEL = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH EXDI_DRIVER = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH DEFAULT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH NONINVASIVE = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH EXISTING = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH NONINVASIVE_NO_SUSPEND = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH INVASIVE_NO_INITIAL_BREAK = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH INVASIVE_RESUME_PROCESS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH NONINVASIVE_ALLOW_PARTIAL = uint32(0x00000020)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS ALL = uint32(0xFFFFFFFF)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS REGISTERS = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS DATA = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS REFRESH = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CDS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES ALL = uint32(0xFFFFFFFF)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES CURRENT_THREAD = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES EFFECTIVE_PROCESSOR = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES BREAKPOINTS = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES CODE_LEVEL = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES EXECUTION_STATUS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES ENGINE_OPTIONS = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES LOG_FILE = uint32(0x00000040)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES RADIX = uint32(0x00000080)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES EVENT_FILTERS = uint32(0x00000100)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES PROCESS_OPTIONS = uint32(0x00000200)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES EXTENSIONS = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES SYSTEMS = uint32(0x00000800)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES ASSEMBLY_OPTIONS = uint32(0x00001000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES EXPRESSION_SYNTAX = uint32(0x00002000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES TEXT_REPLACEMENTS = uint32(0x00004000)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CES

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS DEFAULT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS DEBUG_PROCESS = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS DEBUG_ONLY_THIS_PROCESS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS NO_DEBUG_HEAP = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS THROUGH_RTL = uint32(0x00010000)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS
       extends [System.Runtime]System.ValueType
{
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS CreateFlags
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS EngCreateFlags
  .field public uint32 VerifierFlags
  .field private initonly uint32 Reserved
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS ALL = uint32(0xFFFFFFFF)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS LOADS = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS UNLOADS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS SCOPE = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS PATHS = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS SYMBOL_OPTIONS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS TYPE_OPTIONS = uint32(0x00000020)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CSS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP SMALL = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP DEFAULT = uint32(0x00000401)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP FULL = uint32(0x00000402)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP IMAGE_FILE = uint32(0x00000403)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP TRACE_LOG = uint32(0x00000404)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP WINDOWS_CD = uint32(0x00000405)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP KERNEL_DUMP = uint32(0x00000401)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP KERNEL_SMALL_DUMP = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP KERNEL_FULL_DUMP = uint32(0x00000402)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS DEFAULT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS INHERIT_HANDLES = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS USE_VERIFIER_FLAGS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS USE_IMPLICIT_COMMAND_LINE = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ECREATE_PROCESS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END PASSIVE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END ACTIVE_TERMINATE = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END ACTIVE_DETACH = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END END_REENTRANT = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END END_DISCONNECT = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT NONE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT IGNORE_DBGHELP_VERSION = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT IGNORE_EXTENSION_VERSIONS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT ALLOW_NETWORK_PATHS = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISALLOW_NETWORK_PATHS = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT NETWORK_PATHS = uint32(0x0000000C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT IGNORE_LOADER_EXCEPTIONS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT INITIAL_BREAK = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT INITIAL_MODULE_BREAK = uint32(0x00000040)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT FINAL_BREAK = uint32(0x00000080)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT NO_EXECUTE_REPEAT = uint32(0x00000100)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT FAIL_INCOMPLETE_INFORMATION = uint32(0x00000200)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT ALLOW_READ_ONLY_BREAKPOINTS = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT SYNCHRONIZE_BREAKPOINTS = uint32(0x00000800)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISALLOW_SHELL_COMMANDS = uint32(0x00001000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT KD_QUIET_MODE = uint32(0x00002000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISABLE_MANAGED_SUPPORT = uint32(0x00004000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISABLE_MODULE_SYMBOL_LOAD = uint32(0x00008000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISABLE_EXECUTION_COMMANDS = uint32(0x00010000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT DISALLOW_IMAGE_FILE_MAPPING = uint32(0x00020000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT PREFER_DML = uint32(0x00040000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT ALL = uint32(0x0007FFFF)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT NONE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT BREAKPOINT = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT EXCEPTION = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT CREATE_THREAD = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT EXIT_THREAD = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT CREATE_PROCESS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT EXIT_PROCESS = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT LOAD_MODULE = uint32(0x00000040)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT UNLOAD_MODULE = uint32(0x00000080)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT SYSTEM_ERROR = uint32(0x00000100)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT SESSION_STATUS = uint32(0x00000200)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT CHANGE_DEBUGGEE_STATE = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT CHANGE_ENGINE_STATE = uint32(0x00000800)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT CHANGE_SYMBOL_STATE = uint32(0x00001000)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE DEFAULT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE ECHO = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE NOT_LOGGED = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE NO_REPEAT = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT DEFAULT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT CAB_SECONDARY_ALL_IMAGES = uint32(0x10000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT WRITE_CAB = uint32(0x20000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT CAB_SECONDARY_FILES = uint32(0x40000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT NO_OVERWRITE = uint32(0x80000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_FULL_MEMORY = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_HANDLE_DATA = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_UNLOADED_MODULES = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_INDIRECT_MEMORY = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_DATA_SEGMENTS = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_FILTER_MEMORY = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_FILTER_PATHS = uint32(0x00000040)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_PROCESS_THREAD_DATA = uint32(0x00000080)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_PRIVATE_READ_WRITE_MEMORY = uint32(0x00000100)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_NO_OPTIONAL_DATA = uint32(0x00000200)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_FULL_MEMORY_INFO = uint32(0x00000400)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_THREAD_INFO = uint32(0x00000800)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_CODE_SEGMENTS = uint32(0x00001000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_NO_AUXILIARY_STATE = uint32(0x00002000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_FULL_AUXILIARY_STATE = uint32(0x00004000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT USER_SMALL_IGNORE_INACCESSIBLE_MEM = uint32(0x08000000)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION
       extends [System.Runtime]System.ValueType
{
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64 ExceptionRecord
  .field public uint32 FirstChance
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME IMAGE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME MODULE = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME LOADED_IMAGE = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME SYMBOL_FILE = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME MAPPED_IMAGE = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE LOADED = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE UNLOADED = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE USER_MODE = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE EXE_MODULE = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE EXPLICIT = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE SECONDARY = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE SYNTHETIC = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE SYM_BAD_CHECKSUM = uint32(0x00010000)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS
       extends [System.Runtime]System.ValueType
{
  .class sequential ansi sealed nested public beforefieldinit '<Reserved>e__FixedBuffer'
         extends [System.Runtime]System.ValueType
  {
    .pack 0
    .size 16
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.UnsafeValueTypeAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public uint64 FixedElementField
  } // end of class '<Reserved>e__FixedBuffer'

  .field public uint64 Base
  .field public uint32 Size
  .field public uint32 TimeDateStamp
  .field public uint32 Checksum
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE Flags
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE SymbolType
  .field public uint32 ImageNameSize
  .field public uint32 ModuleNameSize
  .field public uint32 LoadedImageNameSize
  .field public uint32 SymbolFileNameSize
  .field public uint32 MappedImageNameSize
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS/'<Reserved>e__FixedBuffer' Reserved
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.FixedBufferAttribute::.ctor(class [System.Runtime]System.Type,
                                                                                                    int32) = ( 01 00 60 53 79 73 74 65 6D 2E 55 49 6E 74 36 34   // ..`System.UInt64
                                                                                                               2C 20 53 79 73 74 65 6D 2E 52 75 6E 74 69 6D 65   // , System.Runtime
                                                                                                               2C 20 56 65 72 73 69 6F 6E 3D 36 2E 30 2E 30 2E   // , Version=6.0.0.
                                                                                                               30 2C 20 43 75 6C 74 75 72 65 3D 6E 65 75 74 72   // 0, Culture=neutr
                                                                                                               61 6C 2C 20 50 75 62 6C 69 63 4B 65 79 54 6F 6B   // al, PublicKeyTok
                                                                                                               65 6E 3D 62 30 33 66 35 66 37 66 31 31 64 35 30   // en=b03f5f7f11d50
                                                                                                               61 33 61 02 00 00 00 00 00 )                      // a3a......
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB EXPLICIT_FLUSH = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB DML_HAS_TAGS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB DML_HAS_SPECIAL_CHARACTERS = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCB

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI NONE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI EXPLICIT_FLUSH = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI TEXT = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI DML = uint32(0x00000004)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCBI

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL THIS_CLIENT = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL ALL_CLIENTS = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL ALL_OTHER_CLIENTS = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL IGNORE = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL LOG_ONLY = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL SEND_MASK = uint32(0x00000007)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL NOT_LOGGED = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL OVERRIDE_MASK = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL DML = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL AMBIENT_DML = uint32(0xFFFFFFFE)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL AMBIENT_TEXT = uint32(0xFFFFFFFF)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT
       extends [System.Runtime]System.Enum
{
  .custom instance void [System.Runtime]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT NORMAL = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT ERROR = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT WARNING = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT VERBOSE = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT PROMPT = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT PROMPT_REGISTERS = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT EXTENSION_WARNING = uint32(0x00000040)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT DEBUGGEE = uint32(0x00000080)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT DEBUGGEE_PROMPT = uint32(0x00000100)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT SYMBOLS = uint32(0x00000200)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT ALL = uint32(0x000003FF)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM
       extends [System.Runtime]System.ValueType
{
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE StreamType
  .field public uint32 Flags
  .field public uint32 Offset
  .field public native int Buffer
  .field public uint32 BufferSize
  .field public uint32 BufferUsed
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION ACTIVE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION END_SESSION_ACTIVE_TERMINATE = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION END_SESSION_ACTIVE_DETACH = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION END_SESSION_PASSIVE = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION END = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION REBOOT = uint32(0x00000005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION HIBERNATE = uint32(0x00000006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION FAILURE = uint32(0x00000007)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SESSION

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX
       extends [System.Runtime]System.ValueType
{
  .class sequential ansi sealed nested public beforefieldinit '<Params>e__FixedBuffer'
         extends [System.Runtime]System.ValueType
  {
    .pack 0
    .size 32
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.UnsafeValueTypeAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public uint64 FixedElementField
  } // end of class '<Params>e__FixedBuffer'

  .class sequential ansi sealed nested public beforefieldinit '<Reserved>e__FixedBuffer'
         extends [System.Runtime]System.ValueType
  {
    .pack 0
    .size 48
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.UnsafeValueTypeAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public uint64 FixedElementField
  } // end of class '<Reserved>e__FixedBuffer'

  .field public uint64 InstructionPointer
  .field public uint64 ReturnOffset
  .field public uint64 FrameOffset
  .field public uint64 StackOffset
  .field public uint64 FuncTableEntry
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX/'<Params>e__FixedBuffer' Params
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.FixedBufferAttribute::.ctor(class [System.Runtime]System.Type,
                                                                                                    int32) = ( 01 00 60 53 79 73 74 65 6D 2E 55 49 6E 74 36 34   // ..`System.UInt64
                                                                                                               2C 20 53 79 73 74 65 6D 2E 52 75 6E 74 69 6D 65   // , System.Runtime
                                                                                                               2C 20 56 65 72 73 69 6F 6E 3D 36 2E 30 2E 30 2E   // , Version=6.0.0.
                                                                                                               30 2C 20 43 75 6C 74 75 72 65 3D 6E 65 75 74 72   // 0, Culture=neutr
                                                                                                               61 6C 2C 20 50 75 62 6C 69 63 4B 65 79 54 6F 6B   // al, PublicKeyTok
                                                                                                               65 6E 3D 62 30 33 66 35 66 37 66 31 31 64 35 30   // en=b03f5f7f11d50
                                                                                                               61 33 61 04 00 00 00 00 00 )                      // a3a......
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX/'<Reserved>e__FixedBuffer' Reserved
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.FixedBufferAttribute::.ctor(class [System.Runtime]System.Type,
                                                                                                    int32) = ( 01 00 60 53 79 73 74 65 6D 2E 55 49 6E 74 36 34   // ..`System.UInt64
                                                                                                               2C 20 53 79 73 74 65 6D 2E 52 75 6E 74 69 6D 65   // , System.Runtime
                                                                                                               2C 20 56 65 72 73 69 6F 6E 3D 36 2E 30 2E 30 2E   // , Version=6.0.0.
                                                                                                               30 2C 20 43 75 6C 74 75 72 65 3D 6E 65 75 74 72   // 0, Culture=neutr
                                                                                                               61 6C 2C 20 50 75 62 6C 69 63 4B 65 79 54 6F 6B   // al, PublicKeyTok
                                                                                                               65 6E 3D 62 30 33 66 35 66 37 66 31 31 64 35 30   // en=b03f5f7f11d50
                                                                                                               61 33 61 06 00 00 00 00 00 )                      // a3a......
  .field public int32 Virtual
  .field public int32 FrameNumber
  .field public uint32 InlineFrameContext
  .field private initonly int32 Reserved1
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS NO_CHANGE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS GO = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS GO_HANDLED = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS GO_NOT_HANDLED = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS STEP_OVER = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS STEP_INTO = uint32(0x00000005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS BREAK = uint32(0x00000006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS NO_DEBUGGEE = uint32(0x00000007)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS STEP_BRANCH = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS IGNORE_EVENT = uint32(0x00000009)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS RESTART_REQUESTED = uint32(0x0000000A)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS REVERSE_GO = uint32(0x0000000B)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS REVERSE_STEP_BRANCH = uint32(0x0000000C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS REVERSE_STEP_OVER = uint32(0x0000000D)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS REVERSE_STEP_INTO = uint32(0x0000000E)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS OUT_OF_SYNC = uint32(0x0000000F)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS WAIT_INPUT = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS TIMEOUT = uint32(0x00000011)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS MASK = uint32(0x0000001F)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE NONE = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE COFF = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE CODEVIEW = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE PDB = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE EXPORT = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE DEFERRED = uint32(0x00000005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE SYM = uint32(0x00000006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE DIA = uint32(0x00000007)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_SYMTYPE

.class public sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64
       extends [System.Runtime]System.ValueType
{
  .class sequential ansi sealed nested public beforefieldinit '<ExceptionInformation>e__FixedBuffer'
         extends [System.Runtime]System.ValueType
  {
    .pack 0
    .size 120
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.UnsafeValueTypeAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public uint64 FixedElementField
  } // end of class '<ExceptionInformation>e__FixedBuffer'

  .field public uint32 ExceptionCode
  .field public uint32 ExceptionFlags
  .field public uint64 ExceptionRecord
  .field public uint64 ExceptionAddress
  .field public uint32 NumberParameters
  .field private initonly uint32 __unusedAlignment
  .field public valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64/'<ExceptionInformation>e__FixedBuffer' ExceptionInformation
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.FixedBufferAttribute::.ctor(class [System.Runtime]System.Type,
                                                                                                    int32) = ( 01 00 60 53 79 73 74 65 6D 2E 55 49 6E 74 36 34   // ..`System.UInt64
                                                                                                               2C 20 53 79 73 74 65 6D 2E 52 75 6E 74 69 6D 65   // , System.Runtime
                                                                                                               2C 20 56 65 72 73 69 6F 6E 3D 36 2E 30 2E 30 2E   // , Version=6.0.0.
                                                                                                               30 2C 20 43 75 6C 74 75 72 65 3D 6E 65 75 74 72   // 0, Culture=neutr
                                                                                                               61 6C 2C 20 50 75 62 6C 69 63 4B 65 79 54 6F 6B   // al, PublicKeyTok
                                                                                                               65 6E 3D 62 30 33 66 35 66 37 66 31 31 64 35 30   // en=b03f5f7f11d50
                                                                                                               61 33 61 0F 00 00 00 00 00 )                      // a3a......
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.EXCEPTION_RECORD64

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngCom
       extends [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers
{
  .field public static literal string DbgEngDll = "dbgeng.dll"
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .method family hidebysig virtual instance valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers/ComInterfaceEntry* 
          ComputeVtables(object obj,
                         valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateComInterfaceFlags 'flags',
                         [out] int32& count) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldarg.3
    IL_0001:  ldc.i4.0
    IL_0002:  stind.i4
    IL_0003:  ldc.i4.0
    IL_0004:  conv.u
    IL_0005:  ret
  } // end of method DbgEngCom::ComputeVtables

  .method family hidebysig virtual instance object 
          CreateObject(native int externalComObject,
                       valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateObjectFlags 'flags') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       22 (0x16)
    .maxstack  8
    IL_0000:  ldarg.2
    IL_0001:  ldc.i4.2
    IL_0002:  beq.s      IL_000f

    IL_0004:  ldstr      "Only 'UniqueInstance' is supported."
    IL_0009:  newobj     instance void [System.Runtime]System.NotSupportedException::.ctor(string)
    IL_000e:  throw

    IL_000f:  ldarg.1
    IL_0010:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::.ctor(native int)
    IL_0015:  ret
  } // end of method DbgEngCom::CreateObject

  .method family hidebysig virtual instance void 
          ReleaseObjects(class [System.Runtime]System.Collections.IEnumerable objects) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method DbgEngCom::ReleaseObjects

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::.ctor()
    IL_0006:  ret
  } // end of method DbgEngCom::.ctor

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngCom

.class private auto ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper
       extends [System.Runtime]System.Object
       implements [System.Runtime.InteropServices]System.Runtime.InteropServices.IDynamicInterfaceCastable,
                  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider,
                  [System.Runtime]System.IDisposable
{
  .field static assembly valuetype [System.Runtime]System.Guid IID_IDebugClient5
  .field private static valuetype [System.Runtime]System.Guid IID_IDebugControl5
  .field private static valuetype [System.Runtime]System.Guid IID_IDebugDataSpaces2
  .field private static valuetype [System.Runtime]System.Guid IID_IDebugSymbols3
  .field private static valuetype [System.Runtime]System.Guid IID_IDebugSystemObjects4
  .field private static valuetype [System.Runtime]System.Guid IID_IDebugAdvanced2
  .field private initonly native int _client
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int _control
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int _spaces
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int _symbols
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int _systemObjects
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int _advanced
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool _disposed
  .field private static int32 _alive
  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugClient() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugClient
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_client
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugClient

  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugControl() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugControl
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_control
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugControl

  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugDataSpaces() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugDataSpaces
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_spaces
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugDataSpaces

  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSymbols() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSymbols
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_symbols
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSymbols

  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSystemObjects() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSystemObjects
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_systemObjects
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSystemObjects

  .method private hidebysig newslot specialname virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugAdvanced() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugAdvanced
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_advanced
    IL_0006:  ret
  } // end of method DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugAdvanced

  .method assembly hidebysig specialname rtspecialname 
          instance void  .ctor(native int pUnknown) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       197 (0xc5)
    .maxstack  3
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ldsflda    int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_alive
    IL_000b:  ldc.i4.1
    IL_000c:  call       int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&,
                                                                                        int32)
    IL_0011:  ldc.i4.1
    IL_0012:  bne.un.s   IL_001f

    IL_0014:  ldstr      "DbgEng doesn't properly handle multiple instances "
    + "simultaneously.  This can lead to some undefined behavior."
    IL_0019:  newobj     instance void [System.Runtime]System.NotSupportedException::.ctor(string)
    IL_001e:  throw

    IL_001f:  ldarg.1
    IL_0020:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugClient5
    IL_0025:  ldarg.0
    IL_0026:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_client
    IL_002b:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_0030:  brfalse.s  IL_003d

    IL_0032:  ldstr      "This IUnknown pointer does not implement IDebugCli"
    + "ent5."
    IL_0037:  newobj     instance void [System.Runtime]System.NotSupportedException::.ctor(string)
    IL_003c:  throw

    IL_003d:  ldarg.1
    IL_003e:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugControl5
    IL_0043:  ldarg.0
    IL_0044:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_control
    IL_0049:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_004e:  brfalse.s  IL_0058

    IL_0050:  ldarg.0
    IL_0051:  ldc.i4.0
    IL_0052:  conv.i
    IL_0053:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_control
    IL_0058:  ldarg.1
    IL_0059:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugDataSpaces2
    IL_005e:  ldarg.0
    IL_005f:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_spaces
    IL_0064:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_0069:  brfalse.s  IL_0073

    IL_006b:  ldarg.0
    IL_006c:  ldc.i4.0
    IL_006d:  conv.i
    IL_006e:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_spaces
    IL_0073:  ldarg.1
    IL_0074:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugSymbols3
    IL_0079:  ldarg.0
    IL_007a:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_symbols
    IL_007f:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_0084:  brfalse.s  IL_008e

    IL_0086:  ldarg.0
    IL_0087:  ldc.i4.0
    IL_0088:  conv.i
    IL_0089:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_symbols
    IL_008e:  ldarg.1
    IL_008f:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugSystemObjects4
    IL_0094:  ldarg.0
    IL_0095:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_systemObjects
    IL_009a:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_009f:  brfalse.s  IL_00a9

    IL_00a1:  ldarg.0
    IL_00a2:  ldc.i4.0
    IL_00a3:  conv.i
    IL_00a4:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_systemObjects
    IL_00a9:  ldarg.1
    IL_00aa:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugAdvanced2
    IL_00af:  ldarg.0
    IL_00b0:  ldflda     native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_advanced
    IL_00b5:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_00ba:  brfalse.s  IL_00c4

    IL_00bc:  ldarg.0
    IL_00bd:  ldc.i4.0
    IL_00be:  conv.i
    IL_00bf:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_advanced
    IL_00c4:  ret
  } // end of method DbgEngWrapper::.ctor

  .method family hidebysig virtual instance void 
          Finalize() cil managed
  {
    .override [System.Runtime]System.Object::Finalize
    // Code size       16 (0x10)
    .maxstack  1
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  call       instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Dispose()
      IL_0006:  leave.s    IL_000f

    }  // end .try
    finally
    {
      IL_0008:  ldarg.0
      IL_0009:  call       instance void [System.Runtime]System.Object::Finalize()
      IL_000e:  endfinally
    }  // end handler
    IL_000f:  ret
  } // end of method DbgEngWrapper::Finalize

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       70 (0x46)
    .maxstack  2
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_disposed
    IL_0006:  brtrue.s   IL_003f

    IL_0008:  ldarg.0
    IL_0009:  ldc.i4.1
    IL_000a:  stfld      bool Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_disposed
    IL_000f:  ldarg.0
    IL_0010:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_client
    IL_0015:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_001a:  pop
    IL_001b:  ldarg.0
    IL_001c:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_control
    IL_0021:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0026:  pop
    IL_0027:  ldarg.0
    IL_0028:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_spaces
    IL_002d:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0032:  pop
    IL_0033:  ldsflda    int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_alive
    IL_0038:  ldc.i4.0
    IL_0039:  call       int32 [System.Threading]System.Threading.Interlocked::Exchange(int32&,
                                                                                        int32)
    IL_003e:  pop
    IL_003f:  ldarg.0
    IL_0040:  call       void [System.Runtime]System.GC::SuppressFinalize(object)
    IL_0045:  ret
  } // end of method DbgEngWrapper::Dispose

  .method public hidebysig newslot virtual final 
          instance valuetype [System.Runtime]System.RuntimeTypeHandle 
          GetInterfaceImplementation(valuetype [System.Runtime]System.RuntimeTypeHandle interfaceType) cil managed
  {
    // Code size       250 (0xfa)
    .maxstack  2
    .locals init (valuetype [System.Runtime]System.RuntimeTypeHandle V_0)
    IL_0000:  ldarga.s   interfaceType
    IL_0002:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_0007:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_000c:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0011:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0016:  brfalse.s  IL_0028

    IL_0018:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper
    IL_001d:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0022:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0027:  ret

    IL_0028:  ldarga.s   interfaceType
    IL_002a:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_002f:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0034:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0039:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_003e:  brfalse.s  IL_0050

    IL_0040:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper
    IL_0045:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_004a:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_004f:  ret

    IL_0050:  ldarga.s   interfaceType
    IL_0052:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_0057:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_005c:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0061:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0066:  brfalse.s  IL_0078

    IL_0068:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper
    IL_006d:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0072:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0077:  ret

    IL_0078:  ldarga.s   interfaceType
    IL_007a:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_007f:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0084:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0089:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_008e:  brfalse.s  IL_00a0

    IL_0090:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper
    IL_0095:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_009a:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_009f:  ret

    IL_00a0:  ldarga.s   interfaceType
    IL_00a2:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_00a7:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00ac:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00b1:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00b6:  brfalse.s  IL_00c8

    IL_00b8:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper
    IL_00bd:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00c2:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00c7:  ret

    IL_00c8:  ldarga.s   interfaceType
    IL_00ca:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_00cf:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00d4:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00d9:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00de:  brfalse.s  IL_00f0

    IL_00e0:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedWrapper
    IL_00e5:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00ea:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00ef:  ret

    IL_00f0:  ldloca.s   V_0
    IL_00f2:  initobj    [System.Runtime]System.RuntimeTypeHandle
    IL_00f8:  ldloc.0
    IL_00f9:  ret
  } // end of method DbgEngWrapper::GetInterfaceImplementation

  .method public hidebysig newslot virtual final 
          instance bool  IsInterfaceImplemented(valuetype [System.Runtime]System.RuntimeTypeHandle interfaceType,
                                                bool throwIfNotImplemented) cil managed
  {
    // Code size       206 (0xce)
    .maxstack  2
    IL_0000:  ldarg.0
    IL_0001:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_client
    IL_0006:  brfalse.s  IL_0022

    IL_0008:  ldarga.s   interfaceType
    IL_000a:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
    IL_000f:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0014:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_0019:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_001e:  brfalse.s  IL_0022

    IL_0020:  ldc.i4.1
    IL_0021:  ret

    IL_0022:  ldarg.0
    IL_0023:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_control
    IL_0028:  brfalse.s  IL_0044

    IL_002a:  ldarga.s   interfaceType
    IL_002c:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
    IL_0031:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0036:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_003b:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0040:  brfalse.s  IL_0044

    IL_0042:  ldc.i4.1
    IL_0043:  ret

    IL_0044:  ldarg.0
    IL_0045:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_spaces
    IL_004a:  brfalse.s  IL_0066

    IL_004c:  ldarga.s   interfaceType
    IL_004e:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
    IL_0053:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0058:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_005d:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0062:  brfalse.s  IL_0066

    IL_0064:  ldc.i4.1
    IL_0065:  ret

    IL_0066:  ldarg.0
    IL_0067:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_symbols
    IL_006c:  brfalse.s  IL_0088

    IL_006e:  ldarga.s   interfaceType
    IL_0070:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
    IL_0075:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_007a:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_007f:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_0084:  brfalse.s  IL_0088

    IL_0086:  ldc.i4.1
    IL_0087:  ret

    IL_0088:  ldarg.0
    IL_0089:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_systemObjects
    IL_008e:  brfalse.s  IL_00aa

    IL_0090:  ldarga.s   interfaceType
    IL_0092:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
    IL_0097:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_009c:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00a1:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00a6:  brfalse.s  IL_00aa

    IL_00a8:  ldc.i4.1
    IL_00a9:  ret

    IL_00aa:  ldarg.0
    IL_00ab:  ldfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::_advanced
    IL_00b0:  brfalse.s  IL_00cc

    IL_00b2:  ldarga.s   interfaceType
    IL_00b4:  ldtoken    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
    IL_00b9:  call       class [System.Runtime]System.Type [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00be:  callvirt   instance valuetype [System.Runtime]System.RuntimeTypeHandle [System.Runtime]System.Type::get_TypeHandle()
    IL_00c3:  call       instance bool [System.Runtime]System.RuntimeTypeHandle::Equals(valuetype [System.Runtime]System.RuntimeTypeHandle)
    IL_00c8:  brfalse.s  IL_00cc

    IL_00ca:  ldc.i4.1
    IL_00cb:  ret

    IL_00cc:  ldc.i4.0
    IL_00cd:  ret
  } // end of method DbgEngWrapper::IsInterfaceImplemented

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       91 (0x5b)
    .maxstack  1
    IL_0000:  ldstr      "e3acb9d7-7ec2-4f0c-a0da-e81e0cbbe628"
    IL_0005:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_000a:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugClient5
    IL_000f:  ldstr      "b2ffe162-2412-429f-8d1d-5bf6dd824696"
    IL_0014:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_0019:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugControl5
    IL_001e:  ldstr      "7a5e852f-96e9-468f-ac1b-0b3addc4a049"
    IL_0023:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_0028:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugDataSpaces2
    IL_002d:  ldstr      "f02fbecc-50ac-4f36-9ad9-c975e8f32ff8"
    IL_0032:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_0037:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugSymbols3
    IL_003c:  ldstr      "489468e6-7d0f-4af5-87ab-25207454d553"
    IL_0041:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_0046:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugSystemObjects4
    IL_004b:  ldstr      "716d14c9-119b-4ba5-af1f-0890e672416a"
    IL_0050:  newobj     instance void [System.Runtime]System.Guid::.ctor(string)
    IL_0055:  stsfld     valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::IID_IDebugAdvanced2
    IL_005a:  ret
  } // end of method DbgEngWrapper::.cctor

  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugClient()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugClient()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugClient
  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugControl()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugControl()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugControl
  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugDataSpaces()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugDataSpaces()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugDataSpaces
  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugSymbols()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSymbols()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugSymbols
  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugSystemObjects()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugSystemObjects()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugSystemObjects
  .property instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugAdvanced()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.get_DebugAdvanced()
  } // end of property DbgEngWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider.DebugAdvanced
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DbgEngWrapper

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
{
  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugClient() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugClient

  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugControl() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugControl

  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugDataSpaces() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugDataSpaces

  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugSymbols() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugSymbols

  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugSystemObjects() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugSystemObjects

  .method public hidebysig newslot specialname abstract virtual 
          instance native int  get_DebugAdvanced() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  } // end of method IDbgInterfaceProvider::get_DebugAdvanced

  .property instance native int DebugClient()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugClient()
  } // end of property IDbgInterfaceProvider::DebugClient
  .property instance native int DebugControl()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugControl()
  } // end of property IDbgInterfaceProvider::DebugControl
  .property instance native int DebugDataSpaces()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugDataSpaces()
  } // end of property IDbgInterfaceProvider::DebugDataSpaces
  .property instance native int DebugSymbols()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSymbols()
  } // end of property IDbgInterfaceProvider::DebugSymbols
  .property instance native int DebugSystemObjects()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSystemObjects()
  } // end of property IDbgInterfaceProvider::DebugSystemObjects
  .property instance native int DebugAdvanced()
  {
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .get instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugAdvanced()
  } // end of property IDbgInterfaceProvider::DebugAdvanced
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint8*,int32) GetThreadContext
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly native int SetThreadContext
  .field public initonly method unmanaged stdcall int32 *(native int,uint32,void*,int32,void*,int32,int32*) Request
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly native int GetSourceFileInformation
  .field public initonly native int FindSourceFileAndToken
  .field public initonly native int GetSymbolInformation
  .field public initonly native int GetSystemObjectInformation
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced
{
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private static literal int32 commentBufferSize = int32(0x00100000)
  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced.GetThreadContext(valuetype [System.Runtime]System.Span`1<uint8> buffer) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced::GetThreadContext
    // Code size       46 (0x2e)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable* V_1,
             uint8* V_2,
             uint8& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             uint8*,
             int32) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedWrapper::GetVTable(object,
                                                                                                              native int&,
                                                                                                              valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable*&)
    IL_000a:  ldarga.s   buffer
    IL_000c:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint8>::GetPinnableReference()
    IL_0011:  stloc.3
    IL_0012:  ldloc.3
    IL_0013:  conv.u
    IL_0014:  stloc.2
    IL_0015:  ldloc.1
    IL_0016:  ldfld      method unmanaged stdcall int32 *(native int,uint8*,int32) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable::GetThreadContext
    IL_001b:  stloc.s    V_4
    IL_001d:  ldloc.0
    IL_001e:  ldloc.2
    IL_001f:  ldarga.s   buffer
    IL_0021:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_0026:  ldloc.s    V_4
    IL_0028:  calli      unmanaged stdcall int32(native int,uint8*,int32)
    IL_002d:  ret
  } // end of method IDebugAdvancedWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced.GetThreadContext

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced.GetCommentWide([out] string& comment) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced::GetCommentWide
    // Code size       260 (0x104)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable* V_1,
             char[] V_2,
             char* V_3,
             char[] pinned V_4,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM V_5,
             valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult V_6,
             method unmanaged stdcall int32 *(native int,
             uint32,
             void*,
             int32,
             void*,
             int32,
             int32*) V_7,
             int32 V_8)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedWrapper::GetVTable(object,
                                                                                                              native int&,
                                                                                                              valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  ldnull
    IL_000c:  stind.ref
    IL_000d:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_0012:  ldc.i4     0x80000
    IL_0017:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_001c:  stloc.2
    .try
    {
      .try
      {
        IL_001d:  ldloc.2
        IL_001e:  dup
        IL_001f:  stloc.s    V_4
        IL_0021:  brfalse.s  IL_0029

        IL_0023:  ldloc.s    V_4
        IL_0025:  ldlen
        IL_0026:  conv.i4
        IL_0027:  brtrue.s   IL_002e

        IL_0029:  ldc.i4.0
        IL_002a:  conv.u
        IL_002b:  stloc.3
        IL_002c:  br.s       IL_0038

        IL_002e:  ldloc.s    V_4
        IL_0030:  ldc.i4.0
        IL_0031:  ldelema    [System.Runtime]System.Char
        IL_0036:  conv.u
        IL_0037:  stloc.3
        IL_0038:  ldloca.s   V_5
        IL_003a:  initobj    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM
        IL_0040:  ldloca.s   V_5
        IL_0042:  ldc.i4.s   11
        IL_0044:  stfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::StreamType
        IL_0049:  ldloca.s   V_5
        IL_004b:  ldc.i4.0
        IL_004c:  stfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::Flags
        IL_0051:  ldloca.s   V_5
        IL_0053:  ldc.i4.0
        IL_0054:  stfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::Offset
        IL_0059:  ldloca.s   V_5
        IL_005b:  ldloc.3
        IL_005c:  newobj     instance void [System.Runtime]System.IntPtr::.ctor(void*)
        IL_0061:  stfld      native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::Buffer
        IL_0066:  ldloca.s   V_5
        IL_0068:  ldloc.2
        IL_0069:  ldlen
        IL_006a:  conv.i4
        IL_006b:  ldc.i4.2
        IL_006c:  mul
        IL_006d:  stfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::BufferSize
        IL_0072:  ldloca.s   V_5
        IL_0074:  ldc.i4.0
        IL_0075:  stfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::BufferUsed
        IL_007a:  ldloc.1
        IL_007b:  ldfld      method unmanaged stdcall int32 *(native int,uint32,void*,int32,void*,int32,int32*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable::Request
        IL_0080:  stloc.s    V_7
        IL_0082:  ldloc.0
        IL_0083:  ldc.i4.7
        IL_0084:  ldloca.s   V_5
        IL_0086:  conv.u
        IL_0087:  sizeof     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM
        IL_008d:  ldc.i4.0
        IL_008e:  conv.u
        IL_008f:  ldc.i4.0
        IL_0090:  ldc.i4.0
        IL_0091:  conv.u
        IL_0092:  ldloc.s    V_7
        IL_0094:  calli      unmanaged stdcall int32(native int,uint32,void*,int32,void*,int32,int32*)
        IL_0099:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
        IL_009e:  stloc.s    V_6
        IL_00a0:  ldloc.s    V_6
        IL_00a2:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
        IL_00a7:  ldc.i4.0
        IL_00a8:  bge.s      IL_00b5

        IL_00aa:  ldloc.s    V_6
        IL_00ac:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
        IL_00b1:  stloc.s    V_8
        IL_00b3:  leave.s    IL_0101

        IL_00b5:  ldloc.s    V_5
        IL_00b7:  ldfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::BufferUsed
        IL_00bc:  ldc.i4.1
        IL_00bd:  ble.un.s   IL_00de

        IL_00bf:  ldarg.1
        IL_00c0:  ldloc.3
        IL_00c1:  ldc.i4.0
        IL_00c2:  ldloc.s    V_5
        IL_00c4:  ldfld      uint32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_READ_USER_MINIDUMP_STREAM::BufferUsed
        IL_00c9:  ldc.i4.2
        IL_00ca:  sub
        IL_00cb:  ldc.i4.2
        IL_00cc:  div
        IL_00cd:  newobj     instance void [System.Runtime]System.String::.ctor(char*,
                                                                                int32,
                                                                                int32)
        IL_00d2:  stind.ref
        IL_00d3:  ldloc.s    V_6
        IL_00d5:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
        IL_00da:  stloc.s    V_8
        IL_00dc:  leave.s    IL_0101

        IL_00de:  ldarg.1
        IL_00df:  ldsfld     string [System.Runtime]System.String::Empty
        IL_00e4:  stind.ref
        IL_00e5:  ldloc.s    V_6
        IL_00e7:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
        IL_00ec:  stloc.s    V_8
        IL_00ee:  leave.s    IL_0101

      }  // end .try
      finally
      {
        IL_00f0:  ldnull
        IL_00f1:  stloc.s    V_4
        IL_00f3:  endfinally
      }  // end handler
    }  // end .try
    finally
    {
      IL_00f4:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00f9:  ldloc.2
      IL_00fa:  ldc.i4.0
      IL_00fb:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_0100:  endfinally
    }  // end handler
    IL_0101:  ldloc.s    V_8
    IL_0103:  ret
  } // end of method IDebugAdvancedWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvanced.GetCommentWide

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedVtable*& vtable) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugAdvanced()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugAdvancedWrapper::GetVTable

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugAdvancedWrapper

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AttachKernel
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetKernelConnectionOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetKernelConnectionOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartProcessServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ConnectProcessServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int DisconnectProcessServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRunningProcessSystemIds
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRunningProcessSystemIdByExecutableName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRunningProcessDescription
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) AttachProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcessAndAttach
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddProcessOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveProcessOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetProcessOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OpenDumpFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteDumpFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ConnectSession
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int TerminateProcesses
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int) DetachProcesses
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END) EndSession
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExitCode
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int DispatchCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ExitDispatch
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateClient
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetInputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetInputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOutputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOutputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOutputMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOutputMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOtherOutputMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOtherOutputMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOutputWidth
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOutputWidth
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOutputLinePrefix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOutputLinePrefix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetIdentity
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputIdentity
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetEventCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int FlushCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteDumpFile2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddDumpInformationFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int EndProcessServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WaitForProcessServerEnd
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int IsKernelDebuggerEnabled
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int TerminateCurrentProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int DetachCurrentProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AbandonCurrentProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRunningProcessSystemIdByExecutableNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRunningProcessDescriptionWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcessWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcessAndAttachWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*,uint64) OpenDumpFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,native int,uint64,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT,native int) WriteDumpFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor(bool[]) = ( 01 00 03 00 00 00 01 01 01 00 00 ) 
  .field private initonly native int AddDumpInformationFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberDumpFiles
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetDumpFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetDumpFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AttachKernelWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetKernelConnectionOptionsWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetKernelConnectionOptionsWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartProcessServerWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ConnectProcessServerWid
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartServerWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputServersWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,native int*) GetOutputCallbacksWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor(bool[]) = ( 01 00 02 00 00 00 01 01 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,native int) SetOutputCallbacksWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor(bool[]) = ( 01 00 02 00 00 00 01 01 00 00 ) 
  .field private initonly native int GetOutputLinePrefixWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetOutputLinePrefixWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetIdentityWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputIdentityWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,native int*) GetEventCallbacksWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor(bool[]) = ( 01 00 02 00 00 00 01 01 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,native int) SetEventCallbacksWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor(bool[]) = ( 01 00 02 00 00 00 01 01 00 00 ) 
  .field private initonly native int CreateProcess2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcess2Wide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateProcessAndAttach2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,int32,char*,char*,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) CreateProcessAndAttach2Wide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int PushOutputLinePrefix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int PushOutputLinePrefixWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int PopOutputLinePrefix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberInputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberOutputCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberEventCallbacks
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetQuitLockString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetQuitLockString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetQuitLockStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetQuitLockStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .interfaceimpl type Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.CreateProcessAndAttach(string commandLine,
                                                                                                             string directory,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags',
                                                                                                             [in] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) options) cil managed
  {
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [4]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::CreateProcessAndAttach
    // Code size       90 (0x5a)
    .maxstack  10
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             char* V_2,
             char& pinned V_3,
             char* V_4,
             char& pinned V_5,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS* V_6,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& pinned V_7,
             method unmanaged stdcall int32 *(native int,
             uint64,
             char*,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,
             int32,
             char*,
             char*,
             uint32,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) V_8)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.1
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldarg.2
    IL_001c:  brtrue.s   IL_0022

    IL_001e:  ldc.i4.0
    IL_001f:  conv.u
    IL_0020:  br.s       IL_002d

    IL_0022:  ldarg.2
    IL_0023:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0028:  stloc.s    V_5
    IL_002a:  ldloc.s    V_5
    IL_002c:  conv.u
    IL_002d:  stloc.s    V_4
    IL_002f:  ldarg.s    options
    IL_0031:  stloc.s    V_7
    IL_0033:  ldloc.s    V_7
    IL_0035:  conv.u
    IL_0036:  stloc.s    V_6
    IL_0038:  ldloc.1
    IL_0039:  ldfld      method unmanaged stdcall int32 *(native int,uint64,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,int32,char*,char*,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::CreateProcessAndAttach2Wide
    IL_003e:  stloc.s    V_8
    IL_0040:  ldloc.0
    IL_0041:  ldc.i4.0
    IL_0042:  conv.i8
    IL_0043:  ldloc.2
    IL_0044:  ldloc.s    V_6
    IL_0046:  sizeof     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS
    IL_004c:  ldloc.s    V_4
    IL_004e:  ldc.i4.0
    IL_004f:  conv.u
    IL_0050:  ldc.i4.0
    IL_0051:  ldarg.3
    IL_0052:  ldloc.s    V_8
    IL_0054:  calli      unmanaged stdcall int32(native int,uint64,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,int32,char*,char*,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH)
    IL_0059:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.CreateProcessAndAttach

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.CreateProcessAndAttach(string commandLine,
                                                                                                             string directory,
                                                                                                             class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>> environment,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags',
                                                                                                             [in] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) options) cil managed
  {
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 04 00 00 00 01 00 01 01 00 00 ) 
    .param [5]
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::CreateProcessAndAttach
    // Code size       298 (0x12a)
    .maxstack  10
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             class [System.Runtime]System.Text.StringBuilder V_2,
             class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>> V_3,
             valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string> V_4,
             string V_5,
             char* V_6,
             char& pinned V_7,
             char* V_8,
             char& pinned V_9,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS* V_10,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS& pinned V_11,
             char* V_12,
             char& pinned V_13,
             method unmanaged stdcall int32 *(native int,
             uint64,
             char*,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,
             int32,
             char*,
             char*,
             uint32,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) V_14)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  newobj     instance void [System.Runtime]System.Text.StringBuilder::.ctor()
    IL_000f:  stloc.2
    IL_0010:  ldarg.3
    IL_0011:  callvirt   instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>>::GetEnumerator()
    IL_0016:  stloc.3
    .try
    {
      IL_0017:  br         IL_009c

      IL_001c:  ldloc.3
      IL_001d:  callvirt   instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>>::get_Current()
      IL_0022:  stloc.s    V_4
      IL_0024:  ldloc.2
      IL_0025:  ldloca.s   V_4
      IL_0027:  call       instance !0 valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>::get_Key()
      IL_002c:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
      IL_0031:  pop
      IL_0032:  ldloc.2
      IL_0033:  ldc.i4.s   61
      IL_0035:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
      IL_003a:  pop
      IL_003b:  ldloca.s   V_4
      IL_003d:  call       instance !1 valuetype [System.Runtime]System.Collections.Generic.KeyValuePair`2<string,string>::get_Value()
      IL_0042:  stloc.s    V_5
      IL_0044:  ldloc.s    V_5
      IL_0046:  callvirt   instance int32 [System.Runtime]System.String::get_Length()
      IL_004b:  ldc.i4.0
      IL_004c:  ble.s      IL_008b

      IL_004e:  ldloc.s    V_5
      IL_0050:  ldc.i4.s   32
      IL_0052:  callvirt   instance bool [System.Runtime]System.String::Contains(char)
      IL_0057:  brfalse.s  IL_008b

      IL_0059:  ldloc.s    V_5
      IL_005b:  ldc.i4.0
      IL_005c:  callvirt   instance char [System.Runtime]System.String::get_Chars(int32)
      IL_0061:  ldc.i4.s   34
      IL_0063:  beq.s      IL_008b

      IL_0065:  ldloc.s    V_5
      IL_0067:  dup
      IL_0068:  callvirt   instance int32 [System.Runtime]System.String::get_Length()
      IL_006d:  ldc.i4.1
      IL_006e:  sub
      IL_006f:  callvirt   instance char [System.Runtime]System.String::get_Chars(int32)
      IL_0074:  ldc.i4.s   34
      IL_0076:  beq.s      IL_008b

      IL_0078:  ldstr      "\""
      IL_007d:  ldloc.s    V_5
      IL_007f:  ldstr      "\""
      IL_0084:  call       string [System.Runtime]System.String::Concat(string,
                                                                        string,
                                                                        string)
      IL_0089:  stloc.s    V_5
      IL_008b:  ldloc.2
      IL_008c:  ldloc.s    V_5
      IL_008e:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(string)
      IL_0093:  pop
      IL_0094:  ldloc.2
      IL_0095:  ldc.i4.0
      IL_0096:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
      IL_009b:  pop
      IL_009c:  ldloc.3
      IL_009d:  callvirt   instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
      IL_00a2:  brtrue     IL_001c

      IL_00a7:  leave.s    IL_00b3

    }  // end .try
    finally
    {
      IL_00a9:  ldloc.3
      IL_00aa:  brfalse.s  IL_00b2

      IL_00ac:  ldloc.3
      IL_00ad:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_00b2:  endfinally
    }  // end handler
    IL_00b3:  ldloc.2
    IL_00b4:  ldc.i4.0
    IL_00b5:  callvirt   instance class [System.Runtime]System.Text.StringBuilder [System.Runtime]System.Text.StringBuilder::Append(char)
    IL_00ba:  pop
    IL_00bb:  ldloc.2
    IL_00bc:  callvirt   instance string [System.Runtime]System.Object::ToString()
    IL_00c1:  ldarg.1
    IL_00c2:  brtrue.s   IL_00c8

    IL_00c4:  ldc.i4.0
    IL_00c5:  conv.u
    IL_00c6:  br.s       IL_00d3

    IL_00c8:  ldarg.1
    IL_00c9:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_00ce:  stloc.s    V_7
    IL_00d0:  ldloc.s    V_7
    IL_00d2:  conv.u
    IL_00d3:  stloc.s    V_6
    IL_00d5:  ldarg.2
    IL_00d6:  brtrue.s   IL_00dc

    IL_00d8:  ldc.i4.0
    IL_00d9:  conv.u
    IL_00da:  br.s       IL_00e7

    IL_00dc:  ldarg.2
    IL_00dd:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_00e2:  stloc.s    V_9
    IL_00e4:  ldloc.s    V_9
    IL_00e6:  conv.u
    IL_00e7:  stloc.s    V_8
    IL_00e9:  ldarg.s    options
    IL_00eb:  stloc.s    V_11
    IL_00ed:  ldloc.s    V_11
    IL_00ef:  conv.u
    IL_00f0:  stloc.s    V_10
    IL_00f2:  dup
    IL_00f3:  brtrue.s   IL_00fa

    IL_00f5:  pop
    IL_00f6:  ldc.i4.0
    IL_00f7:  conv.u
    IL_00f8:  br.s       IL_0104

    IL_00fa:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_00ff:  stloc.s    V_13
    IL_0101:  ldloc.s    V_13
    IL_0103:  conv.u
    IL_0104:  stloc.s    V_12
    IL_0106:  ldloc.1
    IL_0107:  ldfld      method unmanaged stdcall int32 *(native int,uint64,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,int32,char*,char*,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::CreateProcessAndAttach2Wide
    IL_010c:  stloc.s    V_14
    IL_010e:  ldloc.0
    IL_010f:  ldc.i4.0
    IL_0110:  conv.i8
    IL_0111:  ldloc.s    V_6
    IL_0113:  ldloc.s    V_10
    IL_0115:  sizeof     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS
    IL_011b:  ldloc.s    V_8
    IL_011d:  ldloc.s    V_12
    IL_011f:  ldc.i4.0
    IL_0120:  ldarg.s    'flags'
    IL_0122:  ldloc.s    V_14
    IL_0124:  calli      unmanaged stdcall int32(native int,uint64,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_CREATE_PROCESS_OPTIONS*,int32,char*,char*,uint32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH)
    IL_0129:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.CreateProcessAndAttach

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.AttachProcess(int32 processId,
                                                                                                    valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ATTACH 'flags') cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::AttachProcess
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.AttachProcess

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.DetachProcesses() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::DetachProcesses
    // Code size       25 (0x19)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::DetachProcesses
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldloc.2
    IL_0013:  calli      unmanaged stdcall int32(native int)
    IL_0018:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.DetachProcesses

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.EndSession(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END 'flags') cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::EndSession
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::EndSession
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_END)
    IL_0019:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.EndSession

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.OpenDumpFile(string filename) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::OpenDumpFile
    // Code size       47 (0x2f)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             char*,
             uint64) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.1
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,char*,uint64) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::OpenDumpFileWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldloc.2
    IL_0025:  ldc.i4.0
    IL_0026:  conv.i8
    IL_0027:  ldloc.s    V_4
    IL_0029:  calli      unmanaged stdcall int32(native int,char*,uint64)
    IL_002e:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.OpenDumpFile

  .method private hidebysig virtual final 
          instance void  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.WriteDumpFile(string filename,
                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_DUMP qualifier,
                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_FORMAT format,
                                                                                                   string comment) cil managed
  {
    .param [4]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::WriteDumpFile
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  newobj     instance void [System.Runtime]System.NotImplementedException::.ctor()
    IL_0005:  throw
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.WriteDumpFile

  .method private hidebysig virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.GetOutputCallbacks() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::GetOutputCallbacks
    // Code size       37 (0x25)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             native int V_2,
             method unmanaged stdcall int32 *(native int,
             native int*) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldc.i4.0
    IL_000b:  conv.i
    IL_000c:  stloc.2
    IL_000d:  ldloc.1
    IL_000e:  ldfld      method unmanaged stdcall int32 *(native int,native int*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::GetOutputCallbacksWide
    IL_0013:  stloc.3
    IL_0014:  ldloc.0
    IL_0015:  ldloca.s   V_2
    IL_0017:  conv.u
    IL_0018:  ldloc.3
    IL_0019:  calli      unmanaged stdcall int32(native int,native int*)
    IL_001e:  brfalse.s  IL_0023

    IL_0020:  ldc.i4.0
    IL_0021:  conv.i
    IL_0022:  ret

    IL_0023:  ldloc.2
    IL_0024:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.GetOutputCallbacks

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetOutputCallbacks(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugOutputCallbacks callbacks) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetOutputCallbacks
    // Code size       89 (0x59)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             native int) V_2,
             native int V_3,
             native int V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_001e

    IL_000d:  ldloc.1
    IL_000e:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetOutputCallbacksWide
    IL_0013:  stloc.2
    IL_0014:  ldloc.0
    IL_0015:  ldc.i4.0
    IL_0016:  conv.i
    IL_0017:  ldloc.2
    IL_0018:  calli      unmanaged stdcall int32(native int,native int)
    IL_001d:  ret

    IL_001e:  call       class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::get_Instance()
    IL_0023:  ldarg.1
    IL_0024:  ldc.i4.0
    IL_0025:  callvirt   instance native int [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetOrCreateComInterfaceForObject(object,
                                                                                                                                                          valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateComInterfaceFlags)
    IL_002a:  stloc.3
    IL_002b:  ldloc.3
    IL_002c:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugOutputCallbacksCOM::IID_IOutputCallbacks2
    IL_0031:  ldloca.s   V_4
    IL_0033:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_0038:  pop
    IL_0039:  ldloc.1
    IL_003a:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetOutputCallbacksWide
    IL_003f:  stloc.2
    IL_0040:  ldloc.0
    IL_0041:  ldloc.s    V_4
    IL_0043:  ldloc.2
    IL_0044:  calli      unmanaged stdcall int32(native int,native int)
    IL_0049:  ldloc.s    V_4
    IL_004b:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0050:  pop
    IL_0051:  ldloc.3
    IL_0052:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0057:  pop
    IL_0058:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetOutputCallbacks

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetOutputCallbacks(native int pCallbacks) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetOutputCallbacks
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             native int) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetOutputCallbacksWide
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,native int)
    IL_0019:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetOutputCallbacks

  .method private hidebysig virtual final 
          instance native int  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.GetEventCallbacks() cil managed
  {
    .param [0]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::GetEventCallbacks
    // Code size       37 (0x25)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             native int V_2,
             method unmanaged stdcall int32 *(native int,
             native int*) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldc.i4.0
    IL_000b:  conv.i
    IL_000c:  stloc.2
    IL_000d:  ldloc.1
    IL_000e:  ldfld      method unmanaged stdcall int32 *(native int,native int*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::GetEventCallbacksWide
    IL_0013:  stloc.3
    IL_0014:  ldloc.0
    IL_0015:  ldloca.s   V_2
    IL_0017:  conv.u
    IL_0018:  ldloc.3
    IL_0019:  calli      unmanaged stdcall int32(native int,native int*)
    IL_001e:  brfalse.s  IL_0023

    IL_0020:  ldc.i4.0
    IL_0021:  conv.i
    IL_0022:  ret

    IL_0023:  ldloc.2
    IL_0024:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.GetEventCallbacks

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetEventCallbacks(class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugEventCallbacks callbacks) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetEventCallbacks
    // Code size       89 (0x59)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             native int) V_2,
             native int V_3,
             native int V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_001e

    IL_000d:  ldloc.1
    IL_000e:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetEventCallbacksWide
    IL_0013:  stloc.2
    IL_0014:  ldloc.0
    IL_0015:  ldc.i4.0
    IL_0016:  conv.i
    IL_0017:  ldloc.2
    IL_0018:  calli      unmanaged stdcall int32(native int,native int)
    IL_001d:  ret

    IL_001e:  call       class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::get_Instance()
    IL_0023:  ldarg.1
    IL_0024:  ldc.i4.0
    IL_0025:  callvirt   instance native int [System.Runtime.InteropServices]System.Runtime.InteropServices.ComWrappers::GetOrCreateComInterfaceForObject(object,
                                                                                                                                                          valuetype [System.Runtime.InteropServices]System.Runtime.InteropServices.CreateComInterfaceFlags)
    IL_002a:  stloc.3
    IL_002b:  ldloc.3
    IL_002c:  ldsflda    valuetype [System.Runtime]System.Guid Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DebugEventCallbacksCOM::IID_IDebugEventCallbacksWide
    IL_0031:  ldloca.s   V_4
    IL_0033:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::QueryInterface(native int,
                                                                                                                      valuetype [System.Runtime]System.Guid&,
                                                                                                                      native int&)
    IL_0038:  pop
    IL_0039:  ldloc.1
    IL_003a:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetEventCallbacksWide
    IL_003f:  stloc.2
    IL_0040:  ldloc.0
    IL_0041:  ldloc.s    V_4
    IL_0043:  ldloc.2
    IL_0044:  calli      unmanaged stdcall int32(native int,native int)
    IL_0049:  ldloc.s    V_4
    IL_004b:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0050:  pop
    IL_0051:  ldloc.3
    IL_0052:  call       int32 [System.Runtime.InteropServices]System.Runtime.InteropServices.Marshal::Release(native int)
    IL_0057:  pop
    IL_0058:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetEventCallbacks

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetEventCallbacks(native int pCallbacks) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient::SetEventCallbacks
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             native int) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper::GetVTable(object,
                                                                                                            native int&,
                                                                                                            valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable::SetEventCallbacksWide
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,native int)
    IL_0019:  ret
  } // end of method IDebugClientWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClient.SetEventCallbacks

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientVtable*& vtable) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugClient()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugClientWrapper::GetVTable

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugClientWrapper

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetInterrupt
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetInterrupt
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetInterruptTimeout
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetInterruptTimeout
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLogFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OpenLogFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CloseLogFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLogMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetLogMask
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Input
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReturnInput
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Output
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputVaList
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ControlledOutput
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ControlledOutputVaList
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputPrompt
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputPromptVaList
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetPromptText
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputCurrentState
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputVersionInformation
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNotifyEventHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetNotifyEventHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Assemble
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Disassemble
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetDisassembleEffectiveOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputDisassembly
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputDisassemblyLines
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNearInstruction
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetStackTrace
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetReturnOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputStackTrace
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetDebuggeeType
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetActualProcessorType
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExecutingProcessorType
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberPossibleExecutingProcessorTypes
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetPossibleExecutingProcessorTypes
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetNumberProcessors
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32*,uint32*,uint32*,char*,int32,int32*,int32*,uint8*,int32,int32*) GetSystemVersion
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetPageSize
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int) IsPointer64Bit
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadBugCheckData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberSupportedProcessorTypes
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSupportedProcessorTypes
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessorTypeNames
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype [System.Runtime]System.Reflection.ImageFileMachine*) GetEffectiveProcessorType
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetEffectiveProcessorType
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetExecutionStatus
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExecutionStatus
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCodeLevel
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetCodeLevel
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEngineOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT) AddEngineOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveEngineOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetEngineOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemErrorControl
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSystemErrorControl
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTextMacro
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetTextMacro
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetRadix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetRadix
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Evaluate
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CoerceValue
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CoerceValues
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Execute
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ExecuteCommandFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberBreakpoints
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointByIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointById
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointParameters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddBreakpoint
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveBreakpoint
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddExtension
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveExtension
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExtensionByPath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CallExtension
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExtensionFunction
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetWindbgExtensionApis32
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetWindbgExtensionApis64
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberEventFilters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventFilterText
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventFilterCommand
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetEventFilterCommand
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSpecificFilterParameters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSpecificFilterParameters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSpecificEventFilterArgument
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSpecificEventFilterArgument
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExceptionFilterParameters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExceptionFilterParameters
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExceptionFilterSecondCommand
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExceptionFilterSecondCommand
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32,uint32) WaitForEvent
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLastEventInformation
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentTimeDate
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentSystemUpTime
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetDumpFormatFlags
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberTextReplacements
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTextReplacement
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetTextReplacement
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveTextReplacements
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputTextReplacements
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetAssemblyOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddAssemblyOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveAssemblyOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetAssemblyOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExpressionSyntax
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExpressionSyntax
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExpressionSyntaxByName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberExpressionSyntaxes
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExpressionSyntaxNames
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberEvents
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventIndexDescription
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentEventIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetNextEventIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLogFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OpenLogFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int InputWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReturnInputWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*) OutputWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputVaListWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*) ControlledOutputWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ControlledOutputVaListWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputPromptWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputPromptVaListWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetPromptTextWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AssembleWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int DisassembleWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessorTypeNamesWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTextMacroWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetTextMacroWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int EvaluateWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE) ExecuteWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ExecuteCommandFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointByIndex2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointById2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddBreakpoint2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveBreakpoint2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddExtensionWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExtensionByPathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CallExtensionWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExtensionFunctionWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventFilterTextWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventFilterCommandWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetEventFilterCommandWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSpecificEventFilterArgumentWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSpecificEventFilterArgumentWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExceptionFilterSecondCommandWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExceptionFilterSecondCommandWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetLastEventInformationWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTextReplacementWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetTextReplacementWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetExpressionSyntaxByNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetExpressionSyntaxNamesWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventIndexDescriptionWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLogFile2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OpenLogFile2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLogFile2Wide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OpenLogFile2Wide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemVersionValues
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemVersionString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemVersionStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetContextStackTrace
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputContextStackTrace
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetStoredEventInformation
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetManagedStatus
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetManagedStatusWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ResetManagedStatus
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint64,uint64,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetStackTraceEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputStackTraceEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetContextStackTraceEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputContextStackTraceEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetBreakpointByGuid
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .interfaceimpl type Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .class auto ansi sealed nested private beforefieldinit '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'
         extends [System.Runtime]System.Object
         implements class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>,
                    [System.Runtime]System.Collections.IEnumerable,
                    class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>,
                    [System.Runtime]System.Collections.IEnumerator,
                    [System.Runtime]System.IDisposable
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .interfaceimpl type class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .interfaceimpl type [System.Runtime]System.Collections.IEnumerable
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .interfaceimpl type class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .interfaceimpl type [System.Runtime]System.Collections.IEnumerator
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .interfaceimpl type [System.Runtime]System.IDisposable
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .field private int32 '<>1__state'
    .field private valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX '<>2__current'
    .field private int32 '<>l__initialThreadId'
    .field private int32 maxFrames
    .field public int32 '<>3__maxFrames'
    .field public class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper '<>4__this'
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .field private valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] '<frames>5__2'
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .field private int32 '<filled>5__3'
    .field private int32 '<i>5__4'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor(int32 '<>1__state') cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      // Code size       25 (0x19)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
      IL_0006:  ldarg.0
      IL_0007:  ldarg.1
      IL_0008:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_000d:  ldarg.0
      IL_000e:  call       int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
      IL_0013:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>l__initialThreadId'
      IL_0018:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::.ctor

    .method private hidebysig newslot virtual final 
            instance void  System.IDisposable.Dispose() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .override [System.Runtime]System.IDisposable::Dispose
      // Code size       1 (0x1)
      .maxstack  8
      IL_0000:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.IDisposable.Dispose

    .method private hidebysig newslot virtual final 
            instance bool  MoveNext() cil managed
    {
      .override [System.Runtime]System.Collections.IEnumerator::MoveNext
      // Code size       178 (0xb2)
      .maxstack  3
      .locals init (int32 V_0,
               class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper V_1,
               int32 V_2)
      IL_0000:  ldarg.0
      IL_0001:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_0006:  stloc.0
      IL_0007:  ldarg.0
      IL_0008:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>4__this'
      IL_000d:  stloc.1
      IL_000e:  ldloc.0
      IL_000f:  brfalse.s  IL_0017

      IL_0011:  ldloc.0
      IL_0012:  ldc.i4.1
      IL_0013:  beq.s      IL_006f

      IL_0015:  ldc.i4.0
      IL_0016:  ret

      IL_0017:  ldarg.0
      IL_0018:  ldc.i4.m1
      IL_0019:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_001e:  ldarg.0
      IL_001f:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::get_Shared()
      IL_0024:  ldarg.0
      IL_0025:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::maxFrames
      IL_002a:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::Rent(int32)
      IL_002f:  stfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<frames>5__2'
      IL_0034:  ldarg.0
      IL_0035:  ldloc.1
      IL_0036:  ldarg.0
      IL_0037:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<frames>5__2'
      IL_003c:  call       int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetFrames(object,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[])
      IL_0041:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<filled>5__3'
      IL_0046:  ldarg.0
      IL_0047:  ldc.i4.0
      IL_0048:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<i>5__4'
      IL_004d:  br.s       IL_0086

      IL_004f:  ldarg.0
      IL_0050:  ldarg.0
      IL_0051:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<frames>5__2'
      IL_0056:  ldarg.0
      IL_0057:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<i>5__4'
      IL_005c:  ldelem     Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX
      IL_0061:  stfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>2__current'
      IL_0066:  ldarg.0
      IL_0067:  ldc.i4.1
      IL_0068:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_006d:  ldc.i4.1
      IL_006e:  ret

      IL_006f:  ldarg.0
      IL_0070:  ldc.i4.m1
      IL_0071:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_0076:  ldarg.0
      IL_0077:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<i>5__4'
      IL_007c:  stloc.2
      IL_007d:  ldarg.0
      IL_007e:  ldloc.2
      IL_007f:  ldc.i4.1
      IL_0080:  add
      IL_0081:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<i>5__4'
      IL_0086:  ldarg.0
      IL_0087:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<i>5__4'
      IL_008c:  ldarg.0
      IL_008d:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<filled>5__3'
      IL_0092:  ldarg.0
      IL_0093:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::maxFrames
      IL_0098:  call       int32 [System.Runtime]System.Math::Min(int32,
                                                                  int32)
      IL_009d:  blt.s      IL_004f

      IL_009f:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::get_Shared()
      IL_00a4:  ldarg.0
      IL_00a5:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<frames>5__2'
      IL_00aa:  ldc.i4.0
      IL_00ab:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::Return(!0[],
                                                                                                                                                                                 bool)
      IL_00b0:  ldc.i4.0
      IL_00b1:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::MoveNext

    .method private hidebysig newslot specialname virtual final 
            instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX 
            'System.Collections.Generic.IEnumerator<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.get_Current'() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .override  method instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::get_Current()
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>2__current'
      IL_0006:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'System.Collections.Generic.IEnumerator<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.get_Current'

    .method private hidebysig newslot virtual final 
            instance void  System.Collections.IEnumerator.Reset() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .override [System.Runtime]System.Collections.IEnumerator::Reset
      // Code size       6 (0x6)
      .maxstack  8
      IL_0000:  newobj     instance void [System.Runtime]System.NotSupportedException::.ctor()
      IL_0005:  throw
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.Collections.IEnumerator.Reset

    .method private hidebysig newslot specialname virtual final 
            instance object  System.Collections.IEnumerator.get_Current() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .param [0]
      .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
      .override [System.Runtime]System.Collections.IEnumerator::get_Current
      // Code size       12 (0xc)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>2__current'
      IL_0006:  box        Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX
      IL_000b:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.Collections.IEnumerator.get_Current

    .method private hidebysig newslot virtual final 
            instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX> 
            'System.Collections.Generic.IEnumerable<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.GetEnumerator'() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .override  method instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>::GetEnumerator()
      // Code size       67 (0x43)
      .maxstack  2
      .locals init (class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10' V_0)
      IL_0000:  ldarg.0
      IL_0001:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_0006:  ldc.i4.s   -2
      IL_0008:  bne.un.s   IL_0022

      IL_000a:  ldarg.0
      IL_000b:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>l__initialThreadId'
      IL_0010:  call       int32 [System.Runtime]System.Environment::get_CurrentManagedThreadId()
      IL_0015:  bne.un.s   IL_0022

      IL_0017:  ldarg.0
      IL_0018:  ldc.i4.0
      IL_0019:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>1__state'
      IL_001e:  ldarg.0
      IL_001f:  stloc.0
      IL_0020:  br.s       IL_0035

      IL_0022:  ldc.i4.0
      IL_0023:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::.ctor(int32)
      IL_0028:  stloc.0
      IL_0029:  ldloc.0
      IL_002a:  ldarg.0
      IL_002b:  ldfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>4__this'
      IL_0030:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>4__this'
      IL_0035:  ldloc.0
      IL_0036:  ldarg.0
      IL_0037:  ldfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>3__maxFrames'
      IL_003c:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::maxFrames
      IL_0041:  ldloc.0
      IL_0042:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'System.Collections.Generic.IEnumerable<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.GetEnumerator'

    .method private hidebysig newslot virtual final 
            instance class [System.Runtime]System.Collections.IEnumerator 
            System.Collections.IEnumerable.GetEnumerator() cil managed
    {
      .custom instance void [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) 
      .override [System.Runtime]System.Collections.IEnumerable::GetEnumerator
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX> Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'System.Collections.Generic.IEnumerable<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.GetEnumerator'()
      IL_0006:  ret
    } // end of method '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.Collections.IEnumerable.GetEnumerator

    .property instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX
            'System.Collections.Generic.IEnumerator<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.Current'()
    {
      .get instance valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'System.Collections.Generic.IEnumerator<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.get_Current'()
    } // end of property '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'System.Collections.Generic.IEnumerator<Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX>.Current'
    .property instance object System.Collections.IEnumerator.Current()
    {
      .get instance object Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.Collections.IEnumerator.get_Current()
    } // end of property '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::System.Collections.IEnumerator.Current
  } // end of class '<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'

  .method private hidebysig specialname virtual final 
          instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform 
          Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_OSPlatform() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_OSPlatform
    // Code size       91 (0x5b)
    .maxstack  12
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             uint32 V_2,
             uint32 V_3,
             uint32 V_4,
             int32 V_5,
             int32 V_6,
             int32 V_7,
             method unmanaged stdcall int32 *(native int,
             uint32*,
             uint32*,
             uint32*,
             char*,
             int32,
             int32*,
             int32*,
             uint8*,
             int32,
             int32*) V_8,
             valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform V_9)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldc.i4.0
    IL_000b:  stloc.2
    IL_000c:  ldc.i4.0
    IL_000d:  stloc.3
    IL_000e:  ldc.i4.0
    IL_000f:  stloc.s    V_4
    IL_0011:  ldc.i4.0
    IL_0012:  stloc.s    V_5
    IL_0014:  ldc.i4.0
    IL_0015:  stloc.s    V_6
    IL_0017:  ldc.i4.0
    IL_0018:  stloc.s    V_7
    IL_001a:  ldloc.1
    IL_001b:  ldfld      method unmanaged stdcall int32 *(native int,uint32*,uint32*,uint32*,char*,int32,int32*,int32*,uint8*,int32,int32*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetSystemVersion
    IL_0020:  stloc.s    V_8
    IL_0022:  ldloc.0
    IL_0023:  ldloca.s   V_2
    IL_0025:  conv.u
    IL_0026:  ldloca.s   V_3
    IL_0028:  conv.u
    IL_0029:  ldloca.s   V_4
    IL_002b:  conv.u
    IL_002c:  ldc.i4.0
    IL_002d:  conv.u
    IL_002e:  ldc.i4.0
    IL_002f:  ldloca.s   V_5
    IL_0031:  conv.u
    IL_0032:  ldloca.s   V_7
    IL_0034:  conv.u
    IL_0035:  ldc.i4.0
    IL_0036:  conv.u
    IL_0037:  ldc.i4.0
    IL_0038:  ldloca.s   V_6
    IL_003a:  conv.u
    IL_003b:  ldloc.s    V_8
    IL_003d:  calli      unmanaged stdcall int32(native int,uint32*,uint32*,uint32*,char*,int32,int32*,int32*,uint8*,int32,int32*)
    IL_0042:  pop
    IL_0043:  ldloc.2
    IL_0044:  ldc.i4.s   10
    IL_0046:  bne.un.s   IL_0051

    IL_0048:  call       valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::get_Linux()
    IL_004d:  stloc.s    V_9
    IL_004f:  br.s       IL_0058

    IL_0051:  call       valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform::get_Windows()
    IL_0056:  stloc.s    V_9
    IL_0058:  ldloc.s    V_9
    IL_005a:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_OSPlatform

  .method private hidebysig specialname virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_PointerSize() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_PointerSize
    // Code size       30 (0x1e)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             method unmanaged stdcall int32 *(native int) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::IsPointer64Bit
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldloc.2
    IL_0013:  calli      unmanaged stdcall int32(native int)
    IL_0018:  brfalse.s  IL_001c

    IL_001a:  ldc.i4.4
    IL_001b:  ret

    IL_001c:  ldc.i4.8
    IL_001d:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_PointerSize

  .method private hidebysig specialname virtual final 
          instance valuetype [System.Runtime]System.Reflection.ImageFileMachine 
          Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_CpuType() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::get_CpuType
    // Code size       32 (0x20)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             valuetype [System.Runtime]System.Reflection.ImageFileMachine V_2,
             method unmanaged stdcall int32 *(native int,
             valuetype [System.Runtime]System.Reflection.ImageFileMachine*) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldc.i4.0
    IL_000b:  stloc.2
    IL_000c:  ldloc.1
    IL_000d:  ldfld      method unmanaged stdcall int32 *(native int,valuetype [System.Runtime]System.Reflection.ImageFileMachine*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetEffectiveProcessorType
    IL_0012:  stloc.3
    IL_0013:  ldloc.0
    IL_0014:  ldloca.s   V_2
    IL_0016:  conv.u
    IL_0017:  ldloc.3
    IL_0018:  calli      unmanaged stdcall int32(native int,valuetype [System.Runtime]System.Reflection.ImageFileMachine*)
    IL_001d:  pop
    IL_001e:  ldloc.2
    IL_001f:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_CpuType

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.AddEngineOptions(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT options) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::AddEngineOptions
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::AddEngineOptions
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_ENGOPT)
    IL_0019:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.AddEngineOptions

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.WaitForEvent(valuetype [System.Runtime]System.TimeSpan timeout) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::WaitForEvent
    // Code size       57 (0x39)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             uint32 V_2,
             method unmanaged stdcall int32 *(native int,
             uint32,
             uint32) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldarga.s   timeout
    IL_000c:  call       instance float64 [System.Runtime]System.TimeSpan::get_TotalMilliseconds()
    IL_0011:  ldc.r8     4294967295.
    IL_001a:  bgt.s      IL_0026

    IL_001c:  ldarga.s   timeout
    IL_001e:  call       instance float64 [System.Runtime]System.TimeSpan::get_TotalMilliseconds()
    IL_0023:  conv.u4
    IL_0024:  br.s       IL_0027

    IL_0026:  ldc.i4.m1
    IL_0027:  stloc.2
    IL_0028:  ldloc.1
    IL_0029:  ldfld      method unmanaged stdcall int32 *(native int,uint32,uint32) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::WaitForEvent
    IL_002e:  stloc.3
    IL_002f:  ldloc.0
    IL_0030:  ldc.i4.0
    IL_0031:  ldloc.2
    IL_0032:  ldloc.3
    IL_0033:  calli      unmanaged stdcall int32(native int,uint32,uint32)
    IL_0038:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.WaitForEvent

  .method private hidebysig virtual final 
          instance void  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.Write(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT mask,
                                                                                            string text) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Write
    // Code size       50 (0x32)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
             char*) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldarg.2
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.2
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::OutputWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldarg.1
    IL_0025:  ldloc.2
    IL_0026:  ldloc.s    V_4
    IL_0028:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*)
    IL_002d:  pop
    IL_002e:  ldc.i4.0
    IL_002f:  conv.u
    IL_0030:  stloc.3
    IL_0031:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.Write

  .method private hidebysig virtual final 
          instance void  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.ControlledOutput(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL outCtl,
                                                                                                       valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT dbgOutput,
                                                                                                       string text) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::ControlledOutput
    // Code size       51 (0x33)
    .maxstack  5
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,
             char*) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldarg.3
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.3
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::ControlledOutputWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldarg.1
    IL_0025:  ldarg.2
    IL_0026:  ldloc.2
    IL_0027:  ldloc.s    V_4
    IL_0029:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTPUT,char*)
    IL_002e:  pop
    IL_002f:  ldc.i4.0
    IL_0030:  conv.u
    IL_0031:  stloc.3
    IL_0032:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.ControlledOutput

  .method private hidebysig virtual final 
          instance class [System.Runtime]System.Collections.Generic.IEnumerable`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX> 
          Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.EnumerateStackTrace(int32 maxFrames) cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.IteratorStateMachineAttribute::.ctor(class [System.Runtime]System.Type) = ( 01 00 80 9B 4D 69 63 72 6F 73 6F 66 74 2E 44 69   // ....Microsoft.Di
                                                                                                                                                      61 67 6E 6F 73 74 69 63 73 2E 52 75 6E 74 69 6D   // agnostics.Runtim
                                                                                                                                                      65 2E 55 74 69 6C 69 74 69 65 73 2E 44 62 67 45   // e.Utilities.DbgE
                                                                                                                                                      6E 67 2E 49 44 65 62 75 67 43 6F 6E 74 72 6F 6C   // ng.IDebugControl
                                                                                                                                                      57 72 61 70 70 65 72 2B 3C 4D 69 63 72 6F 73 6F   // Wrapper+<Microso
                                                                                                                                                      66 74 2D 44 69 61 67 6E 6F 73 74 69 63 73 2D 52   // ft-Diagnostics-R
                                                                                                                                                      75 6E 74 69 6D 65 2D 55 74 69 6C 69 74 69 65 73   // untime-Utilities
                                                                                                                                                      2D 44 62 67 45 6E 67 2D 49 44 65 62 75 67 43 6F   // -DbgEng-IDebugCo
                                                                                                                                                      6E 74 72 6F 6C 2D 45 6E 75 6D 65 72 61 74 65 53   // ntrol-EnumerateS
                                                                                                                                                      74 61 63 6B 54 72 61 63 65 3E 64 5F 5F 31 30 00   // tackTrace>d__10.
                                                                                                                                                      00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::EnumerateStackTrace
    // Code size       22 (0x16)
    .maxstack  8
    IL_0000:  ldc.i4.s   -2
    IL_0002:  newobj     instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::.ctor(int32)
    IL_0007:  dup
    IL_0008:  ldarg.0
    IL_0009:  stfld      class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>4__this'
    IL_000e:  dup
    IL_000f:  ldarg.1
    IL_0010:  stfld      int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper/'<Microsoft-Diagnostics-Runtime-Utilities-DbgEng-IDebugControl-EnumerateStackTrace>d__10'::'<>3__maxFrames'
    IL_0015:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.EnumerateStackTrace

  .method private hidebysig static int32 
          GetFrames(object thisPtr,
                    valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] frames) cil managed
  {
    // Code size       79 (0x4f)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX* V_2,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX[] pinned V_3,
             int32 V_4,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint64,
             uint64,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_5)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  dup
    IL_000c:  stloc.3
    IL_000d:  brfalse.s  IL_0014

    IL_000f:  ldloc.3
    IL_0010:  ldlen
    IL_0011:  conv.i4
    IL_0012:  brtrue.s   IL_0019

    IL_0014:  ldc.i4.0
    IL_0015:  conv.u
    IL_0016:  stloc.2
    IL_0017:  br.s       IL_0022

    IL_0019:  ldloc.3
    IL_001a:  ldc.i4.0
    IL_001b:  ldelema    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX
    IL_0020:  conv.u
    IL_0021:  stloc.2
    IL_0022:  ldloc.1
    IL_0023:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint64,uint64,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetStackTraceEx
    IL_0028:  stloc.s    V_5
    IL_002a:  ldloc.0
    IL_002b:  ldc.i4.0
    IL_002c:  conv.i8
    IL_002d:  ldc.i4.0
    IL_002e:  conv.i8
    IL_002f:  ldc.i4.0
    IL_0030:  conv.i8
    IL_0031:  ldloc.2
    IL_0032:  ldarg.1
    IL_0033:  ldlen
    IL_0034:  conv.i4
    IL_0035:  ldloca.s   V_4
    IL_0037:  ldloc.s    V_5
    IL_0039:  calli      unmanaged stdcall int32(native int,uint64,uint64,uint64,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STACK_FRAME_EX*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_003e:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0043:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0048:  brtrue.s   IL_004c

    IL_004a:  ldc.i4.0
    IL_004b:  ret

    IL_004c:  ldloc.s    V_4
    IL_004e:  ret
  } // end of method IDebugControlWrapper::GetFrames

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetExecutionStatus([out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& status) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::GetExecutionStatus
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetExecutionStatus
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_STATUS& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0019:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetExecutionStatus

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.Execute(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL outputControl,
                                                                                               string command,
                                                                                               valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE 'flags') cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::Execute
    // Code size       47 (0x2f)
    .maxstack  5
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,
             char*,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldarg.2
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.2
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::ExecuteWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldarg.1
    IL_0025:  ldloc.2
    IL_0026:  ldarg.3
    IL_0027:  ldloc.s    V_4
    IL_0029:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_OUTCTL,char*,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EXECUTE)
    IL_002e:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.Execute

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetLastEvent([out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION& ex,
                                                                                                   [out] uint32& tid,
                                                                                                   [out] string& description) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::GetLastEvent
    // Code size       254 (0xfe)
    .maxstack  11
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult V_2,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT V_3,
             uint32 V_4,
             int32 V_5,
             int32 V_6,
             char[] V_7,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint8*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_8,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION* V_9,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION& pinned V_10,
             char* V_11,
             char[] pinned V_12,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT V_13,
             uint32 V_14,
             uint32 V_15,
             int32 V_16,
             bool V_17)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetLastEventInformationWide
    IL_0010:  stloc.s    V_8
    IL_0012:  ldloc.0
    IL_0013:  ldloca.s   V_3
    IL_0015:  ldloca.s   V_4
    IL_0017:  ldarg.2
    IL_0018:  ldc.i4.0
    IL_0019:  conv.u
    IL_001a:  ldc.i4.0
    IL_001b:  ldloca.s   V_5
    IL_001d:  ldc.i4.0
    IL_001e:  conv.u
    IL_001f:  ldc.i4.0
    IL_0020:  ldloca.s   V_6
    IL_0022:  ldloc.s    V_8
    IL_0024:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0029:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_002e:  stloc.2
    IL_002f:  ldloc.2
    IL_0030:  call       bool [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0035:  brfalse.s  IL_0044

    IL_0037:  ldloc.3
    IL_0038:  ldc.i4.2
    IL_0039:  bne.un.s   IL_0044

    IL_003b:  ldloc.s    V_5
    IL_003d:  call       int32 [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::SizeOf<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION>()
    IL_0042:  beq.s      IL_0050

    IL_0044:  ldarg.1
    IL_0045:  initobj    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION
    IL_004b:  ldarg.3
    IL_004c:  ldnull
    IL_004d:  stind.ref
    IL_004e:  ldc.i4.0
    IL_004f:  ret

    IL_0050:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_0055:  ldloc.s    V_6
    IL_0057:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_005c:  stloc.s    V_7
    .try
    {
      IL_005e:  ldarg.1
      IL_005f:  initobj    Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION
      .try
      {
        IL_0065:  ldarg.1
        IL_0066:  stloc.s    V_10
        IL_0068:  ldloc.s    V_10
        IL_006a:  conv.u
        IL_006b:  stloc.s    V_9
        .try
        {
          IL_006d:  ldloc.s    V_7
          IL_006f:  dup
          IL_0070:  stloc.s    V_12
          IL_0072:  brfalse.s  IL_007a

          IL_0074:  ldloc.s    V_12
          IL_0076:  ldlen
          IL_0077:  conv.i4
          IL_0078:  brtrue.s   IL_0080

          IL_007a:  ldc.i4.0
          IL_007b:  conv.u
          IL_007c:  stloc.s    V_11
          IL_007e:  br.s       IL_008b

          IL_0080:  ldloc.s    V_12
          IL_0082:  ldc.i4.0
          IL_0083:  ldelema    [System.Runtime]System.Char
          IL_0088:  conv.u
          IL_0089:  stloc.s    V_11
          IL_008b:  ldloc.1
          IL_008c:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetLastEventInformationWide
          IL_0091:  stloc.s    V_8
          IL_0093:  ldloc.0
          IL_0094:  ldloca.s   V_13
          IL_0096:  ldloca.s   V_14
          IL_0098:  ldloca.s   V_15
          IL_009a:  ldloc.s    V_9
          IL_009c:  call       int32 [System.Runtime.CompilerServices.Unsafe]System.Runtime.CompilerServices.Unsafe::SizeOf<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_LAST_EVENT_INFO_EXCEPTION>()
          IL_00a1:  ldloca.s   V_5
          IL_00a3:  ldloc.s    V_11
          IL_00a5:  ldloc.s    V_6
          IL_00a7:  ldloca.s   V_16
          IL_00a9:  ldloc.s    V_8
          IL_00ab:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_EVENT& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
          IL_00b0:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
          IL_00b5:  stloc.2
          IL_00b6:  leave.s    IL_00c1

        }  // end .try
        finally
        {
          IL_00b8:  ldnull
          IL_00b9:  stloc.s    V_12
          IL_00bb:  endfinally
        }  // end handler
      }  // end .try
      finally
      {
        IL_00bc:  ldc.i4.0
        IL_00bd:  conv.u
        IL_00be:  stloc.s    V_10
        IL_00c0:  endfinally
      }  // end handler
      IL_00c1:  ldloc.2
      IL_00c2:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_00c7:  brtrue.s   IL_00d9

      IL_00c9:  ldarg.3
      IL_00ca:  ldloc.s    V_7
      IL_00cc:  ldc.i4.0
      IL_00cd:  ldloc.s    V_6
      IL_00cf:  ldc.i4.1
      IL_00d0:  sub
      IL_00d1:  newobj     instance void [System.Runtime]System.String::.ctor(char[],
                                                                              int32,
                                                                              int32)
      IL_00d6:  stind.ref
      IL_00d7:  br.s       IL_00e0

      IL_00d9:  ldarg.3
      IL_00da:  ldstr      ""
      IL_00df:  stind.ref
      IL_00e0:  ldloc.2
      IL_00e1:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_00e6:  ldc.i4.0
      IL_00e7:  ceq
      IL_00e9:  stloc.s    V_17
      IL_00eb:  leave.s    IL_00fb

    }  // end .try
    finally
    {
      IL_00ed:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00f2:  ldloc.s    V_7
      IL_00f4:  ldc.i4.0
      IL_00f5:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_00fa:  endfinally
    }  // end handler
    IL_00fb:  ldloc.s    V_17
    IL_00fd:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetLastEvent

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetNumberProcessors([out] uint32& numberProcessors) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::GetNumberProcessors
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetNumberProcessors
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0019:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetNumberProcessors

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetCurrentTimeDate([out] valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.DateTime>& timeDate) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::GetCurrentTimeDate
    // Code size       88 (0x58)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             uint32 V_2,
             method unmanaged stdcall int32 *(native int,
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_3,
             valuetype [System.Runtime]System.DateTimeOffset V_4,
             valuetype [System.Runtime]System.DateTime V_5)
    IL_0000:  ldarg.1
    IL_0001:  initobj    valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.DateTime>
    IL_0007:  ldarg.0
    IL_0008:  ldloca.s   V_0
    IL_000a:  ldloca.s   V_1
    IL_000c:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_0011:  ldloc.1
    IL_0012:  ldfld      method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetCurrentTimeDate
    IL_0017:  stloc.3
    IL_0018:  ldloc.0
    IL_0019:  ldloca.s   V_2
    IL_001b:  ldloc.3
    IL_001c:  calli      unmanaged stdcall int32(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0021:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0026:  dup
    IL_0027:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_002c:  brtrue.s   IL_0052

    IL_002e:  ldloc.2
    IL_002f:  conv.u8
    IL_0030:  call       valuetype [System.Runtime]System.DateTimeOffset [System.Runtime]System.DateTimeOffset::FromUnixTimeSeconds(int64)
    IL_0035:  stloc.s    V_4
    IL_0037:  ldarg.1
    IL_0038:  ldloca.s   V_4
    IL_003a:  call       instance valuetype [System.Runtime]System.DateTime [System.Runtime]System.DateTimeOffset::get_DateTime()
    IL_003f:  stloc.s    V_5
    IL_0041:  ldloca.s   V_5
    IL_0043:  call       instance valuetype [System.Runtime]System.DateTime [System.Runtime]System.DateTime::ToLocalTime()
    IL_0048:  newobj     instance void valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.DateTime>::.ctor(!0)
    IL_004d:  stobj      valuetype [System.Runtime]System.Nullable`1<valuetype [System.Runtime]System.DateTime>
    IL_0052:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0057:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetCurrentTimeDate

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetCurrentSystemUpTime([out] valuetype [System.Runtime]System.TimeSpan& upTime) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl::GetCurrentSystemUpTime
    // Code size       51 (0x33)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable* V_1,
             uint32 V_2,
             method unmanaged stdcall int32 *(native int,
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable::GetCurrentSystemUpTime
    IL_0010:  stloc.3
    IL_0011:  ldloc.0
    IL_0012:  ldloca.s   V_2
    IL_0014:  ldloc.3
    IL_0015:  calli      unmanaged stdcall int32(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_001f:  ldarg.1
    IL_0020:  ldloc.2
    IL_0021:  conv.r.un
    IL_0022:  conv.r8
    IL_0023:  call       valuetype [System.Runtime]System.TimeSpan [System.Runtime]System.TimeSpan::FromSeconds(float64)
    IL_0028:  stobj      [System.Runtime]System.TimeSpan
    IL_002d:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0032:  ret
  } // end of method IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.GetCurrentSystemUpTime

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlVtable*& vtable) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugControl()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugControlWrapper::GetVTable

  .property instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform
          Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.OSPlatform()
  {
    .get instance valuetype [System.Runtime.InteropServices.RuntimeInformation]System.Runtime.InteropServices.OSPlatform Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_OSPlatform()
  } // end of property IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.OSPlatform
  .property instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.PointerSize()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_PointerSize()
  } // end of property IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.PointerSize
  .property instance valuetype [System.Runtime]System.Reflection.ImageFileMachine
          Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.CpuType()
  {
    .get instance valuetype [System.Runtime]System.Reflection.ImageFileMachine Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.get_CpuType()
  } // end of property IDebugControlWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControl.CpuType
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugControlWrapper

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) ReadVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) WriteVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint64,uint8*,int32,int32,uint64*) SearchVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadVirtualUncached
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteVirtualUncached
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadPointersVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WritePointersVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WritePhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadControl
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteControl
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadIo
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteIo
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadMsr
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteMsr
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadBusData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteBusData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CheckLowMemory
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadDebuggerData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadProcessorSystemData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int VirtualToPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetVirtualTranslationPhysicalOffsets
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadHandleData
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int FillVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int FillPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces
{
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.WriteVirtual(uint64 address,
                                                                                                       valuetype [System.Runtime]System.Span`1<uint8> buffer,
                                                                                                       [out] int32& written) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::WriteVirtual
    // Code size       48 (0x30)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable* V_1,
             uint8* V_2,
             uint8& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint8*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper::GetVTable(object,
                                                                                                                native int&,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable*&)
    IL_000a:  ldarga.s   buffer
    IL_000c:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint8>::GetPinnableReference()
    IL_0011:  stloc.3
    IL_0012:  ldloc.3
    IL_0013:  conv.u
    IL_0014:  stloc.2
    IL_0015:  ldloc.1
    IL_0016:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable::WriteVirtual
    IL_001b:  stloc.s    V_4
    IL_001d:  ldloc.0
    IL_001e:  ldarg.1
    IL_001f:  ldloc.2
    IL_0020:  ldarga.s   buffer
    IL_0022:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_0027:  ldarg.3
    IL_0028:  ldloc.s    V_4
    IL_002a:  calli      unmanaged stdcall int32(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_002f:  ret
  } // end of method IDebugDataSpacesWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.WriteVirtual

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.ReadVirtual(uint64 address,
                                                                                                     valuetype [System.Runtime]System.Span`1<uint8> buffer,
                                                                                                     [out] int32& read) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::ReadVirtual
    // Code size       54 (0x36)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable* V_1,
             uint8* V_2,
             uint8& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint8*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper::GetVTable(object,
                                                                                                                native int&,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable*&)
    IL_000a:  ldarga.s   buffer
    IL_000c:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint8>::GetPinnableReference()
    IL_0011:  stloc.3
    IL_0012:  ldloc.3
    IL_0013:  conv.u
    IL_0014:  stloc.2
    IL_0015:  ldloc.1
    IL_0016:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable::ReadVirtual
    IL_001b:  stloc.s    V_4
    IL_001d:  ldloc.0
    IL_001e:  ldarg.1
    IL_001f:  ldloc.2
    IL_0020:  ldarga.s   buffer
    IL_0022:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_0027:  ldarg.3
    IL_0028:  ldloc.s    V_4
    IL_002a:  calli      unmanaged stdcall int32(native int,uint64,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_002f:  ldc.i4.0
    IL_0030:  clt
    IL_0032:  ldc.i4.0
    IL_0033:  ceq
    IL_0035:  ret
  } // end of method IDebugDataSpacesWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.ReadVirtual

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.Search(uint64 offset,
                                                                                                uint64 length,
                                                                                                valuetype [System.Runtime]System.Span`1<uint8> pattern,
                                                                                                int32 granularity,
                                                                                                [out] uint64& offsetFound) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces::Search
    // Code size       65 (0x41)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable* V_1,
             uint8* V_2,
             uint8& pinned V_3,
             uint64 V_4,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint64,
             uint8*,
             int32,
             int32,
             uint64*) V_5)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper::GetVTable(object,
                                                                                                                native int&,
                                                                                                                valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable*&)
    IL_000a:  ldarga.s   pattern
    IL_000c:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint8>::GetPinnableReference()
    IL_0011:  stloc.3
    IL_0012:  ldloc.3
    IL_0013:  conv.u
    IL_0014:  stloc.2
    IL_0015:  ldc.i4.0
    IL_0016:  conv.i8
    IL_0017:  stloc.s    V_4
    IL_0019:  ldloc.1
    IL_001a:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint64,uint8*,int32,int32,uint64*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable::SearchVirtual
    IL_001f:  stloc.s    V_5
    IL_0021:  ldloc.0
    IL_0022:  ldarg.1
    IL_0023:  ldarg.2
    IL_0024:  ldloc.2
    IL_0025:  ldarga.s   pattern
    IL_0027:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_002c:  ldarg.s    granularity
    IL_002e:  ldloca.s   V_4
    IL_0030:  conv.u
    IL_0031:  ldloc.s    V_5
    IL_0033:  calli      unmanaged stdcall int32(native int,uint64,uint64,uint8*,int32,int32,uint64*)
    IL_0038:  ldarg.s    offsetFound
    IL_003a:  ldloc.s    V_4
    IL_003c:  stind.i8
    IL_003d:  ldc.i4.0
    IL_003e:  ceq
    IL_0040:  ret
  } // end of method IDebugDataSpacesWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpaces.Search

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesVtable*& vtable) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugDataSpaces()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugDataSpacesWrapper::GetVTable

} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugDataSpacesWrapper

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddSymbolOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveSymbolOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSymbolOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNameByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOffsetByName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNearNameByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLineByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOffsetByLine
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetNumberModules
  .field public initonly method unmanaged stdcall int32 *(native int,int32,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetModuleByIndex
  .field private initonly native int GetModuleByModuleName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetModuleByOffset
  .field private initonly native int GetModuleNames
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32,uint64*,int32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*) GetModuleParameters
  .field private initonly native int GetSymbolModule
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTypeName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTypeId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTypeSize
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFieldOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolTypeId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOffsetTypeId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadTypedDataVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteTypedDataVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputTypedDataVirtual
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ReadTypedDataPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int WriteTypedDataPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputTypedDataPhysical
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetScope
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetScope
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int ResetScope
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetScopeSymbolGroup
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateSymbolGroup
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartSymbolMatch
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNextSymbolMatch
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int EndSymbolMatch
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Reload
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolPath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSymbolPath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendSymbolPath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetImagePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetImagePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendImagePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourcePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourcePathElement
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSourcePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendSourcePath
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int FindSourceFile
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceFileLineOffsets
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32,uint64,uint8*,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetModuleVersionInformation
  .field private initonly native int GetModuleNameString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetConstantName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFieldName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTypeOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddTypeOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveTypeOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetTypeOptions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetNameByOffsetWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetOffsetByNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNearNameByOffsetWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLineByOffsetWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetOffsetByLineWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetModuleByModuleNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolModuleWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTypeNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetTypeIdWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetFieldOffsetWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolTypeIdWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetScopeSymbolGroup2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int CreateSymbolGroup2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int StartSymbolMatchWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNextSymbolMatchWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*) ReloadWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetSymbolPathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*) SetSymbolPathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendSymbolPathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetImagePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetImagePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendImagePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourcePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourcePathElementWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetSourcePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AppendSourcePathWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int FindSourceFileWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceFileLineOffsetsWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetModuleVersionInformationWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,int32,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetModuleNameStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetConstantNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFieldNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int IsManagedModule
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetModuleByModuleName2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetModuleByModuleName2Wide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetModuleByOffset2
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddSyntheticModule
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddSyntheticModuleWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveSyntheticModule
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentScopeFrameIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetScopeFrameByIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetScopeFromJitDebugInfo
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetScopeFromStoredEvent
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputSymbolByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFunctionEntryByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFieldTypeAndOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetFieldTypeAndOffsetWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddSyntheticSymbol
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddSyntheticSymbolWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int RemoveSyntheticSymbol
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntriesByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntriesByName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntriesByNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryByToken
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryInformation
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryOffsetRegions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSymbolEntryBySymbolEntry
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntriesByOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntriesByLine
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntriesByLineWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntryString
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntryStringWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntryOffsetRegions
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSourceEntryBySourceEntry
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetScopeEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetScopeEx
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNameByInlineContext
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64,uint32,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetNameByInlineContextWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLineByInlineContext
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetLineByInlineContextWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int OutputSymbolByInlineContext
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
{
  .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .interfaceimpl type Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols
  .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .method private hidebysig specialname virtual final 
          instance string  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.get_SymbolPath() cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::get_SymbolPath
    // Code size       172 (0xac)
    .maxstack  5
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             int32 V_2,
             int32 V_3,
             char[] V_4,
             method unmanaged stdcall int32 *(native int,
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_5,
             bool V_6,
             char* V_7,
             char[] pinned V_8,
             string V_9)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetSymbolPathWide
    IL_0010:  stloc.s    V_5
    IL_0012:  ldloc.0
    IL_0013:  ldc.i4.0
    IL_0014:  conv.u
    IL_0015:  ldc.i4.0
    IL_0016:  ldloca.s   V_3
    IL_0018:  ldloc.s    V_5
    IL_001a:  calli      unmanaged stdcall int32(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001f:  stloc.2
    IL_0020:  ldloc.2
    IL_0021:  ldc.i4.0
    IL_0022:  bge.s      IL_0026

    IL_0024:  ldnull
    IL_0025:  ret

    IL_0026:  ldloc.3
    IL_0027:  ldc.i4.1
    IL_0028:  bgt.un.s   IL_002f

    IL_002a:  ldc.i4.1
    IL_002b:  stloc.s    V_6
    IL_002d:  br.s       IL_0032

    IL_002f:  ldc.i4.0
    IL_0030:  stloc.s    V_6
    IL_0032:  ldloc.s    V_6
    IL_0034:  brfalse.s  IL_003c

    IL_0036:  ldsfld     string [System.Runtime]System.String::Empty
    IL_003b:  ret

    IL_003c:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_0041:  ldloc.3
    IL_0042:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_0047:  stloc.s    V_4
    .try
    {
      .try
      {
        IL_0049:  ldloc.s    V_4
        IL_004b:  dup
        IL_004c:  stloc.s    V_8
        IL_004e:  brfalse.s  IL_0056

        IL_0050:  ldloc.s    V_8
        IL_0052:  ldlen
        IL_0053:  conv.i4
        IL_0054:  brtrue.s   IL_005c

        IL_0056:  ldc.i4.0
        IL_0057:  conv.u
        IL_0058:  stloc.s    V_7
        IL_005a:  br.s       IL_0067

        IL_005c:  ldloc.s    V_8
        IL_005e:  ldc.i4.0
        IL_005f:  ldelema    [System.Runtime]System.Char
        IL_0064:  conv.u
        IL_0065:  stloc.s    V_7
        IL_0067:  ldloc.1
        IL_0068:  ldfld      method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetSymbolPathWide
        IL_006d:  stloc.s    V_5
        IL_006f:  ldloc.0
        IL_0070:  ldloc.s    V_7
        IL_0072:  ldloc.3
        IL_0073:  ldloca.s   V_3
        IL_0075:  ldloc.s    V_5
        IL_0077:  calli      unmanaged stdcall int32(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
        IL_007c:  stloc.2
        IL_007d:  leave.s    IL_0083

      }  // end .try
      finally
      {
        IL_007f:  ldnull
        IL_0080:  stloc.s    V_8
        IL_0082:  endfinally
      }  // end handler
      IL_0083:  ldloc.2
      IL_0084:  ldc.i4.0
      IL_0085:  bge.s      IL_008c

      IL_0087:  ldnull
      IL_0088:  stloc.s    V_9
      IL_008a:  leave.s    IL_00a9

      IL_008c:  ldloc.s    V_4
      IL_008e:  ldc.i4.0
      IL_008f:  ldloc.3
      IL_0090:  ldc.i4.1
      IL_0091:  sub
      IL_0092:  newobj     instance void [System.Runtime]System.String::.ctor(char[],
                                                                              int32,
                                                                              int32)
      IL_0097:  stloc.s    V_9
      IL_0099:  leave.s    IL_00a9

    }  // end .try
    finally
    {
      IL_009b:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00a0:  ldloc.s    V_4
      IL_00a2:  ldc.i4.0
      IL_00a3:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_00a8:  endfinally
    }  // end handler
    IL_00a9:  ldloc.s    V_9
    IL_00ab:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.get_SymbolPath

  .method private hidebysig specialname virtual final 
          instance void  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.set_SymbolPath(string 'value') cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::set_SymbolPath
    // Code size       103 (0x67)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             char*) V_4,
             char* V_5)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  call       bool [System.Runtime]System.String::IsNullOrWhiteSpace(string)
    IL_0010:  brfalse.s  IL_003e

    IL_0012:  ldsfld     string [System.Runtime]System.String::Empty
    IL_0017:  dup
    IL_0018:  brtrue.s   IL_001f

    IL_001a:  pop
    IL_001b:  ldc.i4.0
    IL_001c:  conv.u
    IL_001d:  br.s       IL_0027

    IL_001f:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0024:  stloc.3
    IL_0025:  ldloc.3
    IL_0026:  conv.u
    IL_0027:  stloc.2
    IL_0028:  ldloc.1
    IL_0029:  ldfld      method unmanaged stdcall int32 *(native int,char*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::SetSymbolPathWide
    IL_002e:  stloc.s    V_4
    IL_0030:  ldloc.0
    IL_0031:  ldloc.2
    IL_0032:  ldloc.s    V_4
    IL_0034:  calli      unmanaged stdcall int32(native int,char*)
    IL_0039:  pop
    IL_003a:  ldc.i4.0
    IL_003b:  conv.u
    IL_003c:  stloc.3
    IL_003d:  ret

    IL_003e:  ldarg.1
    IL_003f:  brtrue.s   IL_0045

    IL_0041:  ldc.i4.0
    IL_0042:  conv.u
    IL_0043:  br.s       IL_004e

    IL_0045:  ldarg.1
    IL_0046:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_004b:  stloc.3
    IL_004c:  ldloc.3
    IL_004d:  conv.u
    IL_004e:  stloc.s    V_5
    IL_0050:  ldloc.1
    IL_0051:  ldfld      method unmanaged stdcall int32 *(native int,char*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::SetSymbolPathWide
    IL_0056:  stloc.s    V_4
    IL_0058:  ldloc.0
    IL_0059:  ldloc.s    V_5
    IL_005b:  ldloc.s    V_4
    IL_005d:  calli      unmanaged stdcall int32(native int,char*)
    IL_0062:  pop
    IL_0063:  ldc.i4.0
    IL_0064:  conv.u
    IL_0065:  stloc.3
    IL_0066:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.set_SymbolPath

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNumberModules([out] int32& modules,
                                                                                                        [out] int32& unloadedModules) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetNumberModules
    // Code size       27 (0x1b)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetNumberModules
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldarg.2
    IL_0014:  ldloc.2
    IL_0015:  calli      unmanaged stdcall int32(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNumberModules

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetImageBase(int32 index,
                                                                                                    [out] uint64& baseAddress) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetImageBase
    // Code size       27 (0x1b)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             int32,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleByIndex
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldarg.2
    IL_0014:  ldloc.2
    IL_0015:  calli      unmanaged stdcall int32(native int,int32,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetImageBase

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleParameters(valuetype [System.Runtime]System.ReadOnlySpan`1<uint64> baseAddresses,
                                                                                                           valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS> parameters) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleParameters
    // Code size       79 (0x4f)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             int32 V_2,
             uint64* V_3,
             uint64& pinned V_4,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS* V_5,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS& pinned V_6,
             method unmanaged stdcall int32 *(native int,
             int32,
             uint64*,
             int32,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*) V_7)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarga.s   baseAddresses
    IL_000c:  call       instance int32 valuetype [System.Runtime]System.ReadOnlySpan`1<uint64>::get_Length()
    IL_0011:  ldarga.s   parameters
    IL_0013:  call       instance int32 valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS>::get_Length()
    IL_0018:  call       int32 [System.Runtime]System.Math::Min(int32,
                                                                int32)
    IL_001d:  stloc.2
    IL_001e:  ldarga.s   baseAddresses
    IL_0020:  call       instance !0& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) valuetype [System.Runtime]System.ReadOnlySpan`1<uint64>::GetPinnableReference()
    IL_0025:  stloc.s    V_4
    IL_0027:  ldloc.s    V_4
    IL_0029:  conv.u
    IL_002a:  stloc.3
    IL_002b:  ldarga.s   parameters
    IL_002d:  call       instance !0& valuetype [System.Runtime]System.Span`1<valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS>::GetPinnableReference()
    IL_0032:  stloc.s    V_6
    IL_0034:  ldloc.s    V_6
    IL_0036:  conv.u
    IL_0037:  stloc.s    V_5
    IL_0039:  ldloc.1
    IL_003a:  ldfld      method unmanaged stdcall int32 *(native int,int32,uint64*,int32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleParameters
    IL_003f:  stloc.s    V_7
    IL_0041:  ldloc.0
    IL_0042:  ldloc.2
    IL_0043:  ldloc.3
    IL_0044:  ldc.i4.0
    IL_0045:  ldloc.s    V_5
    IL_0047:  ldloc.s    V_7
    IL_0049:  calli      unmanaged stdcall int32(native int,int32,uint64*,int32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*)
    IL_004e:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleParameters

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.Reload(string module) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::Reload
    // Code size       45 (0x2d)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             char*) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.1
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,char*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::ReloadWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldloc.2
    IL_0025:  ldloc.s    V_4
    IL_0027:  calli      unmanaged stdcall int32(native int,char*)
    IL_002c:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.Reload

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleParameters(uint64 baseAddresses,
                                                                                                           [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS& parameters) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleParameters
    // Code size       38 (0x26)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS* V_2,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             int32,
             uint64*,
             int32,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.2
    IL_000b:  stloc.3
    IL_000c:  ldloc.3
    IL_000d:  conv.u
    IL_000e:  stloc.2
    IL_000f:  ldloc.1
    IL_0010:  ldfld      method unmanaged stdcall int32 *(native int,int32,uint64*,int32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleParameters
    IL_0015:  stloc.s    V_4
    IL_0017:  ldloc.0
    IL_0018:  ldc.i4.1
    IL_0019:  ldarga.s   baseAddresses
    IL_001b:  conv.u
    IL_001c:  ldc.i4.0
    IL_001d:  ldloc.2
    IL_001e:  ldloc.s    V_4
    IL_0020:  calli      unmanaged stdcall int32(native int,int32,uint64*,int32,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODULE_PARAMETERS*)
    IL_0025:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleParameters

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleVersionInformation(int32 index,
                                                                                                                   uint64 address,
                                                                                                                   string item,
                                                                                                                   valuetype [System.Runtime]System.Span`1<uint8> buffer) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param [3]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleVersionInformation
    // Code size       91 (0x5b)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             uint8* V_2,
             uint8& pinned V_3,
             uint8* V_4,
             uint8[] pinned V_5,
             int32 V_6,
             method unmanaged stdcall int32 *(native int,
             int32,
             uint64,
             uint8*,
             uint8*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_7)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  call       class [System.Runtime]System.Text.Encoding [System.Runtime]System.Text.Encoding::get_ASCII()
    IL_000f:  ldarg.3
    IL_0010:  callvirt   instance uint8[] [System.Runtime]System.Text.Encoding::GetBytes(string)
    IL_0015:  ldarga.s   buffer
    IL_0017:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint8>::GetPinnableReference()
    IL_001c:  stloc.3
    IL_001d:  ldloc.3
    IL_001e:  conv.u
    IL_001f:  stloc.2
    IL_0020:  dup
    IL_0021:  stloc.s    V_5
    IL_0023:  brfalse.s  IL_002b

    IL_0025:  ldloc.s    V_5
    IL_0027:  ldlen
    IL_0028:  conv.i4
    IL_0029:  brtrue.s   IL_0031

    IL_002b:  ldc.i4.0
    IL_002c:  conv.u
    IL_002d:  stloc.s    V_4
    IL_002f:  br.s       IL_003c

    IL_0031:  ldloc.s    V_5
    IL_0033:  ldc.i4.0
    IL_0034:  ldelema    [System.Runtime]System.Byte
    IL_0039:  conv.u
    IL_003a:  stloc.s    V_4
    IL_003c:  ldloc.1
    IL_003d:  ldfld      method unmanaged stdcall int32 *(native int,int32,uint64,uint8*,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleVersionInformation
    IL_0042:  stloc.s    V_7
    IL_0044:  ldloc.0
    IL_0045:  ldarg.1
    IL_0046:  ldarg.2
    IL_0047:  ldloc.s    V_4
    IL_0049:  ldloc.2
    IL_004a:  ldarga.s   buffer
    IL_004c:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint8>::get_Length()
    IL_0051:  ldloca.s   V_6
    IL_0053:  ldloc.s    V_7
    IL_0055:  calli      unmanaged stdcall int32(native int,int32,uint64,uint8*,uint8*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_005a:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleVersionInformation

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleName(valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME which,
                                                                                                     uint64 baseAddress,
                                                                                                     [out] string& name) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleName
    // Code size       179 (0xb3)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             int32 V_2,
             int32 V_3,
             char[] V_4,
             method unmanaged stdcall int32 *(native int,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,
             int32,
             uint64,
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_5,
             char* V_6,
             char[] pinned V_7,
             int32 V_8,
             valuetype [System.Runtime]System.Span`1<char> V_9)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,int32,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleNameStringWide
    IL_0010:  stloc.s    V_5
    IL_0012:  ldloc.0
    IL_0013:  ldarg.1
    IL_0014:  ldc.i4.m1
    IL_0015:  ldarg.2
    IL_0016:  ldc.i4.0
    IL_0017:  conv.u
    IL_0018:  ldc.i4.0
    IL_0019:  ldloca.s   V_3
    IL_001b:  ldloc.s    V_5
    IL_001d:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,int32,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0022:  stloc.2
    IL_0023:  ldloc.2
    IL_0024:  ldc.i4.0
    IL_0025:  bge.s      IL_0030

    IL_0027:  ldarg.3
    IL_0028:  ldsfld     string [System.Runtime]System.String::Empty
    IL_002d:  stind.ref
    IL_002e:  ldloc.2
    IL_002f:  ret

    IL_0030:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_0035:  ldloc.3
    IL_0036:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_003b:  stloc.s    V_4
    IL_003d:  ldloc.s    V_4
    IL_003f:  dup
    IL_0040:  stloc.s    V_7
    IL_0042:  brfalse.s  IL_004a

    IL_0044:  ldloc.s    V_7
    IL_0046:  ldlen
    IL_0047:  conv.i4
    IL_0048:  brtrue.s   IL_0050

    IL_004a:  ldc.i4.0
    IL_004b:  conv.u
    IL_004c:  stloc.s    V_6
    IL_004e:  br.s       IL_005b

    IL_0050:  ldloc.s    V_7
    IL_0052:  ldc.i4.0
    IL_0053:  ldelema    [System.Runtime]System.Char
    IL_0058:  conv.u
    IL_0059:  stloc.s    V_6
    IL_005b:  ldloc.1
    IL_005c:  ldfld      method unmanaged stdcall int32 *(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,int32,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleNameStringWide
    IL_0061:  stloc.s    V_5
    IL_0063:  ldloc.0
    IL_0064:  ldarg.1
    IL_0065:  ldc.i4.m1
    IL_0066:  ldarg.2
    IL_0067:  ldloc.s    V_6
    IL_0069:  ldloc.3
    IL_006a:  ldloca.s   V_8
    IL_006c:  ldloc.s    V_5
    IL_006e:  calli      unmanaged stdcall int32(native int,valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.DEBUG_MODNAME,int32,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0073:  stloc.2
    IL_0074:  ldnull
    IL_0075:  stloc.s    V_7
    IL_0077:  ldloc.2
    IL_0078:  ldc.i4.0
    IL_0079:  bge.s      IL_0084

    IL_007b:  ldarg.3
    IL_007c:  ldsfld     string [System.Runtime]System.String::Empty
    IL_0081:  stind.ref
    IL_0082:  br.s       IL_00a4

    IL_0084:  ldarg.3
    IL_0085:  ldloc.s    V_4
    IL_0087:  newobj     instance void valuetype [System.Runtime]System.Span`1<char>::.ctor(!0[])
    IL_008c:  stloc.s    V_9
    IL_008e:  ldloca.s   V_9
    IL_0090:  ldc.i4.0
    IL_0091:  ldloc.3
    IL_0092:  ldc.i4.1
    IL_0093:  sub
    IL_0094:  call       instance valuetype [System.Runtime]System.Span`1<!0> valuetype [System.Runtime]System.Span`1<char>::Slice(int32,
                                                                                                                                   int32)
    IL_0099:  call       valuetype [System.Runtime]System.ReadOnlySpan`1<!0> valuetype [System.Runtime]System.Span`1<char>::op_Implicit(valuetype [System.Runtime]System.Span`1<!0>)
    IL_009e:  newobj     instance void [System.Runtime]System.String::.ctor(valuetype [System.Runtime]System.ReadOnlySpan`1<char>)
    IL_00a3:  stind.ref
    IL_00a4:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_00a9:  ldloc.s    V_4
    IL_00ab:  ldc.i4.0
    IL_00ac:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                      bool)
    IL_00b1:  ldloc.2
    IL_00b2:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleName

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetTypeId(uint64 moduleBase,
                                                                                                 string name,
                                                                                                 [out] uint64& typeId) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetTypeId
    // Code size       47 (0x2f)
    .maxstack  5
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             uint64,
             char*,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.2
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.2
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetTypeIdWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldarg.1
    IL_0025:  ldloc.2
    IL_0026:  ldarg.3
    IL_0027:  ldloc.s    V_4
    IL_0029:  calli      unmanaged stdcall int32(native int,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_002e:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetTypeId

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetFieldOffset(uint64 moduleBase,
                                                                                                      uint64 typeId,
                                                                                                      string name,
                                                                                                      [out] uint64& offset) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetFieldOffset
    // Code size       49 (0x31)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint64,
             char*,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.3
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.3
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetFieldOffsetWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldarg.1
    IL_0025:  ldarg.2
    IL_0026:  ldloc.2
    IL_0027:  ldarg.s    offset
    IL_0029:  ldloc.s    V_4
    IL_002b:  calli      unmanaged stdcall int32(native int,uint64,uint64,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0030:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetFieldOffset

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleByOffset(uint64 baseAddr,
                                                                                                         int32 nextIndex,
                                                                                                         [out] int32& index,
                                                                                                         [out] uint64& claimedBaseAddr) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetModuleByOffset
    // Code size       30 (0x1e)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             uint64,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint64,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetModuleByOffset
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldarg.2
    IL_0014:  ldarg.3
    IL_0015:  ldarg.s    claimedBaseAddr
    IL_0017:  ldloc.2
    IL_0018:  calli      unmanaged stdcall int32(native int,uint64,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001d:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetModuleByOffset

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetOffsetByName(string name,
                                                                                                      [out] uint64& offset) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetOffsetByName
    // Code size       58 (0x3a)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             char* V_2,
             char& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             char*,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000a:  ldarg.1
    IL_000b:  brtrue.s   IL_0011

    IL_000d:  ldc.i4.0
    IL_000e:  conv.u
    IL_000f:  br.s       IL_001a

    IL_0011:  ldarg.1
    IL_0012:  call       instance char& modreq([System.Runtime]System.Runtime.InteropServices.InAttribute) [System.Runtime]System.String::GetPinnableReference()
    IL_0017:  stloc.3
    IL_0018:  ldloc.3
    IL_0019:  conv.u
    IL_001a:  stloc.2
    IL_001b:  ldloc.1
    IL_001c:  ldfld      method unmanaged stdcall int32 *(native int,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetOffsetByNameWide
    IL_0021:  stloc.s    V_4
    IL_0023:  ldloc.0
    IL_0024:  ldloc.2
    IL_0025:  ldarg.2
    IL_0026:  ldloc.s    V_4
    IL_0028:  calli      unmanaged stdcall int32(native int,char*,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_002d:  brtrue.s   IL_0031

    IL_002f:  ldc.i4.1
    IL_0030:  ret

    IL_0031:  ldc.i4.0
    IL_0032:  conv.u
    IL_0033:  stloc.3
    IL_0034:  ldarg.2
    IL_0035:  ldc.i4.0
    IL_0036:  conv.i8
    IL_0037:  stind.i8
    IL_0038:  ldc.i4.0
    IL_0039:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetOffsetByName

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNameByOffset(uint64 address,
                                                                                                      [out] string& name,
                                                                                                      [out] uint64& displacement) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [2]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetNameByOffset
    // Code size       192 (0xc0)
    .maxstack  7
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             int32 V_2,
             int32 V_3,
             char[] V_4,
             uint64 V_5,
             method unmanaged stdcall int32 *(native int,
             uint64,
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_6,
             bool V_7,
             char* V_8,
             char[] pinned V_9)
    IL_0000:  ldarg.3
    IL_0001:  ldc.i4.0
    IL_0002:  conv.i8
    IL_0003:  stind.i8
    IL_0004:  ldarg.0
    IL_0005:  ldloca.s   V_0
    IL_0007:  ldloca.s   V_1
    IL_0009:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000e:  ldloc.1
    IL_000f:  ldfld      method unmanaged stdcall int32 *(native int,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetNameByOffsetWide
    IL_0014:  stloc.s    V_6
    IL_0016:  ldloc.0
    IL_0017:  ldarg.1
    IL_0018:  ldc.i4.0
    IL_0019:  conv.u
    IL_001a:  ldc.i4.0
    IL_001b:  ldloca.s   V_3
    IL_001d:  ldloca.s   V_5
    IL_001f:  ldloc.s    V_6
    IL_0021:  calli      unmanaged stdcall int32(native int,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0026:  stloc.2
    IL_0027:  ldloc.2
    IL_0028:  ldc.i4.0
    IL_0029:  bge.s      IL_0030

    IL_002b:  ldarg.2
    IL_002c:  ldnull
    IL_002d:  stind.ref
    IL_002e:  ldc.i4.0
    IL_002f:  ret

    IL_0030:  ldloc.3
    IL_0031:  ldc.i4.1
    IL_0032:  bgt.un.s   IL_0039

    IL_0034:  ldc.i4.1
    IL_0035:  stloc.s    V_7
    IL_0037:  br.s       IL_003c

    IL_0039:  ldc.i4.0
    IL_003a:  stloc.s    V_7
    IL_003c:  ldloc.s    V_7
    IL_003e:  brfalse.s  IL_0049

    IL_0040:  ldarg.2
    IL_0041:  ldsfld     string [System.Runtime]System.String::Empty
    IL_0046:  stind.ref
    IL_0047:  ldc.i4.1
    IL_0048:  ret

    IL_0049:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_004e:  ldloc.3
    IL_004f:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_0054:  stloc.s    V_4
    .try
    {
      .try
      {
        IL_0056:  ldloc.s    V_4
        IL_0058:  dup
        IL_0059:  stloc.s    V_9
        IL_005b:  brfalse.s  IL_0063

        IL_005d:  ldloc.s    V_9
        IL_005f:  ldlen
        IL_0060:  conv.i4
        IL_0061:  brtrue.s   IL_0069

        IL_0063:  ldc.i4.0
        IL_0064:  conv.u
        IL_0065:  stloc.s    V_8
        IL_0067:  br.s       IL_0074

        IL_0069:  ldloc.s    V_9
        IL_006b:  ldc.i4.0
        IL_006c:  ldelema    [System.Runtime]System.Char
        IL_0071:  conv.u
        IL_0072:  stloc.s    V_8
        IL_0074:  ldloc.1
        IL_0075:  ldfld      method unmanaged stdcall int32 *(native int,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetNameByOffsetWide
        IL_007a:  stloc.s    V_6
        IL_007c:  ldloc.0
        IL_007d:  ldarg.1
        IL_007e:  ldloc.s    V_8
        IL_0080:  ldloc.3
        IL_0081:  ldloca.s   V_3
        IL_0083:  ldarg.3
        IL_0084:  ldloc.s    V_6
        IL_0086:  calli      unmanaged stdcall int32(native int,uint64,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
        IL_008b:  stloc.2
        IL_008c:  leave.s    IL_0092

      }  // end .try
      finally
      {
        IL_008e:  ldnull
        IL_008f:  stloc.s    V_9
        IL_0091:  endfinally
      }  // end handler
      IL_0092:  ldloc.2
      IL_0093:  brtrue.s   IL_00a4

      IL_0095:  ldarg.2
      IL_0096:  ldloc.s    V_4
      IL_0098:  ldc.i4.0
      IL_0099:  ldloc.3
      IL_009a:  ldc.i4.1
      IL_009b:  sub
      IL_009c:  newobj     instance void [System.Runtime]System.String::.ctor(char[],
                                                                              int32,
                                                                              int32)
      IL_00a1:  stind.ref
      IL_00a2:  br.s       IL_00a7

      IL_00a4:  ldarg.2
      IL_00a5:  ldnull
      IL_00a6:  stind.ref
      IL_00a7:  ldloc.2
      IL_00a8:  ldc.i4.0
      IL_00a9:  ceq
      IL_00ab:  stloc.s    V_7
      IL_00ad:  leave.s    IL_00bd

    }  // end .try
    finally
    {
      IL_00af:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00b4:  ldloc.s    V_4
      IL_00b6:  ldc.i4.0
      IL_00b7:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_00bc:  endfinally
    }  // end handler
    IL_00bd:  ldloc.s    V_7
    IL_00bf:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNameByOffset

  .method private hidebysig virtual final 
          instance bool  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNameByInlineContext(uint64 offset,
                                                                                                             uint32 inlineContext,
                                                                                                             [out] string& name,
                                                                                                             [out] uint64& displacement) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .param [3]
    .custom instance void [System.Runtime]System.Diagnostics.CodeAnalysis.NotNullWhenAttribute::.ctor(bool) = ( 01 00 01 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols::GetNameByInlineContext
    // Code size       196 (0xc4)
    .maxstack  8
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable* V_1,
             int32 V_2,
             int32 V_3,
             char[] V_4,
             uint64 V_5,
             method unmanaged stdcall int32 *(native int,
             uint64,
             uint32,
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_6,
             bool V_7,
             char* V_8,
             char[] pinned V_9)
    IL_0000:  ldarg.s    displacement
    IL_0002:  ldc.i4.0
    IL_0003:  conv.i8
    IL_0004:  stind.i8
    IL_0005:  ldarg.0
    IL_0006:  ldloca.s   V_0
    IL_0008:  ldloca.s   V_1
    IL_000a:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::GetVTable(object,
                                                                                                             native int&,
                                                                                                             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*&)
    IL_000f:  ldloc.1
    IL_0010:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint32,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetNameByInlineContextWide
    IL_0015:  stloc.s    V_6
    IL_0017:  ldloc.0
    IL_0018:  ldarg.1
    IL_0019:  ldarg.2
    IL_001a:  ldc.i4.0
    IL_001b:  conv.u
    IL_001c:  ldc.i4.0
    IL_001d:  ldloca.s   V_3
    IL_001f:  ldloca.s   V_5
    IL_0021:  ldloc.s    V_6
    IL_0023:  calli      unmanaged stdcall int32(native int,uint64,uint32,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0028:  stloc.2
    IL_0029:  ldloc.2
    IL_002a:  ldc.i4.0
    IL_002b:  bge.s      IL_0032

    IL_002d:  ldarg.3
    IL_002e:  ldnull
    IL_002f:  stind.ref
    IL_0030:  ldc.i4.0
    IL_0031:  ret

    IL_0032:  ldloc.3
    IL_0033:  ldc.i4.1
    IL_0034:  bgt.un.s   IL_003b

    IL_0036:  ldc.i4.1
    IL_0037:  stloc.s    V_7
    IL_0039:  br.s       IL_003e

    IL_003b:  ldc.i4.0
    IL_003c:  stloc.s    V_7
    IL_003e:  ldloc.s    V_7
    IL_0040:  brfalse.s  IL_004b

    IL_0042:  ldarg.3
    IL_0043:  ldsfld     string [System.Runtime]System.String::Empty
    IL_0048:  stind.ref
    IL_0049:  ldc.i4.1
    IL_004a:  ret

    IL_004b:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_0050:  ldloc.3
    IL_0051:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_0056:  stloc.s    V_4
    .try
    {
      .try
      {
        IL_0058:  ldloc.s    V_4
        IL_005a:  dup
        IL_005b:  stloc.s    V_9
        IL_005d:  brfalse.s  IL_0065

        IL_005f:  ldloc.s    V_9
        IL_0061:  ldlen
        IL_0062:  conv.i4
        IL_0063:  brtrue.s   IL_006b

        IL_0065:  ldc.i4.0
        IL_0066:  conv.u
        IL_0067:  stloc.s    V_8
        IL_0069:  br.s       IL_0076

        IL_006b:  ldloc.s    V_9
        IL_006d:  ldc.i4.0
        IL_006e:  ldelema    [System.Runtime]System.Char
        IL_0073:  conv.u
        IL_0074:  stloc.s    V_8
        IL_0076:  ldloc.1
        IL_0077:  ldfld      method unmanaged stdcall int32 *(native int,uint64,uint32,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable::GetNameByInlineContextWide
        IL_007c:  stloc.s    V_6
        IL_007e:  ldloc.0
        IL_007f:  ldarg.1
        IL_0080:  ldarg.2
        IL_0081:  ldloc.s    V_8
        IL_0083:  ldloc.3
        IL_0084:  ldloca.s   V_3
        IL_0086:  ldarg.s    displacement
        IL_0088:  ldloc.s    V_6
        IL_008a:  calli      unmanaged stdcall int32(native int,uint64,uint32,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute),uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
        IL_008f:  stloc.2
        IL_0090:  leave.s    IL_0096

      }  // end .try
      finally
      {
        IL_0092:  ldnull
        IL_0093:  stloc.s    V_9
        IL_0095:  endfinally
      }  // end handler
      IL_0096:  ldloc.2
      IL_0097:  brtrue.s   IL_00a8

      IL_0099:  ldarg.3
      IL_009a:  ldloc.s    V_4
      IL_009c:  ldc.i4.0
      IL_009d:  ldloc.3
      IL_009e:  ldc.i4.1
      IL_009f:  sub
      IL_00a0:  newobj     instance void [System.Runtime]System.String::.ctor(char[],
                                                                              int32,
                                                                              int32)
      IL_00a5:  stind.ref
      IL_00a6:  br.s       IL_00ab

      IL_00a8:  ldarg.3
      IL_00a9:  ldnull
      IL_00aa:  stind.ref
      IL_00ab:  ldloc.2
      IL_00ac:  ldc.i4.0
      IL_00ad:  ceq
      IL_00af:  stloc.s    V_7
      IL_00b1:  leave.s    IL_00c1

    }  // end .try
    finally
    {
      IL_00b3:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00b8:  ldloc.s    V_4
      IL_00ba:  ldc.i4.0
      IL_00bb:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_00c0:  endfinally
    }  // end handler
    IL_00c1:  ldloc.s    V_7
    IL_00c3:  ret
  } // end of method IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.GetNameByInlineContext

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsVtable*& vtable) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSymbols()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugSymbolsWrapper::GetVTable

  .property instance string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.SymbolPath()
  {
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .get instance string Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.get_SymbolPath()
    .set instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.set_SymbolPath(string)
  } // end of property IDebugSymbolsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbols.SymbolPath
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSymbolsWrapper

.class private sequential ansi sealed beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable
       extends [System.Runtime]System.ValueType
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int QueryInterface
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int AddRef
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int Release
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventThread
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventProcess
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentThreadId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32) SetCurrentThreadId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentProcessId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetCurrentProcessId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetNumberThreads
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTotalNumberThreads
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32,int32,uint32*,uint32*) GetThreadIdsByIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetThreadIdByProcessor
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentThreadDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetThreadIdByDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentThreadTeb
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetThreadIdByTeb
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentThreadSystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetThreadIdBySystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentThreadHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetThreadIdByHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberProcesses
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessIdsByIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentProcessDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessIdByDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentProcessPeb
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessIdByPeb
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentProcessSystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessIdBySystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentProcessHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetProcessIdByHandle
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentProcessExecutableName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentProcessUpTime
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetImplicitThreadDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetImplicitThreadDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetImplicitProcessDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int SetImplicitProcessDataOffset
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetEventSystem
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentSystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,int32) SetCurrentSystemId
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetNumberSystems
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemIdsByIndex
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetTotalNumberThreadsAndProcesses
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentSystemServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetSystemByServer
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly native int GetCurrentSystemServerName
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) GetCurrentProcessExecutableNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
  .field public initonly native int GetCurrentSystemServerNameWide
  .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable

.class interface private abstract auto ansi beforefieldinit Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper
       implements Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects
{
  .custom instance void [System.Runtime.InteropServices]System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute::.ctor() = ( 01 00 00 00 ) 
  .method private hidebysig specialname virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_ProcessSystemId() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_ProcessSystemId
    // Code size       33 (0x21)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             int32 V_2,
             method unmanaged stdcall int32 *(native int,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentProcessSystemId
    IL_0010:  stloc.3
    IL_0011:  ldloc.0
    IL_0012:  ldloca.s   V_2
    IL_0014:  ldloc.3
    IL_0015:  calli      unmanaged stdcall int32(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ldc.i4.0
    IL_001b:  bge.s      IL_001f

    IL_001d:  ldc.i4.m1
    IL_001e:  ret

    IL_001f:  ldloc.2
    IL_0020:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_ProcessSystemId

  .method private hidebysig specialname virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_CurrentThreadId() cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::get_CurrentThreadId
    // Code size       33 (0x21)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             int32 V_2,
             method unmanaged stdcall int32 *(native int,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentThreadId
    IL_0010:  stloc.3
    IL_0011:  ldloc.0
    IL_0012:  ldloca.s   V_2
    IL_0014:  ldloc.3
    IL_0015:  calli      unmanaged stdcall int32(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ldc.i4.0
    IL_001b:  bge.s      IL_001f

    IL_001d:  ldc.i4.m1
    IL_001e:  ret

    IL_001f:  ldloc.2
    IL_0020:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_CurrentThreadId

  .method private hidebysig specialname virtual final 
          instance void  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.set_CurrentThreadId(int32 'value') cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::set_CurrentThreadId
    // Code size       27 (0x1b)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             int32) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::SetCurrentThreadId
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,int32)
    IL_0019:  pop
    IL_001a:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.set_CurrentThreadId

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentThreadTeb([out] uint64& teb) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetCurrentThreadTeb
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentThreadTeb
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0019:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentThreadTeb

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessTeb([out] uint64& teb) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetCurrentProcessTeb
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentProcessPeb
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,uint64& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0019:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessTeb

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetNumberThreads([out] int32& threadCount) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetNumberThreads
    // Code size       26 (0x1a)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetNumberThreads
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldloc.2
    IL_0014:  calli      unmanaged stdcall int32(native int,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_0019:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetNumberThreads

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetThreadIdBySystemId(int32 systemId,
                                                                                                                   [out] int32& threadId) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetThreadIdBySystemId
    // Code size       27 (0x1b)
    .maxstack  4
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             method unmanaged stdcall int32 *(native int,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetThreadIdBySystemId
    IL_0010:  stloc.2
    IL_0011:  ldloc.0
    IL_0012:  ldarg.1
    IL_0013:  ldarg.2
    IL_0014:  ldloc.2
    IL_0015:  calli      unmanaged stdcall int32(native int,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetThreadIdBySystemId

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetThreadSystemIDs(valuetype [System.Runtime]System.Span`1<uint32> sysIds) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetThreadSystemIDs
    // Code size       49 (0x31)
    .maxstack  6
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             uint32* V_2,
             uint32& pinned V_3,
             method unmanaged stdcall int32 *(native int,
             int32,
             int32,
             uint32*,
             uint32*) V_4)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldarga.s   sysIds
    IL_000c:  call       instance !0& valuetype [System.Runtime]System.Span`1<uint32>::GetPinnableReference()
    IL_0011:  stloc.3
    IL_0012:  ldloc.3
    IL_0013:  conv.u
    IL_0014:  stloc.2
    IL_0015:  ldloc.1
    IL_0016:  ldfld      method unmanaged stdcall int32 *(native int,int32,int32,uint32*,uint32*) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetThreadIdsByIndex
    IL_001b:  stloc.s    V_4
    IL_001d:  ldloc.0
    IL_001e:  ldc.i4.0
    IL_001f:  ldarga.s   sysIds
    IL_0021:  call       instance int32 valuetype [System.Runtime]System.Span`1<uint32>::get_Length()
    IL_0026:  ldc.i4.0
    IL_0027:  conv.u
    IL_0028:  ldloc.2
    IL_0029:  ldloc.s    V_4
    IL_002b:  calli      unmanaged stdcall int32(native int,int32,int32,uint32*,uint32*)
    IL_0030:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetThreadSystemIDs

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessUpTime([out] valuetype [System.Runtime]System.TimeSpan& upTime) cil managed
  {
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetCurrentProcessUpTime
    // Code size       41 (0x29)
    .maxstack  3
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             uint32 V_2,
             method unmanaged stdcall int32 *(native int,
             uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_3)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentProcessUpTime
    IL_0010:  stloc.3
    IL_0011:  ldloc.0
    IL_0012:  ldloca.s   V_2
    IL_0014:  ldloc.3
    IL_0015:  calli      unmanaged stdcall int32(native int,uint32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001a:  ldarg.1
    IL_001b:  ldloc.2
    IL_001c:  conv.r.un
    IL_001d:  conv.r8
    IL_001e:  call       valuetype [System.Runtime]System.TimeSpan [System.Runtime]System.TimeSpan::FromSeconds(float64)
    IL_0023:  stobj      [System.Runtime]System.TimeSpan
    IL_0028:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessUpTime

  .method private hidebysig virtual final 
          instance int32  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessExecutableNameWide([out] string& exeName) cil managed
  {
    .custom instance void System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .override Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects::GetCurrentProcessExecutableNameWide
    // Code size       215 (0xd7)
    .maxstack  5
    .locals init (native int V_0,
             valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable* V_1,
             valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult V_2,
             int32 V_3,
             char[] V_4,
             method unmanaged stdcall int32 *(native int,
             char*,
             int32,
             int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) V_5,
             bool V_6,
             char* V_7,
             char[] pinned V_8,
             int32 V_9)
    IL_0000:  ldarg.0
    IL_0001:  ldloca.s   V_0
    IL_0003:  ldloca.s   V_1
    IL_0005:  call       void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::GetVTable(object,
                                                                                                                   native int&,
                                                                                                                   valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*&)
    IL_000a:  ldloc.1
    IL_000b:  ldfld      method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentProcessExecutableNameWide
    IL_0010:  stloc.s    V_5
    IL_0012:  ldloc.0
    IL_0013:  ldc.i4.0
    IL_0014:  conv.u
    IL_0015:  ldc.i4.0
    IL_0016:  ldloca.s   V_3
    IL_0018:  ldloc.s    V_5
    IL_001a:  calli      unmanaged stdcall int32(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
    IL_001f:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
    IL_0024:  stloc.2
    IL_0025:  ldloc.2
    IL_0026:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_002b:  ldc.i4.0
    IL_002c:  bge.s      IL_0038

    IL_002e:  ldarg.1
    IL_002f:  ldnull
    IL_0030:  stind.ref
    IL_0031:  ldloc.2
    IL_0032:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0037:  ret

    IL_0038:  ldloc.3
    IL_0039:  ldc.i4.1
    IL_003a:  bgt.un.s   IL_0041

    IL_003c:  ldc.i4.1
    IL_003d:  stloc.s    V_6
    IL_003f:  br.s       IL_0044

    IL_0041:  ldc.i4.0
    IL_0042:  stloc.s    V_6
    IL_0044:  ldloc.s    V_6
    IL_0046:  brfalse.s  IL_0056

    IL_0048:  ldarg.1
    IL_0049:  ldsfld     string [System.Runtime]System.String::Empty
    IL_004e:  stind.ref
    IL_004f:  ldloc.2
    IL_0050:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
    IL_0055:  ret

    IL_0056:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
    IL_005b:  ldloc.3
    IL_005c:  callvirt   instance !0[] class [System.Runtime]System.Buffers.ArrayPool`1<char>::Rent(int32)
    IL_0061:  stloc.s    V_4
    .try
    {
      .try
      {
        IL_0063:  ldloc.s    V_4
        IL_0065:  dup
        IL_0066:  stloc.s    V_8
        IL_0068:  brfalse.s  IL_0070

        IL_006a:  ldloc.s    V_8
        IL_006c:  ldlen
        IL_006d:  conv.i4
        IL_006e:  brtrue.s   IL_0076

        IL_0070:  ldc.i4.0
        IL_0071:  conv.u
        IL_0072:  stloc.s    V_7
        IL_0074:  br.s       IL_0081

        IL_0076:  ldloc.s    V_8
        IL_0078:  ldc.i4.0
        IL_0079:  ldelema    [System.Runtime]System.Char
        IL_007e:  conv.u
        IL_007f:  stloc.s    V_7
        IL_0081:  ldloc.1
        IL_0082:  ldfld      method unmanaged stdcall int32 *(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute)) Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable::GetCurrentProcessExecutableNameWide
        IL_0087:  stloc.s    V_5
        IL_0089:  ldloc.0
        IL_008a:  ldloc.s    V_7
        IL_008c:  ldloc.3
        IL_008d:  ldloca.s   V_9
        IL_008f:  ldloc.s    V_5
        IL_0091:  calli      unmanaged stdcall int32(native int,char*,int32,int32& modreq([System.Runtime]System.Runtime.InteropServices.OutAttribute))
        IL_0096:  call       valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(int32)
        IL_009b:  stloc.2
        IL_009c:  leave.s    IL_00a2

      }  // end .try
      finally
      {
        IL_009e:  ldnull
        IL_009f:  stloc.s    V_8
        IL_00a1:  endfinally
      }  // end handler
      IL_00a2:  ldloc.2
      IL_00a3:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_00a8:  brtrue.s   IL_00b9

      IL_00aa:  ldarg.1
      IL_00ab:  ldloc.s    V_4
      IL_00ad:  ldc.i4.0
      IL_00ae:  ldloc.3
      IL_00af:  ldc.i4.1
      IL_00b0:  sub
      IL_00b1:  newobj     instance void [System.Runtime]System.String::.ctor(char[],
                                                                              int32,
                                                                              int32)
      IL_00b6:  stind.ref
      IL_00b7:  br.s       IL_00bc

      IL_00b9:  ldarg.1
      IL_00ba:  ldnull
      IL_00bb:  stind.ref
      IL_00bc:  ldloc.2
      IL_00bd:  call       int32 [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult::op_Implicit(valuetype [Microsoft.Diagnostics.Runtime]Microsoft.Diagnostics.Runtime.Utilities.HResult)
      IL_00c2:  stloc.s    V_9
      IL_00c4:  leave.s    IL_00d4

    }  // end .try
    finally
    {
      IL_00c6:  call       class [System.Runtime]System.Buffers.ArrayPool`1<!0> class [System.Runtime]System.Buffers.ArrayPool`1<char>::get_Shared()
      IL_00cb:  ldloc.s    V_4
      IL_00cd:  ldc.i4.0
      IL_00ce:  callvirt   instance void class [System.Runtime]System.Buffers.ArrayPool`1<char>::Return(!0[],
                                                                                                        bool)
      IL_00d3:  endfinally
    }  // end handler
    IL_00d4:  ldloc.s    V_9
    IL_00d6:  ret
  } // end of method IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.GetCurrentProcessExecutableNameWide

  .method private hidebysig static void  GetVTable(object ths,
                                                   [out] native int& self,
                                                   [out] valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsVtable*& vtable) cil managed
  {
    .param [1]
    .custom instance void System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [2]
    .custom instance void System.Runtime.CompilerServices.NativeIntegerAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldarg.0
    IL_0002:  castclass  Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider
    IL_0007:  callvirt   instance native int Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDbgInterfaceProvider::get_DebugSystemObjects()
    IL_000c:  stind.i
    IL_000d:  ldarg.2
    IL_000e:  ldarg.1
    IL_000f:  ldind.i
    IL_0010:  ldind.i
    IL_0011:  stind.i
    IL_0012:  ret
  } // end of method IDebugSystemObjectsWrapper::GetVTable

  .property instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.ProcessSystemId()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_ProcessSystemId()
  } // end of property IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.ProcessSystemId
  .property instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.CurrentThreadId()
  {
    .get instance int32 Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.get_CurrentThreadId()
    .set instance void Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.set_CurrentThreadId(int32)
  } // end of property IDebugSystemObjectsWrapper::Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjects.CurrentThreadId
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.IDebugSystemObjectsWrapper

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST SOURCE_PATH_HAS_SOURCE_SERVER = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST TARGET_EXCEPTION_CONTEXT = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST TARGET_EXCEPTION_THREAD = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST TARGET_EXCEPTION_RECORD = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_ADDITIONAL_CREATE_OPTIONS = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST SET_ADDITIONAL_CREATE_OPTIONS = uint32(0x00000005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_WIN32_MAJOR_MINOR_VERSIONS = uint32(0x00000006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST READ_USER_MINIDUMP_STREAM = uint32(0x00000007)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST TARGET_CAN_DETACH = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST SET_LOCAL_IMPLICIT_COMMAND_LINE = uint32(0x00000009)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_CAPTURED_EVENT_CODE_OFFSET = uint32(0x0000000A)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST READ_CAPTURED_EVENT_CODE_STREAM = uint32(0x0000000B)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST EXT_TYPED_DATA_ANSI = uint32(0x0000000C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_EXTENSION_SEARCH_PATH_WIDE = uint32(0x0000000D)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_TEXT_COMPLETIONS_WIDE = uint32(0x0000000E)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_CACHED_SYMBOL_INFO = uint32(0x0000000F)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST ADD_CACHED_SYMBOL_INFO = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST REMOVE_CACHED_SYMBOL_INFO = uint32(0x00000011)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_TEXT_COMPLETIONS_ANSI = uint32(0x00000012)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST CURRENT_OUTPUT_CALLBACKS_ARE_DML_AWARE = uint32(0x00000013)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_OFFSET_UNWIND_INFORMATION = uint32(0x00000014)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST GET_DUMP_HEADER = uint32(0x00000015)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST SET_DUMP_HEADER = uint32(0x00000016)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST MIDORI = uint32(0x00000017)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST PROCESS_DESCRIPTORS = uint32(0x00000018)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST MISC_INFORMATION = uint32(0x00000019)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST OPEN_PROCESS_TOKEN = uint32(0x0000001A)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST OPEN_THREAD_TOKEN = uint32(0x0000001B)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST DUPLICATE_TOKEN = uint32(0x0000001C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST QUERY_INFO_TOKEN = uint32(0x0000001D)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST CLOSE_TOKEN = uint32(0x0000001E)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST WOW_PROCESS = uint32(0x0000001F)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST WOW_MODULE = uint32(0x00000020)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST LIVE_USER_NON_INVASIVE = uint32(0x00000021)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST RESUME_THREAD = uint32(0x00000022)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.DEBUG_REQUEST

.class public auto ansi sealed Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE
       extends [System.Runtime]System.Enum
{
  .field public specialname rtspecialname uint32 value__
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE UnusedStream = uint32(0x00000000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ReservedStream0 = uint32(0x00000001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ReservedStream1 = uint32(0x00000002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ThreadListStream = uint32(0x00000003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ModuleListStream = uint32(0x00000004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE MemoryListStream = uint32(0x00000005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ExceptionStream = uint32(0x00000006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE SystemInfoStream = uint32(0x00000007)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ThreadExListStream = uint32(0x00000008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE Memory64ListStream = uint32(0x00000009)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE CommentStreamA = uint32(0x0000000A)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE CommentStreamW = uint32(0x0000000B)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE HandleDataStream = uint32(0x0000000C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE FunctionTableStream = uint32(0x0000000D)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE UnloadedModuleListStream = uint32(0x0000000E)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE MiscInfoStream = uint32(0x0000000F)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE MemoryInfoListStream = uint32(0x00000010)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ThreadInfoListStream = uint32(0x00000011)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE HandleOperationListStream = uint32(0x00000012)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE TokenStream = uint32(0x00000013)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE JavaScriptDataStream = uint32(0x00000014)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE SystemMemoryInfoStream = uint32(0x00000015)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ProcessVmCountersStream = uint32(0x00000016)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE IptTraceStream = uint32(0x00000017)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ThreadNamesStream = uint32(0x00000018)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamNull = uint32(0x00008000)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamSystemInfo = uint32(0x00008001)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamException = uint32(0x00008002)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamModuleList = uint32(0x00008003)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamProcessList = uint32(0x00008004)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamThreadList = uint32(0x00008005)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamThreadContextList = uint32(0x00008006)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamThreadCallStackList = uint32(0x00008007)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamMemoryVirtualList = uint32(0x00008008)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamMemoryPhysicalList = uint32(0x00008009)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamBucketParameters = uint32(0x0000800A)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamProcessModuleMap = uint32(0x0000800B)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE ceStreamDiagnosisList = uint32(0x0000800C)
  .field public static literal valuetype Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE LastReservedStream = uint32(0x0000FFFF)
} // end of class Microsoft.Diagnostics.Runtime.Utilities.DbgEng.Structs.MINIDUMP_STREAM_TYPE


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
// WARNING: Created Win32 resource file C:\Users\guy.ravid.TIPPROD\Desktop\Microsoft.Diagnostics.Runtime.Utilities.Output.res
