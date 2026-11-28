; ModuleID = 'geisha_module'
source_filename = "geisha_module"
target datalayout = "e-m:e-p:32:32-p10:8:8-p20:8:8-i64:64-n32:64-S128-ni:1:10:20"
target triple = "wasm32-unknown-unknown"

@__gs_argc = internal global i32 0
@__gs_argv = internal global ptr null

declare void @gc_init_with_stack(i64, ptr) nounwind
declare void @gc_register_root(ptr) nounwind
declare i64 @gc_handle_new(ptr) nounwind
declare ptr @gc_handle_get(i64) nounwind
declare void @gc_handle_free(i64) nounwind
declare void @gc_trim() nounwind
declare void @gc_set_thresholds(i64, i64) nounwind
declare i64 @gc_heap_live_bytes() nounwind
declare noalias nonnull ptr @gc_alloc(i64) nounwind
declare noalias nonnull ptr @gc_alloc_atomic(i64) nounwind
declare noalias nonnull ptr @gc_alloc_atomic_uninit(i64) nounwind
declare i32 @gs_str_cmp(ptr, ptr) nounwind willreturn memory(argmem: read)
declare void @gs_match_fail() cold noreturn nounwind
declare void @gs_bounds_fail(i32, i32) cold noreturn nounwind
declare void @gs_div_zero_fail() cold noreturn nounwind
declare i64 @gs_strlen(ptr) nounwind willreturn memory(argmem: read)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly, ptr noalias readonly, i64, i1 immarg) nounwind
declare void @llvm.memmove.p0.p0.i64(ptr writeonly, ptr readonly, i64, i1 immarg) nounwind
declare i32 @llvm.ctpop.i32(i32) nounwind willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) nounwind willreturn memory(none)
declare i32 @llvm.cttz.i32(i32, i1 immarg) nounwind willreturn memory(none)
declare ptr @llvm.stacksave.p0() nounwind
declare void @llvm.stackrestore.p0(ptr) nounwind
declare double @llvm.exp.f64(double) nounwind willreturn memory(none)
declare double @llvm.log.f64(double) nounwind willreturn memory(none)
declare double @llvm.sqrt.f64(double) nounwind willreturn memory(none)
declare double @llvm.sin.f64(double) nounwind willreturn memory(none)
declare double @llvm.cos.f64(double) nounwind willreturn memory(none)
declare double @llvm.pow.f64(double, double) nounwind willreturn memory(none)
declare double @llvm.fabs.f64(double) nounwind willreturn memory(none)
declare double @llvm.floor.f64(double) nounwind willreturn memory(none)
declare double @llvm.ceil.f64(double) nounwind willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) nounwind willreturn memory(none)
declare float @llvm.exp.f32(float) nounwind willreturn memory(none)
declare float @llvm.log.f32(float) nounwind willreturn memory(none)
declare float @llvm.sqrt.f32(float) nounwind willreturn memory(none)
declare float @llvm.sin.f32(float) nounwind willreturn memory(none)
declare float @llvm.cos.f32(float) nounwind willreturn memory(none)
declare float @llvm.pow.f32(float, float) nounwind willreturn memory(none)
declare float @llvm.fabs.f32(float) nounwind willreturn memory(none)
declare float @llvm.floor.f32(float) nounwind willreturn memory(none)
declare float @llvm.ceil.f32(float) nounwind willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) nounwind willreturn memory(none)
declare double @tanh(double) nounwind willreturn memory(none)
declare float @tanhf(float) nounwind willreturn memory(none)
declare ptr @gc_foreign_ptr_new(ptr, ptr, i64) nounwind
declare ptr @gc_foreign_ptr_alloc(i64) nounwind
declare ptr @gc_foreign_ptr_get(ptr) nounwind
declare i64 @gc_external_live_bytes() nounwind
declare ptr @gc_arena_new() nounwind
declare ptr @gc_arena_alloc(ptr, i64) nounwind
declare void @gc_arena_destroy(ptr) nounwind
declare void @gs_conc_par_tabulate(ptr, i32, ptr, ptr)
declare void @printLn(ptr, ptr) nounwind
declare void @putNumber(i32, ptr) nounwind
declare void @putFloat(double, ptr) nounwind
declare void @putF32(float, ptr) nounwind
declare void @putChar(i8, ptr) nounwind

declare double @strtod(ptr, ptr)

@.adt.tag.0 = private unnamed_addr constant { i32 } { i32 0 }, align 4
@.cls.0 = private unnamed_addr constant { ptr, i32, {} } { ptr @main.inner.closure..tmp12, i32 0, {} zeroinitializer }, align 8
@.cls.1 = private unnamed_addr constant { ptr, i32, {} } { ptr @main.inner.closure..tmp45, i32 0, {} zeroinitializer }, align 8
@.str.0 = private unnamed_addr constant [42 x i8] c"-----------------------------------------\00", align 1
@.str.1 = private unnamed_addr constant [29 x i8] c"Total area across 3 shapes: \00", align 1
@.str.2 = private unnamed_addr constant [10 x i8] c"Circle(r=\00", align 1
@.str.3 = private unnamed_addr constant [2 x i8] c")\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"Rect(\00", align 1
@.str.5 = private unnamed_addr constant [4 x i8] c" x \00", align 1
@.str.6 = private unnamed_addr constant [12 x i8] c"Triangle(b=\00", align 1
@.str.7 = private unnamed_addr constant [5 x i8] c", h=\00", align 1
@.str.8 = private unnamed_addr constant [3 x i8] c"  \00", align 1
@.str.9 = private unnamed_addr constant [14 x i8] c"  ->  area = \00", align 1
@.str.10 = private unnamed_addr constant [12 x i8] c"-2147483648\00", align 1
@.str.11 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.12 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.13 = private unnamed_addr constant [4 x i8] c"NaN\00", align 1
@.str.14 = private unnamed_addr constant [5 x i8] c"-inf\00", align 1
@.str.15 = private unnamed_addr constant [4 x i8] c"inf\00", align 1
@.str.16 = private unnamed_addr constant [3 x i8] c"0x\00", align 1
@.str.17 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.18 = private unnamed_addr constant [21 x i8] c"-9223372036854775808\00", align 1
@.str.19 = private unnamed_addr constant [19 x i8] c"empty float string\00", align 1
@.str.20 = private unnamed_addr constant [16 x i8] c"invalid float: \00", align 1
@.str.21 = private unnamed_addr constant [19 x i8] c"integer overflow: \00", align 1
@.str.22 = private unnamed_addr constant [21 x i8] c"empty integer string\00", align 1
@.str.23 = private unnamed_addr constant [18 x i8] c"invalid integer: \00", align 1

define void @__geisha_init() nounwind "wasm-export-name"="__geisha_init" {
entry:
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r35 = alloca ptr
  %r37 = alloca ptr
  %r40 = alloca double
  %r1 = call ptr @gc_alloc_atomic_uninit(i64 24)
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %r1, i32 0, i32 0
  store i32 0, ptr %r2
  %r3 = getelementptr inbounds { i32, [2 x i64] }, ptr %r1, i32 0, i32 1
  %r4 = getelementptr inbounds { double }, ptr %r3, i32 0, i32 0
  store double 0x4008000000000000, ptr %r4
  %r5 = call ptr @gc_alloc_atomic_uninit(i64 24)
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 0
  store i32 1, ptr %r6
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 1
  %r8 = getelementptr inbounds { double, double }, ptr %r7, i32 0, i32 0
  store double 0x4012000000000000, ptr %r8
  %r9 = getelementptr inbounds { double, double }, ptr %r7, i32 0, i32 1
  store double 0x4000000000000000, ptr %r9
  %r10 = call ptr @gc_alloc_atomic_uninit(i64 24)
  %r11 = getelementptr inbounds { i32, [2 x i64] }, ptr %r10, i32 0, i32 0
  store i32 2, ptr %r11
  %r12 = getelementptr inbounds { i32, [2 x i64] }, ptr %r10, i32 0, i32 1
  %r13 = getelementptr inbounds { double, double }, ptr %r12, i32 0, i32 0
  store double 0x4018000000000000, ptr %r13
  %r14 = getelementptr inbounds { double, double }, ptr %r12, i32 0, i32 1
  store double 0x400C000000000000, ptr %r14
  %r15 = call ptr @gc_alloc(i64 12)
  %r16 = getelementptr inbounds { i32, [2 x i32] }, ptr %r15, i32 0, i32 0
  store i32 1, ptr %r16
  %r17 = getelementptr inbounds { i32, [2 x i32] }, ptr %r15, i32 0, i32 1
  %r18 = getelementptr inbounds { ptr, ptr }, ptr %r17, i32 0, i32 0
  store ptr %r10, ptr %r18
  %r19 = getelementptr inbounds { ptr, ptr }, ptr %r17, i32 0, i32 1
  store ptr @.adt.tag.0, ptr %r19
  %r20 = call ptr @gc_alloc(i64 12)
  %r21 = getelementptr inbounds { i32, [2 x i32] }, ptr %r20, i32 0, i32 0
  store i32 1, ptr %r21
  %r22 = getelementptr inbounds { i32, [2 x i32] }, ptr %r20, i32 0, i32 1
  %r23 = getelementptr inbounds { ptr, ptr }, ptr %r22, i32 0, i32 0
  store ptr %r5, ptr %r23
  %r24 = getelementptr inbounds { ptr, ptr }, ptr %r22, i32 0, i32 1
  store ptr %r15, ptr %r24
  %r25 = call ptr @gc_alloc(i64 12)
  %r26 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 0
  store i32 1, ptr %r26
  %r27 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 1
  %r28 = getelementptr inbounds { ptr, ptr }, ptr %r27, i32 0, i32 0
  store ptr %r1, ptr %r28
  %r29 = getelementptr inbounds { ptr, ptr }, ptr %r27, i32 0, i32 1
  store ptr %r20, ptr %r29
  store ptr %r25, ptr %r30
  %r31 = load ptr, ptr %r30
  store ptr @.cls.0, ptr %r32
  %r33 = load ptr, ptr %r32
  %r34 = call ptr @std.list.listMap_Shape_Int(ptr %r31, ptr %r33, ptr null)
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r30
  store ptr @.cls.1, ptr %r37
  %r38 = load ptr, ptr %r37
  %r39 = call double @std.list.listFold_Shape_Float(ptr %r36, double 0x0000000000000000, ptr %r38, ptr null)
  store double %r39, ptr %r40
  call void @printLn(ptr @.str.0, ptr null)
  %r41 = load double, ptr %r40
  %r42 = call ptr @std.str.floatToStr(double %r41, ptr null)
  %r43 = call i64 @gs_strlen(ptr @.str.1)
  %r44 = call i64 @gs_strlen(ptr %r42)
  %r45 = add i64 %r43, %r44
  %r46 = add i64 %r45, 1
  %r47 = call ptr @gc_alloc_atomic_uninit(i64 %r46)
  call void @llvm.memcpy.p0.p0.i64(ptr %r47, ptr @.str.1, i64 %r43, i1 false)
  %r48 = getelementptr i8, ptr %r47, i64 %r43
  call void @llvm.memcpy.p0.p0.i64(ptr %r48, ptr %r42, i64 %r44, i1 false)
  %r49 = getelementptr i8, ptr %r47, i64 %r45
  store i8 0, ptr %r49
  call void @printLn(ptr %r47, ptr null)
  ret void
}

define internal ptr @__inst_Describe_Shape_describe(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r8 = alloca double
  %r28 = alloca double
  %r31 = alloca double
  %r67 = alloca double
  %r70 = alloca double
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  switch i32 %r4, label %sw.fail.5 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 i32 2, label %sw.arm.4 ]

sw.cont.1:
  %r103 = phi ptr [ %r22, %sw.arm.2 ], [ %r61, %sw.arm.3 ], [ %r100, %sw.arm.4 ]
  ret ptr %r103

sw.arm.2:
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  %r7 = load double, ptr %r6
  store double %r7, ptr %r8
  %r9 = load double, ptr %r8
  %r10 = call ptr @std.str.floatToStr(double %r9, ptr null)
  %r11 = call i64 @gs_strlen(ptr @.str.2)
  %r12 = call i64 @gs_strlen(ptr %r10)
  %r13 = add i64 %r11, %r12
  %r14 = add i64 %r13, 1
  %r15 = call ptr @gc_alloc_atomic_uninit(i64 %r14)
  call void @llvm.memcpy.p0.p0.i64(ptr %r15, ptr @.str.2, i64 %r11, i1 false)
  %r16 = getelementptr i8, ptr %r15, i64 %r11
  call void @llvm.memcpy.p0.p0.i64(ptr %r16, ptr %r10, i64 %r12, i1 false)
  %r17 = getelementptr i8, ptr %r15, i64 %r13
  store i8 0, ptr %r17
  %r18 = call i64 @gs_strlen(ptr %r15)
  %r19 = call i64 @gs_strlen(ptr @.str.3)
  %r20 = add i64 %r18, %r19
  %r21 = add i64 %r20, 1
  %r22 = call ptr @gc_alloc_atomic_uninit(i64 %r21)
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r15, i64 %r18, i1 false)
  %r23 = getelementptr i8, ptr %r22, i64 %r18
  call void @llvm.memcpy.p0.p0.i64(ptr %r23, ptr @.str.3, i64 %r19, i1 false)
  %r24 = getelementptr i8, ptr %r22, i64 %r20
  store i8 0, ptr %r24
  br label %sw.cont.1

sw.arm.3:
  %r25 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r26 = getelementptr inbounds { double, double }, ptr %r25, i32 0, i32 0
  %r27 = load double, ptr %r26
  store double %r27, ptr %r28
  %r29 = getelementptr inbounds { double, double }, ptr %r25, i32 0, i32 1
  %r30 = load double, ptr %r29
  store double %r30, ptr %r31
  %r32 = load double, ptr %r28
  %r33 = call ptr @std.str.floatToStr(double %r32, ptr null)
  %r34 = call i64 @gs_strlen(ptr @.str.4)
  %r35 = call i64 @gs_strlen(ptr %r33)
  %r36 = add i64 %r34, %r35
  %r37 = add i64 %r36, 1
  %r38 = call ptr @gc_alloc_atomic_uninit(i64 %r37)
  call void @llvm.memcpy.p0.p0.i64(ptr %r38, ptr @.str.4, i64 %r34, i1 false)
  %r39 = getelementptr i8, ptr %r38, i64 %r34
  call void @llvm.memcpy.p0.p0.i64(ptr %r39, ptr %r33, i64 %r35, i1 false)
  %r40 = getelementptr i8, ptr %r38, i64 %r36
  store i8 0, ptr %r40
  %r41 = call i64 @gs_strlen(ptr %r38)
  %r42 = call i64 @gs_strlen(ptr @.str.5)
  %r43 = add i64 %r41, %r42
  %r44 = add i64 %r43, 1
  %r45 = call ptr @gc_alloc_atomic_uninit(i64 %r44)
  call void @llvm.memcpy.p0.p0.i64(ptr %r45, ptr %r38, i64 %r41, i1 false)
  %r46 = getelementptr i8, ptr %r45, i64 %r41
  call void @llvm.memcpy.p0.p0.i64(ptr %r46, ptr @.str.5, i64 %r42, i1 false)
  %r47 = getelementptr i8, ptr %r45, i64 %r43
  store i8 0, ptr %r47
  %r48 = load double, ptr %r31
  %r49 = call ptr @std.str.floatToStr(double %r48, ptr null)
  %r50 = call i64 @gs_strlen(ptr %r45)
  %r51 = call i64 @gs_strlen(ptr %r49)
  %r52 = add i64 %r50, %r51
  %r53 = add i64 %r52, 1
  %r54 = call ptr @gc_alloc_atomic_uninit(i64 %r53)
  call void @llvm.memcpy.p0.p0.i64(ptr %r54, ptr %r45, i64 %r50, i1 false)
  %r55 = getelementptr i8, ptr %r54, i64 %r50
  call void @llvm.memcpy.p0.p0.i64(ptr %r55, ptr %r49, i64 %r51, i1 false)
  %r56 = getelementptr i8, ptr %r54, i64 %r52
  store i8 0, ptr %r56
  %r57 = call i64 @gs_strlen(ptr %r54)
  %r58 = call i64 @gs_strlen(ptr @.str.3)
  %r59 = add i64 %r57, %r58
  %r60 = add i64 %r59, 1
  %r61 = call ptr @gc_alloc_atomic_uninit(i64 %r60)
  call void @llvm.memcpy.p0.p0.i64(ptr %r61, ptr %r54, i64 %r57, i1 false)
  %r62 = getelementptr i8, ptr %r61, i64 %r57
  call void @llvm.memcpy.p0.p0.i64(ptr %r62, ptr @.str.3, i64 %r58, i1 false)
  %r63 = getelementptr i8, ptr %r61, i64 %r59
  store i8 0, ptr %r63
  br label %sw.cont.1

sw.arm.4:
  %r64 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r65 = getelementptr inbounds { double, double }, ptr %r64, i32 0, i32 0
  %r66 = load double, ptr %r65
  store double %r66, ptr %r67
  %r68 = getelementptr inbounds { double, double }, ptr %r64, i32 0, i32 1
  %r69 = load double, ptr %r68
  store double %r69, ptr %r70
  %r71 = load double, ptr %r67
  %r72 = call ptr @std.str.floatToStr(double %r71, ptr null)
  %r73 = call i64 @gs_strlen(ptr @.str.6)
  %r74 = call i64 @gs_strlen(ptr %r72)
  %r75 = add i64 %r73, %r74
  %r76 = add i64 %r75, 1
  %r77 = call ptr @gc_alloc_atomic_uninit(i64 %r76)
  call void @llvm.memcpy.p0.p0.i64(ptr %r77, ptr @.str.6, i64 %r73, i1 false)
  %r78 = getelementptr i8, ptr %r77, i64 %r73
  call void @llvm.memcpy.p0.p0.i64(ptr %r78, ptr %r72, i64 %r74, i1 false)
  %r79 = getelementptr i8, ptr %r77, i64 %r75
  store i8 0, ptr %r79
  %r80 = call i64 @gs_strlen(ptr %r77)
  %r81 = call i64 @gs_strlen(ptr @.str.7)
  %r82 = add i64 %r80, %r81
  %r83 = add i64 %r82, 1
  %r84 = call ptr @gc_alloc_atomic_uninit(i64 %r83)
  call void @llvm.memcpy.p0.p0.i64(ptr %r84, ptr %r77, i64 %r80, i1 false)
  %r85 = getelementptr i8, ptr %r84, i64 %r80
  call void @llvm.memcpy.p0.p0.i64(ptr %r85, ptr @.str.7, i64 %r81, i1 false)
  %r86 = getelementptr i8, ptr %r84, i64 %r82
  store i8 0, ptr %r86
  %r87 = load double, ptr %r70
  %r88 = call ptr @std.str.floatToStr(double %r87, ptr null)
  %r89 = call i64 @gs_strlen(ptr %r84)
  %r90 = call i64 @gs_strlen(ptr %r88)
  %r91 = add i64 %r89, %r90
  %r92 = add i64 %r91, 1
  %r93 = call ptr @gc_alloc_atomic_uninit(i64 %r92)
  call void @llvm.memcpy.p0.p0.i64(ptr %r93, ptr %r84, i64 %r89, i1 false)
  %r94 = getelementptr i8, ptr %r93, i64 %r89
  call void @llvm.memcpy.p0.p0.i64(ptr %r94, ptr %r88, i64 %r90, i1 false)
  %r95 = getelementptr i8, ptr %r93, i64 %r91
  store i8 0, ptr %r95
  %r96 = call i64 @gs_strlen(ptr %r93)
  %r97 = call i64 @gs_strlen(ptr @.str.3)
  %r98 = add i64 %r96, %r97
  %r99 = add i64 %r98, 1
  %r100 = call ptr @gc_alloc_atomic_uninit(i64 %r99)
  call void @llvm.memcpy.p0.p0.i64(ptr %r100, ptr %r93, i64 %r96, i1 false)
  %r101 = getelementptr i8, ptr %r100, i64 %r96
  call void @llvm.memcpy.p0.p0.i64(ptr %r101, ptr @.str.3, i64 %r97, i1 false)
  %r102 = getelementptr i8, ptr %r100, i64 %r98
  store i8 0, ptr %r102
  br label %sw.cont.1

sw.fail.5:
  call void @gs_match_fail()
  unreachable
}

define double @area(ptr %arg0, ptr %fvs) nounwind "wasm-export-name"="area" {
entry:
  %r1 = alloca ptr
  %r8 = alloca double
  %r17 = alloca double
  %r20 = alloca double
  %r27 = alloca double
  %r30 = alloca double
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  switch i32 %r4, label %sw.fail.5 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 i32 2, label %sw.arm.4 ]

sw.cont.1:
  %r35 = phi double [ %r13, %sw.arm.2 ], [ %r23, %sw.arm.3 ], [ %r34, %sw.arm.4 ]
  ret double %r35

sw.arm.2:
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  %r7 = load double, ptr %r6
  store double %r7, ptr %r8
  %r9 = call double @std.math.pi(ptr null)
  %r10 = load double, ptr %r8
  %r11 = fmul double %r9, %r10
  %r12 = load double, ptr %r8
  %r13 = fmul double %r11, %r12
  br label %sw.cont.1

sw.arm.3:
  %r14 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r15 = getelementptr inbounds { double, double }, ptr %r14, i32 0, i32 0
  %r16 = load double, ptr %r15
  store double %r16, ptr %r17
  %r18 = getelementptr inbounds { double, double }, ptr %r14, i32 0, i32 1
  %r19 = load double, ptr %r18
  store double %r19, ptr %r20
  %r21 = load double, ptr %r17
  %r22 = load double, ptr %r20
  %r23 = fmul double %r21, %r22
  br label %sw.cont.1

sw.arm.4:
  %r24 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r25 = getelementptr inbounds { double, double }, ptr %r24, i32 0, i32 0
  %r26 = load double, ptr %r25
  store double %r26, ptr %r27
  %r28 = getelementptr inbounds { double, double }, ptr %r24, i32 0, i32 1
  %r29 = load double, ptr %r28
  store double %r29, ptr %r30
  %r31 = load double, ptr %r27
  %r32 = fmul double 0x3FE0000000000000, %r31
  %r33 = load double, ptr %r30
  %r34 = fmul double %r32, %r33
  br label %sw.cont.1

sw.fail.5:
  call void @gs_match_fail()
  unreachable
}

define internal i32 @main.inner.closure..tmp12(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @__inst_Describe_Shape_describe(ptr %r2, ptr null)
  %r4 = call i64 @gs_strlen(ptr @.str.8)
  %r5 = call i64 @gs_strlen(ptr %r3)
  %r6 = add i64 %r4, %r5
  %r7 = add i64 %r6, 1
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 %r7)
  call void @llvm.memcpy.p0.p0.i64(ptr %r8, ptr @.str.8, i64 %r4, i1 false)
  %r9 = getelementptr i8, ptr %r8, i64 %r4
  call void @llvm.memcpy.p0.p0.i64(ptr %r9, ptr %r3, i64 %r5, i1 false)
  %r10 = getelementptr i8, ptr %r8, i64 %r6
  store i8 0, ptr %r10
  %r11 = call i64 @gs_strlen(ptr %r8)
  %r12 = call i64 @gs_strlen(ptr @.str.9)
  %r13 = add i64 %r11, %r12
  %r14 = add i64 %r13, 1
  %r15 = call ptr @gc_alloc_atomic_uninit(i64 %r14)
  call void @llvm.memcpy.p0.p0.i64(ptr %r15, ptr %r8, i64 %r11, i1 false)
  %r16 = getelementptr i8, ptr %r15, i64 %r11
  call void @llvm.memcpy.p0.p0.i64(ptr %r16, ptr @.str.9, i64 %r12, i1 false)
  %r17 = getelementptr i8, ptr %r15, i64 %r13
  store i8 0, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = call double @area(ptr %r18, ptr null)
  %r20 = call ptr @std.str.floatToStr(double %r19, ptr null)
  %r21 = call i64 @gs_strlen(ptr %r15)
  %r22 = call i64 @gs_strlen(ptr %r20)
  %r23 = add i64 %r21, %r22
  %r24 = add i64 %r23, 1
  %r25 = call ptr @gc_alloc_atomic_uninit(i64 %r24)
  call void @llvm.memcpy.p0.p0.i64(ptr %r25, ptr %r15, i64 %r21, i1 false)
  %r26 = getelementptr i8, ptr %r25, i64 %r21
  call void @llvm.memcpy.p0.p0.i64(ptr %r26, ptr %r20, i64 %r22, i1 false)
  %r27 = getelementptr i8, ptr %r25, i64 %r23
  store i8 0, ptr %r27
  call void @printLn(ptr %r25, ptr null)
  ret i32 0
}

define internal double @main.inner.closure..tmp45(double %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca ptr
  store double %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load double, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = call double @area(ptr %r4, ptr null)
  %r6 = fadd double %r3, %r5
  ret double %r6
}

define internal void @std.buf.bufClear({ ptr, ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r4 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  %r2 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi i8 [ 0, %match.test.3 ]
  ret void

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  store i32 0, ptr %r5
  br label %match.cont.1
}

define internal i32 @std.buf.bufLen({ ptr, ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r4 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  %r2 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r7 = phi i32 [ %r6, %match.test.3 ]
  ret i32 %r7

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = load i32, ptr %r5
  br label %match.cont.1
}

define internal { ptr, ptr, ptr } @std.buf.bufNew(ptr %fvs) nounwind {
entry:
  %r1 = tail call { ptr, ptr, ptr } @std.buf.bufWithCap(i32 32, ptr null)
  ret { ptr, ptr, ptr } %r1
}

define internal void @std.buf.bufPushBuf({ ptr, ptr, ptr } %arg0, { ptr, ptr, ptr } %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca { ptr, ptr, ptr }
  %r5 = alloca ptr
  %r7 = alloca ptr
  %r10 = alloca i32
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r22 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store { ptr, ptr, ptr } %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r2
  br label %match.test.3

match.cont.1:
  %r40 = phi i8 [ %r39, %if.cont.6 ]
  ret void

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r4 = extractvalue { ptr, ptr, ptr } %r3, 0
  store ptr %r4, ptr %r5
  %r6 = extractvalue { ptr, ptr, ptr } %r3, 1
  store ptr %r6, ptr %r7
  %r8 = load ptr, ptr %r7
  %r9 = load i32, ptr %r8
  store i32 %r9, ptr %r10
  %r11 = load i32, ptr %r10
  %r12 = icmp sgt i32 %r11, 0
  br i1 %r12, label %if.then.4, label %if.else.5

if.then.4:
  %r13 = load { ptr, ptr, ptr }, ptr %r1
  %r14 = load i32, ptr %r10
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r13, i32 %r14, ptr null)
  %r15 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.9

if.else.5:
  br label %if.cont.6

if.cont.6:
  %r39 = phi i8 [ %r38, %match.cont.7 ], [ 0, %if.else.5 ]
  br label %match.cont.1

match.cont.7:
  %r38 = phi i8 [ 0, %match.test.9 ]
  br label %if.cont.6

match.fail.8:
  call void @gs_match_fail()
  unreachable

match.test.9:
  %r16 = extractvalue { ptr, ptr, ptr } %r15, 0
  store ptr %r16, ptr %r17
  %r18 = extractvalue { ptr, ptr, ptr } %r15, 1
  store ptr %r18, ptr %r19
  %r20 = load ptr, ptr %r19
  %r21 = load i32, ptr %r20
  store i32 %r21, ptr %r22
  %r23 = load ptr, ptr %r17
  %r24 = load ptr, ptr %r23
  %r25 = load i32, ptr %r22
  %r26 = load ptr, ptr %r5
  %r27 = load ptr, ptr %r26
  %r28 = load i32, ptr %r10
  %r29 = sext i32 %r25 to i64
  %r30 = sext i32 0 to i64
  %r31 = sext i32 %r28 to i64
  %r32 = getelementptr i8, ptr %r24, i64 %r29
  %r33 = getelementptr i8, ptr %r27, i64 %r30
  call void @llvm.memmove.p0.p0.i64(ptr %r32, ptr %r33, i64 %r31, i1 false)
  %r34 = load ptr, ptr %r19
  %r35 = load i32, ptr %r22
  %r36 = load i32, ptr %r10
  %r37 = add i32 %r35, %r36
  store i32 %r37, ptr %r34
  br label %match.cont.7
}

define internal void @std.buf.bufPushByte({ ptr, ptr, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i32
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r11 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r3, i32 1, ptr null)
  %r4 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r22 = phi i8 [ 0, %match.test.3 ]
  ret void

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r5 = extractvalue { ptr, ptr, ptr } %r4, 0
  store ptr %r5, ptr %r6
  %r7 = extractvalue { ptr, ptr, ptr } %r4, 1
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = load i32, ptr %r9
  store i32 %r10, ptr %r11
  %r12 = load ptr, ptr %r6
  %r13 = load ptr, ptr %r12
  %r14 = load i32, ptr %r11
  %r15 = load i32, ptr %r2
  %r16 = sext i32 %r14 to i64
  %r17 = trunc i32 %r15 to i8
  %r18 = getelementptr i8, ptr %r13, i64 %r16
  store i8 %r17, ptr %r18
  %r19 = load ptr, ptr %r8
  %r20 = load i32, ptr %r11
  %r21 = add i32 %r20, 1
  store i32 %r21, ptr %r19
  br label %match.cont.1
}

define internal void @std.buf.bufPushChar({ ptr, ptr, ptr } %arg0, i8 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i8
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i8 %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r1
  %r4 = load i8, ptr %r2
  %r5 = zext i8 %r4 to i32
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r3, i32 %r5, ptr null)
  ret void
}

define internal void @std.buf.bufPushInt({ ptr, ptr, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i32
  %r17 = alloca i32
  %r18 = alloca ptr
  %r21 = alloca ptr
  %r22 = alloca i32
  %r23 = alloca ptr
  %r29 = alloca i32
  %r32 = alloca i32
  %r59 = alloca i32
  %r64 = alloca ptr
  %r66 = alloca ptr
  %r69 = alloca ptr
  %r73 = alloca ptr
  %r76 = alloca i32
  %r77 = alloca ptr
  %r83 = alloca i32
  %r86 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load i32, ptr %r2
  %r4 = icmp eq i32 %r3, 0
  br i1 %r4, label %if.then.1, label %if.else.2

if.then.1:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r5, i32 48, ptr null)
  br label %if.cont.3

if.else.2:
  %r6 = load i32, ptr %r2
  %r7 = sub i32 -2147483647, 1
  %r8 = icmp eq i32 %r6, %r7
  br i1 %r8, label %if.then.4, label %if.else.5

if.cont.3:
  %r109 = phi i8 [ 0, %if.then.1 ], [ %r108, %if.cont.6 ]
  ret void

if.then.4:
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r9, ptr @.str.10, ptr null)
  br label %if.cont.6

if.else.5:
  %r10 = load i32, ptr %r2
  %r11 = icmp slt i32 %r10, 0
  br i1 %r11, label %if.then.7, label %if.else.8

if.cont.6:
  %r108 = phi i8 [ 0, %if.then.4 ], [ %r107, %match.cont.23 ]
  br label %if.cont.3

if.then.7:
  %r12 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r12, i32 45, ptr null)
  %r13 = load i32, ptr %r2
  %r14 = sub i32 0, %r13
  br label %if.cont.9

if.else.8:
  %r15 = load i32, ptr %r2
  br label %if.cont.9

if.cont.9:
  %r16 = phi i32 [ %r14, %if.then.7 ], [ %r15, %if.else.8 ]
  store i32 %r16, ptr %r17
  store ptr %r17, ptr %r18
  %r19 = sext i32 12 to i64
  %r20 = call ptr @gc_alloc_atomic_uninit(i64 %r19)
  store ptr %r20, ptr %r21
  store i32 0, ptr %r22
  store ptr %r22, ptr %r23
  br label %while.cond.10

while.cond.10:
  %r24 = load ptr, ptr %r18
  %r25 = load i32, ptr %r24
  %r26 = icmp sgt i32 %r25, 0
  br i1 %r26, label %while.body.11, label %while.end.12

while.body.11:
  %r27 = load ptr, ptr %r18
  %r28 = load i32, ptr %r27
  store i32 %r28, ptr %r29
  %r30 = load ptr, ptr %r23
  %r31 = load i32, ptr %r30
  store i32 %r31, ptr %r32
  %r33 = load ptr, ptr %r21
  %r34 = load i32, ptr %r32
  %r35 = load i32, ptr %r29
  %r36 = icmp eq i32 10, 0
  br i1 %r36, label %rem.zero.13, label %rem.nonzero.14

while.end.12:
  %r57 = load ptr, ptr %r23
  %r58 = load i32, ptr %r57
  store i32 %r58, ptr %r59
  %r60 = load { ptr, ptr, ptr }, ptr %r1
  %r61 = load i32, ptr %r59
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r60, i32 %r61, ptr null)
  %r62 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.25

rem.zero.13:
  call void @gs_div_zero_fail()
  unreachable

rem.nonzero.14:
  %r37 = icmp eq i32 %r35, -2147483648
  %r38 = icmp eq i32 10, -1
  %r39 = and i1 %r37, %r38
  br i1 %r39, label %rem.ov.15, label %rem.normal.16

rem.ov.15:
  br label %rem.done.17

rem.normal.16:
  %r40 = srem i32 %r35, 10
  br label %rem.done.17

rem.done.17:
  %r41 = phi i32 [ 0, %rem.ov.15 ], [ %r40, %rem.normal.16 ]
  %r42 = add i32 48, %r41
  %r43 = sext i32 %r34 to i64
  %r44 = trunc i32 %r42 to i8
  %r45 = getelementptr i8, ptr %r33, i64 %r43
  store i8 %r44, ptr %r45
  %r46 = load ptr, ptr %r23
  %r47 = load i32, ptr %r32
  %r48 = add i32 %r47, 1
  store i32 %r48, ptr %r46
  %r49 = load ptr, ptr %r18
  %r50 = load i32, ptr %r29
  %r51 = icmp eq i32 10, 0
  br i1 %r51, label %div.zero.18, label %div.nonzero.19

div.zero.18:
  call void @gs_div_zero_fail()
  unreachable

div.nonzero.19:
  %r52 = icmp eq i32 %r50, -2147483648
  %r53 = icmp eq i32 10, -1
  %r54 = and i1 %r52, %r53
  br i1 %r54, label %div.ov.20, label %div.normal.21

div.ov.20:
  br label %div.done.22

div.normal.21:
  %r55 = sdiv i32 %r50, 10
  br label %div.done.22

div.done.22:
  %r56 = phi i32 [ -2147483648, %div.ov.20 ], [ %r55, %div.normal.21 ]
  store i32 %r56, ptr %r49
  br label %while.cond.10

match.cont.23:
  %r107 = phi i8 [ 0, %while.end.28 ]
  br label %if.cont.6

match.fail.24:
  call void @gs_match_fail()
  unreachable

match.test.25:
  %r63 = extractvalue { ptr, ptr, ptr } %r62, 0
  store ptr %r63, ptr %r64
  %r65 = extractvalue { ptr, ptr, ptr } %r62, 1
  store ptr %r65, ptr %r66
  %r67 = load ptr, ptr %r64
  %r68 = load ptr, ptr %r67
  store ptr %r68, ptr %r69
  %r70 = load ptr, ptr %r66
  %r71 = load i32, ptr %r70
  %r72 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 %r71, ptr %r72
  store ptr %r72, ptr %r73
  %r74 = load i32, ptr %r59
  %r75 = sub i32 %r74, 1
  store i32 %r75, ptr %r76
  store ptr %r76, ptr %r77
  br label %while.cond.26

while.cond.26:
  %r78 = load ptr, ptr %r77
  %r79 = load i32, ptr %r78
  %r80 = icmp sge i32 %r79, 0
  br i1 %r80, label %while.body.27, label %while.end.28

while.body.27:
  %r81 = load ptr, ptr %r77
  %r82 = load i32, ptr %r81
  store i32 %r82, ptr %r83
  %r84 = load ptr, ptr %r73
  %r85 = load i32, ptr %r84
  store i32 %r85, ptr %r86
  %r87 = load ptr, ptr %r69
  %r88 = load i32, ptr %r86
  %r89 = load ptr, ptr %r21
  %r90 = load i32, ptr %r83
  %r91 = sext i32 %r90 to i64
  %r92 = getelementptr i8, ptr %r89, i64 %r91
  %r93 = load i8, ptr %r92
  %r94 = zext i8 %r93 to i32
  %r95 = sext i32 %r88 to i64
  %r96 = trunc i32 %r94 to i8
  %r97 = getelementptr i8, ptr %r87, i64 %r95
  store i8 %r96, ptr %r97
  %r98 = load ptr, ptr %r73
  %r99 = load i32, ptr %r86
  %r100 = add i32 %r99, 1
  store i32 %r100, ptr %r98
  %r101 = load ptr, ptr %r77
  %r102 = load i32, ptr %r83
  %r103 = sub i32 %r102, 1
  store i32 %r103, ptr %r101
  br label %while.cond.26

while.end.28:
  %r104 = load ptr, ptr %r66
  %r105 = load ptr, ptr %r73
  %r106 = load i32, ptr %r105
  store i32 %r106, ptr %r104
  br label %match.cont.23
}

define internal void @std.buf.bufPushLine({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r1
  %r4 = load ptr, ptr %r2
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r3, ptr %r4, ptr null)
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r5, i32 10, ptr null)
  ret void
}

define internal void @std.buf.bufPushPtr({ ptr, ptr, ptr } %arg0, ptr %arg1, i32 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r3 = alloca i32
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  store i32 %arg2, ptr %r3
  %r4 = load i32, ptr %r3
  %r5 = icmp sgt i32 %r4, 0
  br i1 %r5, label %if.then.1, label %if.else.2

if.then.1:
  %r6 = load { ptr, ptr, ptr }, ptr %r1
  %r7 = load i32, ptr %r3
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r6, i32 %r7, ptr null)
  %r8 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.6

if.else.2:
  br label %if.cont.3

if.cont.3:
  %r31 = phi i8 [ %r30, %match.cont.4 ], [ 0, %if.else.2 ]
  ret void

match.cont.4:
  %r30 = phi i8 [ 0, %match.test.6 ]
  br label %if.cont.3

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r9 = extractvalue { ptr, ptr, ptr } %r8, 0
  store ptr %r9, ptr %r10
  %r11 = extractvalue { ptr, ptr, ptr } %r8, 1
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r12
  %r14 = load i32, ptr %r13
  store i32 %r14, ptr %r15
  %r16 = load ptr, ptr %r10
  %r17 = load ptr, ptr %r16
  %r18 = load i32, ptr %r15
  %r19 = load ptr, ptr %r2
  %r20 = load i32, ptr %r3
  %r21 = sext i32 %r18 to i64
  %r22 = sext i32 0 to i64
  %r23 = sext i32 %r20 to i64
  %r24 = getelementptr i8, ptr %r17, i64 %r21
  %r25 = getelementptr i8, ptr %r19, i64 %r22
  call void @llvm.memmove.p0.p0.i64(ptr %r24, ptr %r25, i64 %r23, i1 false)
  %r26 = load ptr, ptr %r12
  %r27 = load i32, ptr %r15
  %r28 = load i32, ptr %r3
  %r29 = add i32 %r27, %r28
  store i32 %r29, ptr %r26
  br label %match.cont.4
}

define internal void @std.buf.bufPushStr({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r6 = alloca i32
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r18 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call i64 @gs_strlen(ptr %r3)
  %r5 = trunc i64 %r4 to i32
  store i32 %r5, ptr %r6
  %r7 = load i32, ptr %r6
  %r8 = icmp sgt i32 %r7, 0
  br i1 %r8, label %if.then.1, label %if.else.2

if.then.1:
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  %r10 = load i32, ptr %r6
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r9, i32 %r10, ptr null)
  %r11 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.6

if.else.2:
  br label %if.cont.3

if.cont.3:
  %r32 = phi i8 [ %r31, %match.cont.4 ], [ 0, %if.else.2 ]
  ret void

match.cont.4:
  %r31 = phi i8 [ 0, %match.test.6 ]
  br label %if.cont.3

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r12 = extractvalue { ptr, ptr, ptr } %r11, 0
  store ptr %r12, ptr %r13
  %r14 = extractvalue { ptr, ptr, ptr } %r11, 1
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load i32, ptr %r16
  store i32 %r17, ptr %r18
  %r19 = load ptr, ptr %r13
  %r20 = load ptr, ptr %r19
  %r21 = load i32, ptr %r18
  %r22 = load ptr, ptr %r2
  %r23 = load i32, ptr %r6
  %r24 = sext i32 %r21 to i64
  %r25 = sext i32 %r23 to i64
  %r26 = getelementptr i8, ptr %r20, i64 %r24
  call void @llvm.memcpy.p0.p0.i64(ptr %r26, ptr %r22, i64 %r25, i1 false)
  %r27 = load ptr, ptr %r15
  %r28 = load i32, ptr %r18
  %r29 = load i32, ptr %r6
  %r30 = add i32 %r28, %r29
  store i32 %r30, ptr %r27
  br label %match.cont.4
}

define internal ptr @std.buf.bufToString({ ptr, ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r4 = alloca ptr
  %r6 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  %r2 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r15 = phi ptr [ %r13, %match.test.3 ]
  ret ptr %r15

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 0
  store ptr %r3, ptr %r4
  %r5 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
  %r8 = load ptr, ptr %r7
  %r9 = load ptr, ptr %r6
  %r10 = load i32, ptr %r9
  %r11 = sext i32 %r10 to i64
  %r12 = add i64 %r11, 1
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 %r12)
  call void @llvm.memcpy.p0.p0.i64(ptr %r13, ptr %r8, i64 %r11, i1 false)
  %r14 = getelementptr i8, ptr %r13, i64 %r11
  store i8 0, ptr %r14
  br label %match.cont.1
}

define internal { ptr, ptr, ptr } @std.buf.bufWithCap(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  %r6 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp slt i32 %r2, 32
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r4 = load i32, ptr %r1
  br label %if.cont.3

if.cont.3:
  %r5 = phi i32 [ 32, %if.then.1 ], [ %r4, %if.else.2 ]
  store i32 %r5, ptr %r6
  %r7 = load i32, ptr %r6
  %r8 = sext i32 %r7 to i64
  %r9 = call ptr @gc_alloc_atomic_uninit(i64 %r8)
  %r10 = call ptr @gc_alloc(i64 8)
  store ptr %r9, ptr %r10
  %r11 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r11
  %r12 = load i32, ptr %r6
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 %r12, ptr %r13
  %r14 = insertvalue { ptr, ptr, ptr } undef, ptr %r10, 0
  %r15 = insertvalue { ptr, ptr, ptr } %r14, ptr %r11, 1
  %r16 = insertvalue { ptr, ptr, ptr } %r15, ptr %r13, 2
  ret { ptr, ptr, ptr } %r16
}

define internal void @std.buf.ensureExtra({ ptr, ptr, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i32
  %r5 = alloca ptr
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r12 = alloca i32
  %r15 = alloca i32
  %r26 = alloca i32
  %r27 = alloca ptr
  %r40 = alloca i32
  %r44 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r62 = phi i8 [ %r61, %if.cont.6 ]
  ret void

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r4 = extractvalue { ptr, ptr, ptr } %r3, 0
  store ptr %r4, ptr %r5
  %r6 = extractvalue { ptr, ptr, ptr } %r3, 1
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, ptr, ptr } %r3, 2
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r7
  %r11 = load i32, ptr %r10
  store i32 %r11, ptr %r12
  %r13 = load ptr, ptr %r9
  %r14 = load i32, ptr %r13
  store i32 %r14, ptr %r15
  %r16 = load i32, ptr %r12
  %r17 = load i32, ptr %r2
  %r18 = add i32 %r16, %r17
  %r19 = load i32, ptr %r15
  %r20 = icmp sgt i32 %r18, %r19
  br i1 %r20, label %if.then.4, label %if.else.5

if.then.4:
  %r21 = load i32, ptr %r15
  %r22 = icmp slt i32 %r21, 32
  br i1 %r22, label %if.then.7, label %if.else.8

if.else.5:
  br label %if.cont.6

if.cont.6:
  %r61 = phi i8 [ 0, %if.cont.15 ], [ 0, %if.else.5 ]
  br label %match.cont.1

if.then.7:
  br label %if.cont.9

if.else.8:
  %r23 = load i32, ptr %r15
  %r24 = mul i32 %r23, 2
  br label %if.cont.9

if.cont.9:
  %r25 = phi i32 [ 32, %if.then.7 ], [ %r24, %if.else.8 ]
  store i32 %r25, ptr %r26
  store ptr %r26, ptr %r27
  br label %while.cond.10

while.cond.10:
  %r28 = load ptr, ptr %r27
  %r29 = load i32, ptr %r28
  %r30 = load i32, ptr %r12
  %r31 = load i32, ptr %r2
  %r32 = add i32 %r30, %r31
  %r33 = icmp slt i32 %r29, %r32
  br i1 %r33, label %while.body.11, label %while.end.12

while.body.11:
  %r34 = load ptr, ptr %r27
  %r35 = load ptr, ptr %r27
  %r36 = load i32, ptr %r35
  %r37 = mul i32 %r36, 2
  store i32 %r37, ptr %r34
  br label %while.cond.10

while.end.12:
  %r38 = load ptr, ptr %r27
  %r39 = load i32, ptr %r38
  store i32 %r39, ptr %r40
  %r41 = load i32, ptr %r40
  %r42 = sext i32 %r41 to i64
  %r43 = call ptr @gc_alloc_atomic_uninit(i64 %r42)
  store ptr %r43, ptr %r44
  %r45 = load i32, ptr %r12
  %r46 = icmp sgt i32 %r45, 0
  br i1 %r46, label %if.then.13, label %if.else.14

if.then.13:
  %r47 = load ptr, ptr %r44
  %r48 = load ptr, ptr %r5
  %r49 = load ptr, ptr %r48
  %r50 = load i32, ptr %r12
  %r51 = sext i32 0 to i64
  %r52 = sext i32 0 to i64
  %r53 = sext i32 %r50 to i64
  %r54 = getelementptr i8, ptr %r47, i64 %r51
  %r55 = getelementptr i8, ptr %r49, i64 %r52
  call void @llvm.memmove.p0.p0.i64(ptr %r54, ptr %r55, i64 %r53, i1 false)
  br label %if.cont.15

if.else.14:
  br label %if.cont.15

if.cont.15:
  %r56 = phi i8 [ 0, %if.then.13 ], [ 0, %if.else.14 ]
  %r57 = load ptr, ptr %r5
  %r58 = load ptr, ptr %r44
  store ptr %r58, ptr %r57
  %r59 = load ptr, ptr %r9
  %r60 = load i32, ptr %r40
  store i32 %r60, ptr %r59
  br label %if.cont.6
}

define internal i1 @std.char.isAlpha(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i32
  %r4 = tail call i1 @std.char.isAlphaByte(i32 %r3, ptr null)
  ret i1 %r4
}

define internal i1 @std.char.isAlphaByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = call i1 @std.char.isUpperByte(i32 %r2, ptr null)
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = call i1 @std.char.isLowerByte(i32 %r4, ptr null)
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isAlphaNumByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = call i1 @std.char.isAlphaByte(i32 %r2, ptr null)
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = call i1 @std.char.isDigitByte(i32 %r4, ptr null)
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isDigit(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i32
  %r4 = tail call i1 @std.char.isDigitByte(i32 %r3, ptr null)
  ret i1 %r4
}

define internal i1 @std.char.isDigitByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp sge i32 %r2, 48
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp sle i32 %r4, 57
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isIdentContByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = call i1 @std.char.isAlphaNumByte(i32 %r2, ptr null)
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp eq i32 %r4, 95
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isIdentStartByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = call i1 @std.char.isAlphaByte(i32 %r2, ptr null)
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp eq i32 %r4, 95
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isLowerByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp sge i32 %r2, 97
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp sle i32 %r4, 122
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isSpace(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i32
  %r4 = tail call i1 @std.char.isSpaceByte(i32 %r3, ptr null)
  ret i1 %r4
}

define internal i1 @std.char.isSpaceByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp eq i32 %r2, 32
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp eq i32 %r4, 9
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i32, ptr %r1
  %r8 = icmp eq i32 %r7, 10
  br label %or.end.4

or.end.4:
  %r9 = phi i1 [ true, %or.end.2 ], [ %r8, %or.rhs.3 ]
  br i1 %r9, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r10 = load i32, ptr %r1
  %r11 = icmp eq i32 %r10, 13
  br label %or.end.6

or.end.6:
  %r12 = phi i1 [ true, %or.end.4 ], [ %r11, %or.rhs.5 ]
  ret i1 %r12
}

define internal i1 @std.char.isUpperByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp sge i32 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i32, ptr %r1
  %r5 = icmp sle i32 %r4, 90
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  ret i1 %r6
}

define internal double @std.list.listFold_Shape_Float(ptr %arg0, double %arg1, ptr %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca double
  %r3 = alloca ptr
  %r11 = alloca ptr
  %r14 = alloca ptr
  store ptr %arg0, ptr %r1
  store double %arg1, ptr %r2
  store ptr %arg2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds { i32, [2 x i32] }, ptr %r4, i32 0, i32 0
  %r6 = load i32, ptr %r5
  switch i32 %r6, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r25 = phi double [ %r7, %sw.arm.2 ], [ %r24, %sw.arm.3 ]
  ret double %r25

sw.arm.2:
  %r7 = load double, ptr %r2
  br label %sw.cont.1

sw.arm.3:
  %r8 = getelementptr inbounds { i32, [2 x i32] }, ptr %r4, i32 0, i32 1
  %r9 = getelementptr inbounds { ptr, ptr }, ptr %r8, i32 0, i32 0
  %r10 = load ptr, ptr %r9
  store ptr %r10, ptr %r11
  %r12 = getelementptr inbounds { ptr, ptr }, ptr %r8, i32 0, i32 1
  %r13 = load ptr, ptr %r12
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = load ptr, ptr %r3
  %r17 = load double, ptr %r2
  %r18 = load ptr, ptr %r11
  %r19 = getelementptr inbounds { ptr, i32, {} }, ptr %r16, i32 0, i32 2
  %r20 = getelementptr inbounds { ptr, i32, {} }, ptr %r16, i32 0, i32 0
  %r21 = load ptr, ptr %r20
  %r22 = call double %r21(double %r17, ptr %r18, ptr %r19)
  %r23 = load ptr, ptr %r3
  %r24 = tail call double @std.list.listFold_Shape_Float(ptr %r15, double %r22, ptr %r23, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @std.list.listMap_Shape_Int(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = tail call ptr @std.list.mapLoop_Shape_Int(ptr %r3, ptr %r4, ptr @.adt.tag.0, ptr null)
  ret ptr %r5
}

define internal ptr @std.list.listRev_Int(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = tail call ptr @std.list.revLoop_Int(ptr %r2, ptr @.adt.tag.0, ptr null)
  ret ptr %r3
}

define internal ptr @std.list.listRev_String(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = tail call ptr @std.list.revLoop_String(ptr %r2, ptr @.adt.tag.0, ptr null)
  ret ptr %r3
}

define internal ptr @std.list.mapLoop_Shape_Int(ptr %arg0, ptr %arg1, ptr %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  store ptr %arg2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds { i32, [2 x i32] }, ptr %r4, i32 0, i32 0
  %r6 = load i32, ptr %r5
  switch i32 %r6, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r31 = phi ptr [ %r8, %sw.arm.2 ], [ %r30, %sw.arm.3 ]
  ret ptr %r31

sw.arm.2:
  %r7 = load ptr, ptr %r3
  %r8 = tail call ptr @std.list.listRev_Int(ptr %r7, ptr null)
  br label %sw.cont.1

sw.arm.3:
  %r9 = getelementptr inbounds { i32, [2 x i32] }, ptr %r4, i32 0, i32 1
  %r10 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 0
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r13 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 1
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = load ptr, ptr %r2
  %r19 = load ptr, ptr %r12
  %r20 = getelementptr inbounds { ptr, i32, {} }, ptr %r18, i32 0, i32 2
  %r21 = getelementptr inbounds { ptr, i32, {} }, ptr %r18, i32 0, i32 0
  %r22 = load ptr, ptr %r21
  %r23 = call i32 %r22(ptr %r19, ptr %r20)
  %r24 = load ptr, ptr %r3
  %r25 = call ptr @gc_alloc(i64 12)
  %r26 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 0
  store i32 1, ptr %r26
  %r27 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 1
  %r28 = getelementptr inbounds { i32, ptr }, ptr %r27, i32 0, i32 0
  store i32 %r23, ptr %r28
  %r29 = getelementptr inbounds { i32, ptr }, ptr %r27, i32 0, i32 1
  store ptr %r24, ptr %r29
  %r30 = tail call ptr @std.list.mapLoop_Shape_Int(ptr %r16, ptr %r17, ptr %r25, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @std.list.revLoop_Int(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca i32
  %r13 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 0
  %r5 = load i32, ptr %r4
  switch i32 %r5, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r23 = phi ptr [ %r6, %sw.arm.2 ], [ %r22, %sw.arm.3 ]
  ret ptr %r23

sw.arm.2:
  %r6 = load ptr, ptr %r2
  br label %sw.cont.1

sw.arm.3:
  %r7 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 1
  %r8 = getelementptr inbounds { i32, ptr }, ptr %r7, i32 0, i32 0
  %r9 = load i32, ptr %r8
  store i32 %r9, ptr %r10
  %r11 = getelementptr inbounds { i32, ptr }, ptr %r7, i32 0, i32 1
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = load i32, ptr %r10
  %r16 = load ptr, ptr %r2
  %r17 = call ptr @gc_alloc(i64 12)
  %r18 = getelementptr inbounds { i32, [2 x i32] }, ptr %r17, i32 0, i32 0
  store i32 1, ptr %r18
  %r19 = getelementptr inbounds { i32, [2 x i32] }, ptr %r17, i32 0, i32 1
  %r20 = getelementptr inbounds { i32, ptr }, ptr %r19, i32 0, i32 0
  store i32 %r15, ptr %r20
  %r21 = getelementptr inbounds { i32, ptr }, ptr %r19, i32 0, i32 1
  store ptr %r16, ptr %r21
  %r22 = tail call ptr @std.list.revLoop_Int(ptr %r14, ptr %r17, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @std.list.revLoop_String(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca ptr
  %r13 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 0
  %r5 = load i32, ptr %r4
  switch i32 %r5, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r23 = phi ptr [ %r6, %sw.arm.2 ], [ %r22, %sw.arm.3 ]
  ret ptr %r23

sw.arm.2:
  %r6 = load ptr, ptr %r2
  br label %sw.cont.1

sw.arm.3:
  %r7 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 1
  %r8 = getelementptr inbounds { ptr, ptr }, ptr %r7, i32 0, i32 0
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = getelementptr inbounds { ptr, ptr }, ptr %r7, i32 0, i32 1
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = load ptr, ptr %r10
  %r16 = load ptr, ptr %r2
  %r17 = call ptr @gc_alloc(i64 12)
  %r18 = getelementptr inbounds { i32, [2 x i32] }, ptr %r17, i32 0, i32 0
  store i32 1, ptr %r18
  %r19 = getelementptr inbounds { i32, [2 x i32] }, ptr %r17, i32 0, i32 1
  %r20 = getelementptr inbounds { ptr, ptr }, ptr %r19, i32 0, i32 0
  store ptr %r15, ptr %r20
  %r21 = getelementptr inbounds { ptr, ptr }, ptr %r19, i32 0, i32 1
  store ptr %r16, ptr %r21
  %r22 = tail call ptr @std.list.revLoop_String(ptr %r14, ptr %r17, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
}

define internal double @std.math.abs(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.fabs.f64(double %r2)
  ret double %r3
}

define internal float @std.math.absF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.fabs.f32(float %r2)
  ret float %r3
}

define internal double @std.math.ceil(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.ceil.f64(double %r2)
  ret double %r3
}

define internal float @std.math.ceilF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.ceil.f32(float %r2)
  ret float %r3
}

define internal double @std.math.cos(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.cos.f64(double %r2)
  ret double %r3
}

define internal float @std.math.cosF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.cos.f32(float %r2)
  ret float %r3
}

define internal double @std.math.e(ptr %fvs) nounwind {
entry:
  ret double 0x4005BF0A8B145769
}

define internal double @std.math.exp(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.exp.f64(double %r2)
  ret double %r3
}

define internal float @std.math.expF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.exp.f32(float %r2)
  ret float %r3
}

define internal double @std.math.floor(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.floor.f64(double %r2)
  ret double %r3
}

define internal float @std.math.floorF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.floor.f32(float %r2)
  ret float %r3
}

define internal double @std.math.fma(double %arg0, double %arg1, double %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca double
  %r3 = alloca double
  store double %arg0, ptr %r1
  store double %arg1, ptr %r2
  store double %arg2, ptr %r3
  %r4 = load double, ptr %r1
  %r5 = load double, ptr %r2
  %r6 = load double, ptr %r3
  %r7 = call double @llvm.fma.f64(double %r4, double %r5, double %r6)
  ret double %r7
}

define internal float @std.math.fmaF32(float %arg0, float %arg1, float %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  %r2 = alloca float
  %r3 = alloca float
  store float %arg0, ptr %r1
  store float %arg1, ptr %r2
  store float %arg2, ptr %r3
  %r4 = load float, ptr %r1
  %r5 = load float, ptr %r2
  %r6 = load float, ptr %r3
  %r7 = call float @llvm.fma.f32(float %r4, float %r5, float %r6)
  ret float %r7
}

define internal double @std.math.log(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.log.f64(double %r2)
  ret double %r3
}

define internal float @std.math.logF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.log.f32(float %r2)
  ret float %r3
}

define internal double @std.math.pi(ptr %fvs) nounwind {
entry:
  ret double 0x400921FB54442D18
}

define internal double @std.math.pow(double %arg0, double %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca double
  store double %arg0, ptr %r1
  store double %arg1, ptr %r2
  %r3 = load double, ptr %r1
  %r4 = load double, ptr %r2
  %r5 = call double @llvm.pow.f64(double %r3, double %r4)
  ret double %r5
}

define internal float @std.math.powF32(float %arg0, float %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  %r2 = alloca float
  store float %arg0, ptr %r1
  store float %arg1, ptr %r2
  %r3 = load float, ptr %r1
  %r4 = load float, ptr %r2
  %r5 = call float @llvm.pow.f32(float %r3, float %r4)
  ret float %r5
}

define internal double @std.math.sin(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.sin.f64(double %r2)
  ret double %r3
}

define internal float @std.math.sinF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.sin.f32(float %r2)
  ret float %r3
}

define internal double @std.math.sqrt(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @llvm.sqrt.f64(double %r2)
  ret double %r3
}

define internal float @std.math.sqrtF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @llvm.sqrt.f32(float %r2)
  ret float %r3
}

define internal double @std.math.tanh(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @tanh(double %r2)
  ret double %r3
}

define internal float @std.math.tanhF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @tanhf(float %r2)
  ret float %r3
}

define internal ptr @std.str.boolToStr(i1 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i1
  store i1 %arg0, ptr %r1
  %r2 = load i1, ptr %r1
  br i1 %r2, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  br label %if.cont.3

if.cont.3:
  %r3 = phi ptr [ @.str.11, %if.then.1 ], [ @.str.12, %if.else.2 ]
  ret ptr %r3
}

define internal ptr @std.str.floatToHex16(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = bitcast double %r2 to i64
  %r4 = tail call ptr @std.str.i64ToHex16(i64 %r3, ptr null)
  ret ptr %r4
}

define internal ptr @std.str.floatToStr(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r4 = alloca i64
  %r9 = alloca i64
  %r16 = alloca i64
  %r33 = alloca { ptr, ptr, ptr }
  %r36 = alloca ptr
  %r50 = alloca double
  %r53 = alloca i32
  %r61 = alloca double
  %r62 = alloca ptr
  %r64 = alloca ptr
  %r71 = alloca i64
  %r76 = alloca ptr
  %r83 = alloca double
  %r86 = alloca i32
  %r94 = alloca i32
  %r115 = alloca ptr
  %r136 = alloca ptr
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = bitcast double %r2 to i64
  store i64 %r3, ptr %r4
  %r5 = sext i32 2047 to i64
  %r6 = and i32 52, 63
  %r7 = zext i32 %r6 to i64
  %r8 = shl i64 %r5, %r7
  store i64 %r8, ptr %r9
  %r10 = sext i32 1 to i64
  %r11 = and i32 52, 63
  %r12 = zext i32 %r11 to i64
  %r13 = shl i64 %r10, %r12
  %r14 = sext i32 1 to i64
  %r15 = sub i64 %r13, %r14
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r4
  %r18 = load i64, ptr %r9
  %r19 = and i64 %r17, %r18
  %r20 = load i64, ptr %r9
  %r21 = icmp eq i64 %r19, %r20
  br i1 %r21, label %if.then.1, label %if.else.2

if.then.1:
  %r22 = load i64, ptr %r4
  %r23 = load i64, ptr %r16
  %r24 = and i64 %r22, %r23
  %r25 = sext i32 0 to i64
  %r26 = icmp ne i64 %r24, %r25
  br i1 %r26, label %if.then.4, label %if.else.5

if.else.2:
  %r32 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r32, ptr %r33
  %r34 = load double, ptr %r1
  %r35 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store double %r34, ptr %r35
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = load double, ptr %r37
  %r39 = bitcast double %r38 to i64
  %r40 = sext i32 0 to i64
  %r41 = icmp slt i64 %r39, %r40
  br i1 %r41, label %if.then.10, label %if.else.11

if.cont.3:
  %r160 = phi ptr [ %r31, %if.cont.6 ], [ %r159, %while.end.38 ]
  ret ptr %r160

if.then.4:
  br label %if.cont.6

if.else.5:
  %r27 = load i64, ptr %r4
  %r28 = sext i32 0 to i64
  %r29 = icmp slt i64 %r27, %r28
  br i1 %r29, label %if.then.7, label %if.else.8

if.cont.6:
  %r31 = phi ptr [ @.str.13, %if.then.4 ], [ %r30, %if.cont.9 ]
  br label %if.cont.3

if.then.7:
  br label %if.cont.9

if.else.8:
  br label %if.cont.9

if.cont.9:
  %r30 = phi ptr [ @.str.14, %if.then.7 ], [ @.str.15, %if.else.8 ]
  br label %if.cont.6

if.then.10:
  %r42 = load { ptr, ptr, ptr }, ptr %r33
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r42, i32 45, ptr null)
  %r43 = load ptr, ptr %r36
  %r44 = load ptr, ptr %r36
  %r45 = load double, ptr %r44
  %r46 = fneg double %r45
  store double %r46, ptr %r43
  br label %if.cont.12

if.else.11:
  br label %if.cont.12

if.cont.12:
  %r47 = phi i8 [ 0, %if.then.10 ], [ 0, %if.else.11 ]
  %r48 = load ptr, ptr %r36
  %r49 = load double, ptr %r48
  store double %r49, ptr %r50
  %r51 = load double, ptr %r50
  %r52 = fptosi double %r51 to i32
  store i32 %r52, ptr %r53
  %r54 = load { ptr, ptr, ptr }, ptr %r33
  %r55 = load i32, ptr %r53
  call void @std.buf.bufPushInt({ ptr, ptr, ptr } %r54, i32 %r55, ptr null)
  %r56 = load { ptr, ptr, ptr }, ptr %r33
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r56, i32 46, ptr null)
  %r57 = load double, ptr %r50
  %r58 = load i32, ptr %r53
  %r59 = sitofp i32 %r58 to double
  %r60 = fsub double %r57, %r59
  store double %r60, ptr %r61
  store ptr %r61, ptr %r62
  %r63 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r63
  store ptr %r63, ptr %r64
  %r65 = icmp slt i32 6, 0
  br i1 %r65, label %arr.bad_len.13, label %arr.alloc.14

arr.bad_len.13:
  call void @gs_bounds_fail(i32 6, i32 0)
  unreachable

arr.alloc.14:
  %r66 = sext i32 6 to i64
  %r67 = mul i64 %r66, 4
  %r68 = add i64 8, %r67
  %r69 = call ptr @gc_alloc_atomic_uninit(i64 %r68)
  store i64 %r66, ptr %r69
  %r70 = getelementptr i8, ptr %r69, i64 8
  store i64 0, ptr %r71
  br label %arr.init.cond.15

arr.init.cond.15:
  %r72 = load i64, ptr %r71
  %r73 = icmp slt i64 %r72, %r66
  br i1 %r73, label %arr.init.body.16, label %arr.init.done.17

arr.init.body.16:
  %r74 = getelementptr i32, ptr %r70, i64 %r72
  store i32 0, ptr %r74
  %r75 = add i64 %r72, 1
  store i64 %r75, ptr %r71
  br label %arr.init.cond.15

arr.init.done.17:
  store ptr %r69, ptr %r76
  br label %while.cond.18

while.cond.18:
  %r77 = load ptr, ptr %r64
  %r78 = load i32, ptr %r77
  %r79 = icmp slt i32 %r78, 6
  br i1 %r79, label %while.body.19, label %while.end.20

while.body.19:
  %r80 = load ptr, ptr %r62
  %r81 = load double, ptr %r80
  %r82 = fmul double %r81, 0x4024000000000000
  store double %r82, ptr %r83
  %r84 = load double, ptr %r83
  %r85 = fptosi double %r84 to i32
  store i32 %r85, ptr %r86
  %r87 = load i32, ptr %r86
  %r88 = icmp slt i32 %r87, 0
  br i1 %r88, label %if.then.21, label %if.else.22

while.end.20:
  %r114 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 5, ptr %r114
  store ptr %r114, ptr %r115
  br label %while.cond.29

if.then.21:
  br label %if.cont.23

if.else.22:
  %r89 = load i32, ptr %r86
  %r90 = icmp sgt i32 %r89, 9
  br i1 %r90, label %if.then.24, label %if.else.25

if.cont.23:
  %r93 = phi i32 [ 0, %if.then.21 ], [ %r92, %if.cont.26 ]
  store i32 %r93, ptr %r94
  %r95 = load ptr, ptr %r76
  %r96 = load ptr, ptr %r64
  %r97 = load i32, ptr %r96
  %r98 = load i32, ptr %r94
  %r99 = load i64, ptr %r95
  %r100 = trunc i64 %r99 to i32
  %r101 = icmp uge i32 %r97, %r100
  br i1 %r101, label %arr.oob_trap.27, label %arr.set_ok.28

if.then.24:
  br label %if.cont.26

if.else.25:
  %r91 = load i32, ptr %r86
  br label %if.cont.26

if.cont.26:
  %r92 = phi i32 [ 9, %if.then.24 ], [ %r91, %if.else.25 ]
  br label %if.cont.23

arr.oob_trap.27:
  call void @gs_bounds_fail(i32 %r97, i32 %r100)
  unreachable

arr.set_ok.28:
  %r102 = sext i32 %r97 to i64
  %r103 = getelementptr i8, ptr %r95, i64 8
  %r104 = getelementptr i32, ptr %r103, i64 %r102
  store i32 %r98, ptr %r104
  %r105 = load ptr, ptr %r62
  %r106 = load double, ptr %r83
  %r107 = load i32, ptr %r94
  %r108 = sitofp i32 %r107 to double
  %r109 = fsub double %r106, %r108
  store double %r109, ptr %r105
  %r110 = load ptr, ptr %r64
  %r111 = load ptr, ptr %r64
  %r112 = load i32, ptr %r111
  %r113 = add i32 %r112, 1
  store i32 %r113, ptr %r110
  br label %while.cond.18

while.cond.29:
  %r116 = load ptr, ptr %r115
  %r117 = load i32, ptr %r116
  %r118 = icmp sgt i32 %r117, 0
  br i1 %r118, label %and.rhs.32, label %and.end.33

while.body.30:
  %r131 = load ptr, ptr %r115
  %r132 = load ptr, ptr %r115
  %r133 = load i32, ptr %r132
  %r134 = sub i32 %r133, 1
  store i32 %r134, ptr %r131
  br label %while.cond.29

while.end.31:
  %r135 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r135
  store ptr %r135, ptr %r136
  br label %while.cond.36

and.rhs.32:
  %r119 = load ptr, ptr %r76
  %r120 = load ptr, ptr %r115
  %r121 = load i32, ptr %r120
  %r122 = load i64, ptr %r119
  %r123 = trunc i64 %r122 to i32
  %r124 = icmp uge i32 %r121, %r123
  br i1 %r124, label %arr.oob_trap.34, label %arr.get_ok.35

and.end.33:
  %r130 = phi i1 [ false, %while.cond.29 ], [ %r129, %arr.get_ok.35 ]
  br i1 %r130, label %while.body.30, label %while.end.31

arr.oob_trap.34:
  call void @gs_bounds_fail(i32 %r121, i32 %r123)
  unreachable

arr.get_ok.35:
  %r125 = sext i32 %r121 to i64
  %r126 = getelementptr i8, ptr %r119, i64 8
  %r127 = getelementptr i32, ptr %r126, i64 %r125
  %r128 = load i32, ptr %r127
  %r129 = icmp eq i32 %r128, 0
  br label %and.end.33

while.cond.36:
  %r137 = load ptr, ptr %r136
  %r138 = load i32, ptr %r137
  %r139 = load ptr, ptr %r115
  %r140 = load i32, ptr %r139
  %r141 = icmp sle i32 %r138, %r140
  br i1 %r141, label %while.body.37, label %while.end.38

while.body.37:
  %r142 = load { ptr, ptr, ptr }, ptr %r33
  %r143 = load ptr, ptr %r76
  %r144 = load ptr, ptr %r136
  %r145 = load i32, ptr %r144
  %r146 = load i64, ptr %r143
  %r147 = trunc i64 %r146 to i32
  %r148 = icmp uge i32 %r145, %r147
  br i1 %r148, label %arr.oob_trap.39, label %arr.get_ok.40

while.end.38:
  %r158 = load { ptr, ptr, ptr }, ptr %r33
  %r159 = call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r158, ptr null)
  br label %if.cont.3

arr.oob_trap.39:
  call void @gs_bounds_fail(i32 %r145, i32 %r147)
  unreachable

arr.get_ok.40:
  %r149 = sext i32 %r145 to i64
  %r150 = getelementptr i8, ptr %r143, i64 8
  %r151 = getelementptr i32, ptr %r150, i64 %r149
  %r152 = load i32, ptr %r151
  %r153 = add i32 48, %r152
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r142, i32 %r153, ptr null)
  %r154 = load ptr, ptr %r136
  %r155 = load ptr, ptr %r136
  %r156 = load i32, ptr %r155
  %r157 = add i32 %r156, 1
  store i32 %r157, ptr %r154
  br label %while.cond.36
}

define internal i32 @std.str.hexDigitByte(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp slt i32 %r2, 10
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  %r4 = load i32, ptr %r1
  %r5 = add i32 48, %r4
  br label %if.cont.3

if.else.2:
  %r6 = load i32, ptr %r1
  %r7 = add i32 55, %r6
  br label %if.cont.3

if.cont.3:
  %r8 = phi i32 [ %r5, %if.then.1 ], [ %r7, %if.else.2 ]
  ret i32 %r8
}

define internal ptr @std.str.i64ToHex16(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r3 = alloca { ptr, ptr, ptr }
  %r6 = alloca i64
  %r7 = alloca i32
  %r8 = alloca ptr
  %r14 = alloca i32
  %r23 = alloca i32
  store i64 %arg0, ptr %r1
  %r2 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r2, ptr %r3
  %r4 = load { ptr, ptr, ptr }, ptr %r3
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r4, ptr @.str.16, ptr null)
  %r5 = sext i32 15 to i64
  store i64 %r5, ptr %r6
  store i32 60, ptr %r7
  store ptr %r7, ptr %r8
  br label %while.cond.1

while.cond.1:
  %r9 = load ptr, ptr %r8
  %r10 = load i32, ptr %r9
  %r11 = icmp sge i32 %r10, 0
  br i1 %r11, label %while.body.2, label %while.end.3

while.body.2:
  %r12 = load ptr, ptr %r8
  %r13 = load i32, ptr %r12
  store i32 %r13, ptr %r14
  %r15 = load i64, ptr %r1
  %r16 = load i32, ptr %r14
  %r17 = and i32 %r16, 63
  %r18 = zext i32 %r17 to i64
  %r19 = lshr i64 %r15, %r18
  %r20 = load i64, ptr %r6
  %r21 = and i64 %r19, %r20
  %r22 = trunc i64 %r21 to i32
  store i32 %r22, ptr %r23
  %r24 = load { ptr, ptr, ptr }, ptr %r3
  %r25 = load i32, ptr %r23
  %r26 = call i32 @std.str.hexDigitByte(i32 %r25, ptr null)
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r24, i32 %r26, ptr null)
  %r27 = load ptr, ptr %r8
  %r28 = load i32, ptr %r14
  %r29 = sub i32 %r28, 4
  store i32 %r29, ptr %r27
  br label %while.cond.1

while.end.3:
  %r30 = load { ptr, ptr, ptr }, ptr %r3
  %r31 = call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r30, ptr null)
  ret ptr %r31
}

define internal ptr @std.str.i64ToStr(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r3 = alloca i64
  %r8 = alloca i64
  %r16 = alloca { ptr, ptr, ptr }
  %r18 = alloca i64
  %r27 = alloca i64
  %r28 = alloca ptr
  %r35 = alloca i64
  %r40 = alloca ptr
  %r41 = alloca i32
  %r42 = alloca ptr
  %r49 = alloca i64
  %r52 = alloca i32
  %r86 = alloca i32
  %r87 = alloca ptr
  %r93 = alloca i32
  store i64 %arg0, ptr %r1
  %r2 = sext i32 0 to i64
  store i64 %r2, ptr %r3
  %r4 = sext i32 1 to i64
  %r5 = and i32 63, 63
  %r6 = zext i32 %r5 to i64
  %r7 = shl i64 %r4, %r6
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r1
  %r10 = load i64, ptr %r3
  %r11 = icmp eq i64 %r9, %r10
  br i1 %r11, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r12 = load i64, ptr %r1
  %r13 = load i64, ptr %r8
  %r14 = icmp eq i64 %r12, %r13
  br i1 %r14, label %if.then.4, label %if.else.5

if.cont.3:
  %r110 = phi ptr [ @.str.17, %if.then.1 ], [ %r109, %if.cont.6 ]
  ret ptr %r110

if.then.4:
  br label %if.cont.6

if.else.5:
  %r15 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r15, ptr %r16
  %r17 = sext i32 10 to i64
  store i64 %r17, ptr %r18
  %r19 = load i64, ptr %r1
  %r20 = load i64, ptr %r3
  %r21 = icmp slt i64 %r19, %r20
  br i1 %r21, label %if.then.7, label %if.else.8

if.cont.6:
  %r109 = phi ptr [ @.str.18, %if.then.4 ], [ %r108, %while.end.32 ]
  br label %if.cont.3

if.then.7:
  %r22 = load { ptr, ptr, ptr }, ptr %r16
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r22, i32 45, ptr null)
  %r23 = load i64, ptr %r1
  %r24 = sub i64 0, %r23
  br label %if.cont.9

if.else.8:
  %r25 = load i64, ptr %r1
  br label %if.cont.9

if.cont.9:
  %r26 = phi i64 [ %r24, %if.then.7 ], [ %r25, %if.else.8 ]
  store i64 %r26, ptr %r27
  store ptr %r27, ptr %r28
  %r29 = icmp slt i32 24, 0
  br i1 %r29, label %arr.bad_len.10, label %arr.alloc.11

arr.bad_len.10:
  call void @gs_bounds_fail(i32 24, i32 0)
  unreachable

arr.alloc.11:
  %r30 = sext i32 24 to i64
  %r31 = mul i64 %r30, 4
  %r32 = add i64 8, %r31
  %r33 = call ptr @gc_alloc_atomic_uninit(i64 %r32)
  store i64 %r30, ptr %r33
  %r34 = getelementptr i8, ptr %r33, i64 8
  store i64 0, ptr %r35
  br label %arr.init.cond.12

arr.init.cond.12:
  %r36 = load i64, ptr %r35
  %r37 = icmp slt i64 %r36, %r30
  br i1 %r37, label %arr.init.body.13, label %arr.init.done.14

arr.init.body.13:
  %r38 = getelementptr i32, ptr %r34, i64 %r36
  store i32 0, ptr %r38
  %r39 = add i64 %r36, 1
  store i64 %r39, ptr %r35
  br label %arr.init.cond.12

arr.init.done.14:
  store ptr %r33, ptr %r40
  store i32 0, ptr %r41
  store ptr %r41, ptr %r42
  br label %while.cond.15

while.cond.15:
  %r43 = load ptr, ptr %r28
  %r44 = load i64, ptr %r43
  %r45 = load i64, ptr %r3
  %r46 = icmp sgt i64 %r44, %r45
  br i1 %r46, label %while.body.16, label %while.end.17

while.body.16:
  %r47 = load ptr, ptr %r28
  %r48 = load i64, ptr %r47
  store i64 %r48, ptr %r49
  %r50 = load ptr, ptr %r42
  %r51 = load i32, ptr %r50
  store i32 %r51, ptr %r52
  %r53 = load ptr, ptr %r40
  %r54 = load i32, ptr %r52
  %r55 = load i64, ptr %r49
  %r56 = load i64, ptr %r18
  %r57 = icmp eq i64 %r56, 0
  br i1 %r57, label %rem.zero.18, label %rem.nonzero.19

while.end.17:
  %r83 = load ptr, ptr %r42
  %r84 = load i32, ptr %r83
  %r85 = sub i32 %r84, 1
  store i32 %r85, ptr %r86
  store ptr %r86, ptr %r87
  br label %while.cond.30

rem.zero.18:
  call void @gs_div_zero_fail()
  unreachable

rem.nonzero.19:
  %r58 = icmp eq i64 %r55, -9223372036854775808
  %r59 = icmp eq i64 %r56, -1
  %r60 = and i1 %r58, %r59
  br i1 %r60, label %rem.ov.20, label %rem.normal.21

rem.ov.20:
  br label %rem.done.22

rem.normal.21:
  %r61 = srem i64 %r55, %r56
  br label %rem.done.22

rem.done.22:
  %r62 = phi i64 [ 0, %rem.ov.20 ], [ %r61, %rem.normal.21 ]
  %r63 = trunc i64 %r62 to i32
  %r64 = add i32 48, %r63
  %r65 = load i64, ptr %r53
  %r66 = trunc i64 %r65 to i32
  %r67 = icmp uge i32 %r54, %r66
  br i1 %r67, label %arr.oob_trap.23, label %arr.set_ok.24

arr.oob_trap.23:
  call void @gs_bounds_fail(i32 %r54, i32 %r66)
  unreachable

arr.set_ok.24:
  %r68 = sext i32 %r54 to i64
  %r69 = getelementptr i8, ptr %r53, i64 8
  %r70 = getelementptr i32, ptr %r69, i64 %r68
  store i32 %r64, ptr %r70
  %r71 = load ptr, ptr %r42
  %r72 = load i32, ptr %r52
  %r73 = add i32 %r72, 1
  store i32 %r73, ptr %r71
  %r74 = load ptr, ptr %r28
  %r75 = load i64, ptr %r49
  %r76 = load i64, ptr %r18
  %r77 = icmp eq i64 %r76, 0
  br i1 %r77, label %div.zero.25, label %div.nonzero.26

div.zero.25:
  call void @gs_div_zero_fail()
  unreachable

div.nonzero.26:
  %r78 = icmp eq i64 %r75, -9223372036854775808
  %r79 = icmp eq i64 %r76, -1
  %r80 = and i1 %r78, %r79
  br i1 %r80, label %div.ov.27, label %div.normal.28

div.ov.27:
  br label %div.done.29

div.normal.28:
  %r81 = sdiv i64 %r75, %r76
  br label %div.done.29

div.done.29:
  %r82 = phi i64 [ -9223372036854775808, %div.ov.27 ], [ %r81, %div.normal.28 ]
  store i64 %r82, ptr %r74
  br label %while.cond.15

while.cond.30:
  %r88 = load ptr, ptr %r87
  %r89 = load i32, ptr %r88
  %r90 = icmp sge i32 %r89, 0
  br i1 %r90, label %while.body.31, label %while.end.32

while.body.31:
  %r91 = load ptr, ptr %r87
  %r92 = load i32, ptr %r91
  store i32 %r92, ptr %r93
  %r94 = load { ptr, ptr, ptr }, ptr %r16
  %r95 = load ptr, ptr %r40
  %r96 = load i32, ptr %r93
  %r97 = load i64, ptr %r95
  %r98 = trunc i64 %r97 to i32
  %r99 = icmp uge i32 %r96, %r98
  br i1 %r99, label %arr.oob_trap.33, label %arr.get_ok.34

while.end.32:
  %r107 = load { ptr, ptr, ptr }, ptr %r16
  %r108 = call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r107, ptr null)
  br label %if.cont.6

arr.oob_trap.33:
  call void @gs_bounds_fail(i32 %r96, i32 %r98)
  unreachable

arr.get_ok.34:
  %r100 = sext i32 %r96 to i64
  %r101 = getelementptr i8, ptr %r95, i64 8
  %r102 = getelementptr i32, ptr %r101, i64 %r100
  %r103 = load i32, ptr %r102
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r94, i32 %r103, ptr null)
  %r104 = load ptr, ptr %r87
  %r105 = load i32, ptr %r93
  %r106 = sub i32 %r105, 1
  store i32 %r106, ptr %r104
  br label %while.cond.30
}

define internal ptr @std.str.intToStr(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  %r9 = alloca i1
  %r15 = alloca i32
  %r16 = alloca ptr
  %r23 = alloca i64
  %r28 = alloca ptr
  %r29 = alloca i32
  %r30 = alloca ptr
  %r36 = alloca i32
  %r39 = alloca i32
  %r69 = alloca i32
  %r75 = alloca i32
  %r83 = alloca i64
  %r88 = alloca ptr
  %r89 = alloca i32
  %r90 = alloca ptr
  %r103 = alloca i32
  %r104 = alloca ptr
  %r110 = alloca i32
  %r113 = alloca i32
  %r148 = alloca i64
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = icmp eq i32 %r2, 0
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r4 = load i32, ptr %r1
  %r5 = sub i32 -2147483647, 1
  %r6 = icmp eq i32 %r4, %r5
  br i1 %r6, label %if.then.4, label %if.else.5

if.cont.3:
  %r158 = phi ptr [ @.str.17, %if.then.1 ], [ %r157, %if.cont.6 ]
  ret ptr %r158

if.then.4:
  br label %if.cont.6

if.else.5:
  %r7 = load i32, ptr %r1
  %r8 = icmp slt i32 %r7, 0
  store i1 %r8, ptr %r9
  %r10 = load i1, ptr %r9
  br i1 %r10, label %if.then.7, label %if.else.8

if.cont.6:
  %r157 = phi ptr [ @.str.10, %if.then.4 ], [ %r146, %sfb.done.54 ]
  br label %if.cont.3

if.then.7:
  %r11 = load i32, ptr %r1
  %r12 = sub i32 0, %r11
  br label %if.cont.9

if.else.8:
  %r13 = load i32, ptr %r1
  br label %if.cont.9

if.cont.9:
  %r14 = phi i32 [ %r12, %if.then.7 ], [ %r13, %if.else.8 ]
  store i32 %r14, ptr %r15
  store ptr %r15, ptr %r16
  %r17 = icmp slt i32 12, 0
  br i1 %r17, label %arr.bad_len.10, label %arr.alloc.11

arr.bad_len.10:
  call void @gs_bounds_fail(i32 12, i32 0)
  unreachable

arr.alloc.11:
  %r18 = sext i32 12 to i64
  %r19 = mul i64 %r18, 4
  %r20 = add i64 8, %r19
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 %r20)
  store i64 %r18, ptr %r21
  %r22 = getelementptr i8, ptr %r21, i64 8
  store i64 0, ptr %r23
  br label %arr.init.cond.12

arr.init.cond.12:
  %r24 = load i64, ptr %r23
  %r25 = icmp slt i64 %r24, %r18
  br i1 %r25, label %arr.init.body.13, label %arr.init.done.14

arr.init.body.13:
  %r26 = getelementptr i32, ptr %r22, i64 %r24
  store i32 0, ptr %r26
  %r27 = add i64 %r24, 1
  store i64 %r27, ptr %r23
  br label %arr.init.cond.12

arr.init.done.14:
  store ptr %r21, ptr %r28
  store i32 0, ptr %r29
  store ptr %r29, ptr %r30
  br label %while.cond.15

while.cond.15:
  %r31 = load ptr, ptr %r16
  %r32 = load i32, ptr %r31
  %r33 = icmp sgt i32 %r32, 0
  br i1 %r33, label %while.body.16, label %while.end.17

while.body.16:
  %r34 = load ptr, ptr %r16
  %r35 = load i32, ptr %r34
  store i32 %r35, ptr %r36
  %r37 = load ptr, ptr %r30
  %r38 = load i32, ptr %r37
  store i32 %r38, ptr %r39
  %r40 = load ptr, ptr %r28
  %r41 = load i32, ptr %r39
  %r42 = load i32, ptr %r36
  %r43 = icmp eq i32 10, 0
  br i1 %r43, label %rem.zero.18, label %rem.nonzero.19

while.end.17:
  %r67 = load ptr, ptr %r30
  %r68 = load i32, ptr %r67
  store i32 %r68, ptr %r69
  %r70 = load i1, ptr %r9
  br i1 %r70, label %if.then.30, label %if.else.31

rem.zero.18:
  call void @gs_div_zero_fail()
  unreachable

rem.nonzero.19:
  %r44 = icmp eq i32 %r42, -2147483648
  %r45 = icmp eq i32 10, -1
  %r46 = and i1 %r44, %r45
  br i1 %r46, label %rem.ov.20, label %rem.normal.21

rem.ov.20:
  br label %rem.done.22

rem.normal.21:
  %r47 = srem i32 %r42, 10
  br label %rem.done.22

rem.done.22:
  %r48 = phi i32 [ 0, %rem.ov.20 ], [ %r47, %rem.normal.21 ]
  %r49 = add i32 48, %r48
  %r50 = load i64, ptr %r40
  %r51 = trunc i64 %r50 to i32
  %r52 = icmp uge i32 %r41, %r51
  br i1 %r52, label %arr.oob_trap.23, label %arr.set_ok.24

arr.oob_trap.23:
  call void @gs_bounds_fail(i32 %r41, i32 %r51)
  unreachable

arr.set_ok.24:
  %r53 = sext i32 %r41 to i64
  %r54 = getelementptr i8, ptr %r40, i64 8
  %r55 = getelementptr i32, ptr %r54, i64 %r53
  store i32 %r49, ptr %r55
  %r56 = load ptr, ptr %r30
  %r57 = load i32, ptr %r39
  %r58 = add i32 %r57, 1
  store i32 %r58, ptr %r56
  %r59 = load ptr, ptr %r16
  %r60 = load i32, ptr %r36
  %r61 = icmp eq i32 10, 0
  br i1 %r61, label %div.zero.25, label %div.nonzero.26

div.zero.25:
  call void @gs_div_zero_fail()
  unreachable

div.nonzero.26:
  %r62 = icmp eq i32 %r60, -2147483648
  %r63 = icmp eq i32 10, -1
  %r64 = and i1 %r62, %r63
  br i1 %r64, label %div.ov.27, label %div.normal.28

div.ov.27:
  br label %div.done.29

div.normal.28:
  %r65 = sdiv i32 %r60, 10
  br label %div.done.29

div.done.29:
  %r66 = phi i32 [ -2147483648, %div.ov.27 ], [ %r65, %div.normal.28 ]
  store i32 %r66, ptr %r59
  br label %while.cond.15

if.then.30:
  %r71 = load i32, ptr %r69
  %r72 = add i32 %r71, 1
  br label %if.cont.32

if.else.31:
  %r73 = load i32, ptr %r69
  br label %if.cont.32

if.cont.32:
  %r74 = phi i32 [ %r72, %if.then.30 ], [ %r73, %if.else.31 ]
  store i32 %r74, ptr %r75
  %r76 = load i32, ptr %r75
  %r77 = icmp slt i32 %r76, 0
  br i1 %r77, label %arr.bad_len.33, label %arr.alloc.34

arr.bad_len.33:
  call void @gs_bounds_fail(i32 %r76, i32 0)
  unreachable

arr.alloc.34:
  %r78 = sext i32 %r76 to i64
  %r79 = mul i64 %r78, 4
  %r80 = add i64 8, %r79
  %r81 = call ptr @gc_alloc_atomic_uninit(i64 %r80)
  store i64 %r78, ptr %r81
  %r82 = getelementptr i8, ptr %r81, i64 8
  store i64 0, ptr %r83
  br label %arr.init.cond.35

arr.init.cond.35:
  %r84 = load i64, ptr %r83
  %r85 = icmp slt i64 %r84, %r78
  br i1 %r85, label %arr.init.body.36, label %arr.init.done.37

arr.init.body.36:
  %r86 = getelementptr i32, ptr %r82, i64 %r84
  store i32 0, ptr %r86
  %r87 = add i64 %r84, 1
  store i64 %r87, ptr %r83
  br label %arr.init.cond.35

arr.init.done.37:
  store ptr %r81, ptr %r88
  store i32 0, ptr %r89
  store ptr %r89, ptr %r90
  %r91 = load i1, ptr %r9
  br i1 %r91, label %if.then.38, label %if.else.39

if.then.38:
  %r92 = load ptr, ptr %r88
  %r93 = load i64, ptr %r92
  %r94 = trunc i64 %r93 to i32
  %r95 = icmp uge i32 0, %r94
  br i1 %r95, label %arr.oob_trap.41, label %arr.set_ok.42

if.else.39:
  br label %if.cont.40

if.cont.40:
  %r100 = phi i8 [ 0, %arr.set_ok.42 ], [ 0, %if.else.39 ]
  %r101 = load i32, ptr %r69
  %r102 = sub i32 %r101, 1
  store i32 %r102, ptr %r103
  store ptr %r103, ptr %r104
  br label %while.cond.43

arr.oob_trap.41:
  call void @gs_bounds_fail(i32 0, i32 %r94)
  unreachable

arr.set_ok.42:
  %r96 = sext i32 0 to i64
  %r97 = getelementptr i8, ptr %r92, i64 8
  %r98 = getelementptr i32, ptr %r97, i64 %r96
  store i32 45, ptr %r98
  %r99 = load ptr, ptr %r90
  store i32 1, ptr %r99
  br label %if.cont.40

while.cond.43:
  %r105 = load ptr, ptr %r104
  %r106 = load i32, ptr %r105
  %r107 = icmp sge i32 %r106, 0
  br i1 %r107, label %while.body.44, label %while.end.45

while.body.44:
  %r108 = load ptr, ptr %r104
  %r109 = load i32, ptr %r108
  store i32 %r109, ptr %r110
  %r111 = load ptr, ptr %r90
  %r112 = load i32, ptr %r111
  store i32 %r112, ptr %r113
  %r114 = load ptr, ptr %r88
  %r115 = load i32, ptr %r113
  %r116 = load ptr, ptr %r28
  %r117 = load i32, ptr %r110
  %r118 = load i64, ptr %r116
  %r119 = trunc i64 %r118 to i32
  %r120 = icmp uge i32 %r117, %r119
  br i1 %r120, label %arr.oob_trap.46, label %arr.get_ok.47

while.end.45:
  %r137 = load ptr, ptr %r88
  %r138 = load i32, ptr %r75
  %r139 = load i64, ptr %r137
  %r140 = trunc i64 %r139 to i32
  %r141 = icmp slt i32 %r138, 0
  %r142 = icmp sgt i32 %r138, %r140
  %r143 = or i1 %r141, %r142
  br i1 %r143, label %sfb.oob.50, label %sfb.alloc.51

arr.oob_trap.46:
  call void @gs_bounds_fail(i32 %r117, i32 %r119)
  unreachable

arr.get_ok.47:
  %r121 = sext i32 %r117 to i64
  %r122 = getelementptr i8, ptr %r116, i64 8
  %r123 = getelementptr i32, ptr %r122, i64 %r121
  %r124 = load i32, ptr %r123
  %r125 = load i64, ptr %r114
  %r126 = trunc i64 %r125 to i32
  %r127 = icmp uge i32 %r115, %r126
  br i1 %r127, label %arr.oob_trap.48, label %arr.set_ok.49

arr.oob_trap.48:
  call void @gs_bounds_fail(i32 %r115, i32 %r126)
  unreachable

arr.set_ok.49:
  %r128 = sext i32 %r115 to i64
  %r129 = getelementptr i8, ptr %r114, i64 8
  %r130 = getelementptr i32, ptr %r129, i64 %r128
  store i32 %r124, ptr %r130
  %r131 = load ptr, ptr %r90
  %r132 = load i32, ptr %r113
  %r133 = add i32 %r132, 1
  store i32 %r133, ptr %r131
  %r134 = load ptr, ptr %r104
  %r135 = load i32, ptr %r110
  %r136 = sub i32 %r135, 1
  store i32 %r136, ptr %r134
  br label %while.cond.43

sfb.oob.50:
  call void @gs_bounds_fail(i32 %r138, i32 %r140)
  unreachable

sfb.alloc.51:
  %r144 = sext i32 %r138 to i64
  %r145 = add i64 %r144, 1
  %r146 = call ptr @gc_alloc_atomic_uninit(i64 %r145)
  %r147 = getelementptr i8, ptr %r137, i64 8
  store i64 0, ptr %r148
  br label %sfb.cond.52

sfb.cond.52:
  %r149 = load i64, ptr %r148
  %r150 = icmp slt i64 %r149, %r144
  br i1 %r150, label %sfb.body.53, label %sfb.done.54

sfb.body.53:
  %r151 = getelementptr i32, ptr %r147, i64 %r149
  %r152 = load i32, ptr %r151
  %r153 = trunc i32 %r152 to i8
  %r154 = getelementptr i8, ptr %r146, i64 %r149
  store i8 %r153, ptr %r154
  %r155 = add i64 %r149, 1
  store i64 %r155, ptr %r148
  br label %sfb.cond.52

sfb.done.54:
  %r156 = getelementptr i8, ptr %r146, i64 %r144
  store i8 0, ptr %r156
  br label %if.cont.6
}

define internal ptr @std.str.parseFloat(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i32
  %r16 = alloca ptr
  %r23 = alloca i32
  %r31 = alloca i32
  %r32 = alloca ptr
  %r55 = alloca i32
  %r56 = alloca ptr
  %r98 = alloca i1
  %r156 = alloca i32
  %r157 = alloca ptr
  %r184 = alloca i1
  %r212 = alloca i1
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @std.str.strTrim(ptr %r2, ptr null)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i64 @gs_strlen(ptr %r5)
  %r7 = trunc i64 %r6 to i32
  store i32 %r7, ptr %r8
  %r9 = load i32, ptr %r8
  %r10 = icmp eq i32 %r9, 0
  br i1 %r10, label %if.then.1, label %if.else.2

if.then.1:
  %r11 = call ptr @gc_alloc(i64 16)
  %r12 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 0
  store i32 1, ptr %r12
  %r13 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr }, ptr %r13, i32 0, i32 0
  store ptr @.str.19, ptr %r14
  br label %if.cont.3

if.else.2:
  %r15 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r15
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r4
  %r18 = icmp slt i32 0, 0
  br i1 %r18, label %str.oob_trap.4, label %str.ok.5

if.cont.3:
  %r233 = phi ptr [ %r11, %if.then.1 ], [ %r232, %if.cont.77 ]
  ret ptr %r233

str.oob_trap.4:
  call void @gs_bounds_fail(i32 0, i32 0)
  unreachable

str.ok.5:
  %r19 = sext i32 0 to i64
  %r20 = getelementptr i8, ptr %r17, i64 %r19
  %r21 = load i8, ptr %r20
  %r22 = zext i8 %r21 to i32
  store i32 %r22, ptr %r23
  %r24 = load i32, ptr %r23
  %r25 = icmp eq i32 %r24, 45
  br i1 %r25, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r26 = load i32, ptr %r23
  %r27 = icmp eq i32 %r26, 43
  br label %or.end.7

or.end.7:
  %r28 = phi i1 [ true, %str.ok.5 ], [ %r27, %or.rhs.6 ]
  br i1 %r28, label %if.then.8, label %if.else.9

if.then.8:
  %r29 = load ptr, ptr %r16
  store i32 1, ptr %r29
  br label %if.cont.10

if.else.9:
  br label %if.cont.10

if.cont.10:
  %r30 = phi i8 [ 0, %if.then.8 ], [ 0, %if.else.9 ]
  store i32 0, ptr %r31
  store ptr %r31, ptr %r32
  br label %while.cond.11

while.cond.11:
  %r33 = load ptr, ptr %r16
  %r34 = load i32, ptr %r33
  %r35 = load i32, ptr %r8
  %r36 = icmp slt i32 %r34, %r35
  br i1 %r36, label %and.rhs.14, label %and.end.15

while.body.12:
  %r47 = load ptr, ptr %r32
  %r48 = load ptr, ptr %r32
  %r49 = load i32, ptr %r48
  %r50 = add i32 %r49, 1
  store i32 %r50, ptr %r47
  %r51 = load ptr, ptr %r16
  %r52 = load ptr, ptr %r16
  %r53 = load i32, ptr %r52
  %r54 = add i32 %r53, 1
  store i32 %r54, ptr %r51
  br label %while.cond.11

while.end.13:
  store i32 0, ptr %r55
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r16
  %r58 = load i32, ptr %r57
  %r59 = load i32, ptr %r8
  %r60 = icmp slt i32 %r58, %r59
  br i1 %r60, label %and.rhs.18, label %and.end.19

and.rhs.14:
  %r37 = load ptr, ptr %r4
  %r38 = load ptr, ptr %r16
  %r39 = load i32, ptr %r38
  %r40 = icmp slt i32 %r39, 0
  br i1 %r40, label %str.oob_trap.16, label %str.ok.17

and.end.15:
  %r46 = phi i1 [ false, %while.cond.11 ], [ %r45, %str.ok.17 ]
  br i1 %r46, label %while.body.12, label %while.end.13

str.oob_trap.16:
  call void @gs_bounds_fail(i32 %r39, i32 0)
  unreachable

str.ok.17:
  %r41 = sext i32 %r39 to i64
  %r42 = getelementptr i8, ptr %r37, i64 %r41
  %r43 = load i8, ptr %r42
  %r44 = zext i8 %r43 to i32
  %r45 = call i1 @std.char.isDigitByte(i32 %r44, ptr null)
  br label %and.end.15

and.rhs.18:
  %r61 = load ptr, ptr %r4
  %r62 = load ptr, ptr %r16
  %r63 = load i32, ptr %r62
  %r64 = icmp slt i32 %r63, 0
  br i1 %r64, label %str.oob_trap.20, label %str.ok.21

and.end.19:
  %r70 = phi i1 [ false, %while.end.13 ], [ %r69, %str.ok.21 ]
  br i1 %r70, label %if.then.22, label %if.else.23

str.oob_trap.20:
  call void @gs_bounds_fail(i32 %r63, i32 0)
  unreachable

str.ok.21:
  %r65 = sext i32 %r63 to i64
  %r66 = getelementptr i8, ptr %r61, i64 %r65
  %r67 = load i8, ptr %r66
  %r68 = zext i8 %r67 to i32
  %r69 = icmp eq i32 %r68, 46
  br label %and.end.19

if.then.22:
  %r71 = load ptr, ptr %r16
  %r72 = load ptr, ptr %r16
  %r73 = load i32, ptr %r72
  %r74 = add i32 %r73, 1
  store i32 %r74, ptr %r71
  br label %while.cond.25

if.else.23:
  br label %if.cont.24

if.cont.24:
  %r97 = phi i1 [ true, %while.end.27 ], [ false, %if.else.23 ]
  store i1 %r97, ptr %r98
  %r99 = load ptr, ptr %r16
  %r100 = load i32, ptr %r99
  %r101 = load i32, ptr %r8
  %r102 = icmp slt i32 %r100, %r101
  br i1 %r102, label %and.rhs.32, label %and.end.33

while.cond.25:
  %r75 = load ptr, ptr %r16
  %r76 = load i32, ptr %r75
  %r77 = load i32, ptr %r8
  %r78 = icmp slt i32 %r76, %r77
  br i1 %r78, label %and.rhs.28, label %and.end.29

while.body.26:
  %r89 = load ptr, ptr %r56
  %r90 = load ptr, ptr %r56
  %r91 = load i32, ptr %r90
  %r92 = add i32 %r91, 1
  store i32 %r92, ptr %r89
  %r93 = load ptr, ptr %r16
  %r94 = load ptr, ptr %r16
  %r95 = load i32, ptr %r94
  %r96 = add i32 %r95, 1
  store i32 %r96, ptr %r93
  br label %while.cond.25

while.end.27:
  br label %if.cont.24

and.rhs.28:
  %r79 = load ptr, ptr %r4
  %r80 = load ptr, ptr %r16
  %r81 = load i32, ptr %r80
  %r82 = icmp slt i32 %r81, 0
  br i1 %r82, label %str.oob_trap.30, label %str.ok.31

and.end.29:
  %r88 = phi i1 [ false, %while.cond.25 ], [ %r87, %str.ok.31 ]
  br i1 %r88, label %while.body.26, label %while.end.27

str.oob_trap.30:
  call void @gs_bounds_fail(i32 %r81, i32 0)
  unreachable

str.ok.31:
  %r83 = sext i32 %r81 to i64
  %r84 = getelementptr i8, ptr %r79, i64 %r83
  %r85 = load i8, ptr %r84
  %r86 = zext i8 %r85 to i32
  %r87 = call i1 @std.char.isDigitByte(i32 %r86, ptr null)
  br label %and.end.29

and.rhs.32:
  %r103 = load ptr, ptr %r4
  %r104 = load ptr, ptr %r16
  %r105 = load i32, ptr %r104
  %r106 = icmp slt i32 %r105, 0
  br i1 %r106, label %str.oob_trap.34, label %str.ok.35

and.end.33:
  %r122 = phi i1 [ false, %if.cont.24 ], [ %r121, %or.end.37 ]
  br i1 %r122, label %if.then.40, label %if.else.41

str.oob_trap.34:
  call void @gs_bounds_fail(i32 %r105, i32 0)
  unreachable

str.ok.35:
  %r107 = sext i32 %r105 to i64
  %r108 = getelementptr i8, ptr %r103, i64 %r107
  %r109 = load i8, ptr %r108
  %r110 = zext i8 %r109 to i32
  %r111 = icmp eq i32 %r110, 101
  br i1 %r111, label %or.end.37, label %or.rhs.36

or.rhs.36:
  %r112 = load ptr, ptr %r4
  %r113 = load ptr, ptr %r16
  %r114 = load i32, ptr %r113
  %r115 = icmp slt i32 %r114, 0
  br i1 %r115, label %str.oob_trap.38, label %str.ok.39

or.end.37:
  %r121 = phi i1 [ true, %str.ok.35 ], [ %r120, %str.ok.39 ]
  br label %and.end.33

str.oob_trap.38:
  call void @gs_bounds_fail(i32 %r114, i32 0)
  unreachable

str.ok.39:
  %r116 = sext i32 %r114 to i64
  %r117 = getelementptr i8, ptr %r112, i64 %r116
  %r118 = load i8, ptr %r117
  %r119 = zext i8 %r118 to i32
  %r120 = icmp eq i32 %r119, 69
  br label %or.end.37

if.then.40:
  %r123 = load ptr, ptr %r16
  %r124 = load ptr, ptr %r16
  %r125 = load i32, ptr %r124
  %r126 = add i32 %r125, 1
  store i32 %r126, ptr %r123
  %r127 = load ptr, ptr %r16
  %r128 = load i32, ptr %r127
  %r129 = load i32, ptr %r8
  %r130 = icmp slt i32 %r128, %r129
  br i1 %r130, label %and.rhs.43, label %and.end.44

if.else.41:
  br label %if.cont.42

if.cont.42:
  %r183 = phi i1 [ %r182, %while.end.56 ], [ true, %if.else.41 ]
  store i1 %r183, ptr %r184
  %r185 = load ptr, ptr %r16
  %r186 = load i32, ptr %r185
  %r187 = load i32, ptr %r8
  %r188 = icmp eq i32 %r186, %r187
  br i1 %r188, label %and.rhs.61, label %and.end.62

and.rhs.43:
  %r131 = load ptr, ptr %r4
  %r132 = load ptr, ptr %r16
  %r133 = load i32, ptr %r132
  %r134 = icmp slt i32 %r133, 0
  br i1 %r134, label %str.oob_trap.45, label %str.ok.46

and.end.44:
  %r150 = phi i1 [ false, %if.then.40 ], [ %r149, %or.end.48 ]
  br i1 %r150, label %if.then.51, label %if.else.52

str.oob_trap.45:
  call void @gs_bounds_fail(i32 %r133, i32 0)
  unreachable

str.ok.46:
  %r135 = sext i32 %r133 to i64
  %r136 = getelementptr i8, ptr %r131, i64 %r135
  %r137 = load i8, ptr %r136
  %r138 = zext i8 %r137 to i32
  %r139 = icmp eq i32 %r138, 45
  br i1 %r139, label %or.end.48, label %or.rhs.47

or.rhs.47:
  %r140 = load ptr, ptr %r4
  %r141 = load ptr, ptr %r16
  %r142 = load i32, ptr %r141
  %r143 = icmp slt i32 %r142, 0
  br i1 %r143, label %str.oob_trap.49, label %str.ok.50

or.end.48:
  %r149 = phi i1 [ true, %str.ok.46 ], [ %r148, %str.ok.50 ]
  br label %and.end.44

str.oob_trap.49:
  call void @gs_bounds_fail(i32 %r142, i32 0)
  unreachable

str.ok.50:
  %r144 = sext i32 %r142 to i64
  %r145 = getelementptr i8, ptr %r140, i64 %r144
  %r146 = load i8, ptr %r145
  %r147 = zext i8 %r146 to i32
  %r148 = icmp eq i32 %r147, 43
  br label %or.end.48

if.then.51:
  %r151 = load ptr, ptr %r16
  %r152 = load ptr, ptr %r16
  %r153 = load i32, ptr %r152
  %r154 = add i32 %r153, 1
  store i32 %r154, ptr %r151
  br label %if.cont.53

if.else.52:
  br label %if.cont.53

if.cont.53:
  %r155 = phi i8 [ 0, %if.then.51 ], [ 0, %if.else.52 ]
  store i32 0, ptr %r156
  store ptr %r156, ptr %r157
  br label %while.cond.54

while.cond.54:
  %r158 = load ptr, ptr %r16
  %r159 = load i32, ptr %r158
  %r160 = load i32, ptr %r8
  %r161 = icmp slt i32 %r159, %r160
  br i1 %r161, label %and.rhs.57, label %and.end.58

while.body.55:
  %r172 = load ptr, ptr %r157
  %r173 = load ptr, ptr %r157
  %r174 = load i32, ptr %r173
  %r175 = add i32 %r174, 1
  store i32 %r175, ptr %r172
  %r176 = load ptr, ptr %r16
  %r177 = load ptr, ptr %r16
  %r178 = load i32, ptr %r177
  %r179 = add i32 %r178, 1
  store i32 %r179, ptr %r176
  br label %while.cond.54

while.end.56:
  %r180 = load ptr, ptr %r157
  %r181 = load i32, ptr %r180
  %r182 = icmp sgt i32 %r181, 0
  br label %if.cont.42

and.rhs.57:
  %r162 = load ptr, ptr %r4
  %r163 = load ptr, ptr %r16
  %r164 = load i32, ptr %r163
  %r165 = icmp slt i32 %r164, 0
  br i1 %r165, label %str.oob_trap.59, label %str.ok.60

and.end.58:
  %r171 = phi i1 [ false, %while.cond.54 ], [ %r170, %str.ok.60 ]
  br i1 %r171, label %while.body.55, label %while.end.56

str.oob_trap.59:
  call void @gs_bounds_fail(i32 %r164, i32 0)
  unreachable

str.ok.60:
  %r166 = sext i32 %r164 to i64
  %r167 = getelementptr i8, ptr %r162, i64 %r166
  %r168 = load i8, ptr %r167
  %r169 = zext i8 %r168 to i32
  %r170 = call i1 @std.char.isDigitByte(i32 %r169, ptr null)
  br label %and.end.58

and.rhs.61:
  %r189 = load ptr, ptr %r32
  %r190 = load i32, ptr %r189
  %r191 = icmp sgt i32 %r190, 0
  br i1 %r191, label %or.end.64, label %or.rhs.63

and.end.62:
  %r198 = phi i1 [ false, %if.cont.42 ], [ %r197, %or.end.64 ]
  br i1 %r198, label %and.rhs.67, label %and.end.68

or.rhs.63:
  %r192 = load i1, ptr %r98
  br i1 %r192, label %and.rhs.65, label %and.end.66

or.end.64:
  %r197 = phi i1 [ true, %and.rhs.61 ], [ %r196, %and.end.66 ]
  br label %and.end.62

and.rhs.65:
  %r193 = load ptr, ptr %r56
  %r194 = load i32, ptr %r193
  %r195 = icmp sgt i32 %r194, 0
  br label %and.end.66

and.end.66:
  %r196 = phi i1 [ false, %or.rhs.63 ], [ %r195, %and.rhs.65 ]
  br label %or.end.64

and.rhs.67:
  %r199 = load i1, ptr %r98
  %r200 = xor i1 %r199, true
  br i1 %r200, label %or.end.70, label %or.rhs.69

and.end.68:
  %r209 = phi i1 [ false, %and.end.62 ], [ %r208, %or.end.72 ]
  br i1 %r209, label %and.rhs.73, label %and.end.74

or.rhs.69:
  %r201 = load ptr, ptr %r56
  %r202 = load i32, ptr %r201
  %r203 = icmp sgt i32 %r202, 0
  br label %or.end.70

or.end.70:
  %r204 = phi i1 [ true, %and.rhs.67 ], [ %r203, %or.rhs.69 ]
  br i1 %r204, label %or.end.72, label %or.rhs.71

or.rhs.71:
  %r205 = load ptr, ptr %r32
  %r206 = load i32, ptr %r205
  %r207 = icmp sgt i32 %r206, 0
  br label %or.end.72

or.end.72:
  %r208 = phi i1 [ true, %or.end.70 ], [ %r207, %or.rhs.71 ]
  br label %and.end.68

and.rhs.73:
  %r210 = load i1, ptr %r184
  br label %and.end.74

and.end.74:
  %r211 = phi i1 [ false, %and.end.68 ], [ %r210, %and.rhs.73 ]
  store i1 %r211, ptr %r212
  %r213 = load i1, ptr %r212
  br i1 %r213, label %if.then.75, label %if.else.76

if.then.75:
  %r214 = load ptr, ptr %r4
  %r215 = call double @strtod(ptr %r214, ptr null)
  %r216 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r217 = getelementptr inbounds { i32, [1 x i64] }, ptr %r216, i32 0, i32 0
  store i32 0, ptr %r217
  %r218 = getelementptr inbounds { i32, [1 x i64] }, ptr %r216, i32 0, i32 1
  %r219 = getelementptr inbounds { double }, ptr %r218, i32 0, i32 0
  store double %r215, ptr %r219
  br label %if.cont.77

if.else.76:
  %r220 = load ptr, ptr %r1
  %r221 = call i64 @gs_strlen(ptr @.str.20)
  %r222 = call i64 @gs_strlen(ptr %r220)
  %r223 = add i64 %r221, %r222
  %r224 = add i64 %r223, 1
  %r225 = call ptr @gc_alloc_atomic_uninit(i64 %r224)
  call void @llvm.memcpy.p0.p0.i64(ptr %r225, ptr @.str.20, i64 %r221, i1 false)
  %r226 = getelementptr i8, ptr %r225, i64 %r221
  call void @llvm.memcpy.p0.p0.i64(ptr %r226, ptr %r220, i64 %r222, i1 false)
  %r227 = getelementptr i8, ptr %r225, i64 %r223
  store i8 0, ptr %r227
  %r228 = call ptr @gc_alloc(i64 16)
  %r229 = getelementptr inbounds { i32, [1 x i64] }, ptr %r228, i32 0, i32 0
  store i32 1, ptr %r229
  %r230 = getelementptr inbounds { i32, [1 x i64] }, ptr %r228, i32 0, i32 1
  %r231 = getelementptr inbounds { ptr }, ptr %r230, i32 0, i32 0
  store ptr %r225, ptr %r231
  br label %if.cont.77

if.cont.77:
  %r232 = phi ptr [ %r216, %if.then.75 ], [ %r228, %if.else.76 ]
  br label %if.cont.3
}

define internal ptr @std.str.parseInt(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r9 = alloca ptr
  %r18 = alloca i64
  %r21 = alloca i64
  %r23 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @std.str.parseInt64(ptr %r2, ptr null)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  %r5 = load i32, ptr %r4
  switch i32 %r5, label %sw.fail.4 [ i32 1, label %sw.arm.2 i32 0, label %sw.arm.3 ]

sw.cont.1:
  %r50 = phi ptr [ %r11, %sw.arm.2 ], [ %r49, %if.cont.9 ]
  ret ptr %r50

sw.arm.2:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r7 = getelementptr inbounds { ptr }, ptr %r6, i32 0, i32 0
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  %r11 = call ptr @gc_alloc(i64 8)
  %r12 = getelementptr inbounds { i32, [1 x i32] }, ptr %r11, i32 0, i32 0
  store i32 1, ptr %r12
  %r13 = getelementptr inbounds { i32, [1 x i32] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr }, ptr %r13, i32 0, i32 0
  store ptr %r10, ptr %r14
  br label %sw.cont.1

sw.arm.3:
  %r15 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r16 = getelementptr inbounds { i64 }, ptr %r15, i32 0, i32 0
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = sub i32 -2147483647, 1
  %r20 = sext i32 %r19 to i64
  store i64 %r20, ptr %r21
  %r22 = sext i32 2147483647 to i64
  store i64 %r22, ptr %r23
  %r24 = load i64, ptr %r18
  %r25 = load i64, ptr %r21
  %r26 = icmp slt i64 %r24, %r25
  br i1 %r26, label %or.end.6, label %or.rhs.5

sw.fail.4:
  call void @gs_match_fail()
  unreachable

or.rhs.5:
  %r27 = load i64, ptr %r18
  %r28 = load i64, ptr %r23
  %r29 = icmp sgt i64 %r27, %r28
  br label %or.end.6

or.end.6:
  %r30 = phi i1 [ true, %sw.arm.3 ], [ %r29, %or.rhs.5 ]
  br i1 %r30, label %if.then.7, label %if.else.8

if.then.7:
  %r31 = load ptr, ptr %r1
  %r32 = call i64 @gs_strlen(ptr @.str.21)
  %r33 = call i64 @gs_strlen(ptr %r31)
  %r34 = add i64 %r32, %r33
  %r35 = add i64 %r34, 1
  %r36 = call ptr @gc_alloc_atomic_uninit(i64 %r35)
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr @.str.21, i64 %r32, i1 false)
  %r37 = getelementptr i8, ptr %r36, i64 %r32
  call void @llvm.memcpy.p0.p0.i64(ptr %r37, ptr %r31, i64 %r33, i1 false)
  %r38 = getelementptr i8, ptr %r36, i64 %r34
  store i8 0, ptr %r38
  %r39 = call ptr @gc_alloc(i64 8)
  %r40 = getelementptr inbounds { i32, [1 x i32] }, ptr %r39, i32 0, i32 0
  store i32 1, ptr %r40
  %r41 = getelementptr inbounds { i32, [1 x i32] }, ptr %r39, i32 0, i32 1
  %r42 = getelementptr inbounds { ptr }, ptr %r41, i32 0, i32 0
  store ptr %r36, ptr %r42
  br label %if.cont.9

if.else.8:
  %r43 = load i64, ptr %r18
  %r44 = trunc i64 %r43 to i32
  %r45 = call ptr @gc_alloc_atomic_uninit(i64 8)
  %r46 = getelementptr inbounds { i32, [1 x i32] }, ptr %r45, i32 0, i32 0
  store i32 0, ptr %r46
  %r47 = getelementptr inbounds { i32, [1 x i32] }, ptr %r45, i32 0, i32 1
  %r48 = getelementptr inbounds { i32 }, ptr %r47, i32 0, i32 0
  store i32 %r44, ptr %r48
  br label %if.cont.9

if.cont.9:
  %r49 = phi ptr [ %r39, %if.then.7 ], [ %r45, %if.else.8 ]
  br label %sw.cont.1
}

define internal ptr @std.str.parseInt64(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i32
  %r21 = alloca i32
  %r24 = alloca i1
  %r31 = alloca i32
  %r49 = alloca ptr
  %r52 = alloca ptr
  %r53 = alloca i1
  %r54 = alloca ptr
  %r56 = alloca i64
  %r72 = alloca i32
  %r80 = alloca i64
  %r95 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @std.str.strTrim(ptr %r2, ptr null)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i64 @gs_strlen(ptr %r5)
  %r7 = trunc i64 %r6 to i32
  store i32 %r7, ptr %r8
  %r9 = load i32, ptr %r8
  %r10 = icmp eq i32 %r9, 0
  br i1 %r10, label %if.then.1, label %if.else.2

if.then.1:
  %r11 = call ptr @gc_alloc(i64 16)
  %r12 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 0
  store i32 1, ptr %r12
  %r13 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr }, ptr %r13, i32 0, i32 0
  store ptr @.str.22, ptr %r14
  br label %if.cont.3

if.else.2:
  %r15 = load ptr, ptr %r4
  %r16 = icmp slt i32 0, 0
  br i1 %r16, label %str.oob_trap.4, label %str.ok.5

if.cont.3:
  %r125 = phi ptr [ %r11, %if.then.1 ], [ %r124, %if.cont.13 ]
  ret ptr %r125

str.oob_trap.4:
  call void @gs_bounds_fail(i32 0, i32 0)
  unreachable

str.ok.5:
  %r17 = sext i32 0 to i64
  %r18 = getelementptr i8, ptr %r15, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i32
  store i32 %r20, ptr %r21
  %r22 = load i32, ptr %r21
  %r23 = icmp eq i32 %r22, 45
  store i1 %r23, ptr %r24
  %r25 = load i32, ptr %r21
  %r26 = icmp eq i32 %r25, 45
  br i1 %r26, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r27 = load i32, ptr %r21
  %r28 = icmp eq i32 %r27, 43
  br label %or.end.7

or.end.7:
  %r29 = phi i1 [ true, %str.ok.5 ], [ %r28, %or.rhs.6 ]
  br i1 %r29, label %if.then.8, label %if.else.9

if.then.8:
  br label %if.cont.10

if.else.9:
  br label %if.cont.10

if.cont.10:
  %r30 = phi i32 [ 1, %if.then.8 ], [ 0, %if.else.9 ]
  store i32 %r30, ptr %r31
  %r32 = load i32, ptr %r31
  %r33 = load i32, ptr %r8
  %r34 = icmp sge i32 %r32, %r33
  br i1 %r34, label %if.then.11, label %if.else.12

if.then.11:
  %r35 = load ptr, ptr %r1
  %r36 = call i64 @gs_strlen(ptr @.str.23)
  %r37 = call i64 @gs_strlen(ptr %r35)
  %r38 = add i64 %r36, %r37
  %r39 = add i64 %r38, 1
  %r40 = call ptr @gc_alloc_atomic_uninit(i64 %r39)
  call void @llvm.memcpy.p0.p0.i64(ptr %r40, ptr @.str.23, i64 %r36, i1 false)
  %r41 = getelementptr i8, ptr %r40, i64 %r36
  call void @llvm.memcpy.p0.p0.i64(ptr %r41, ptr %r35, i64 %r37, i1 false)
  %r42 = getelementptr i8, ptr %r40, i64 %r38
  store i8 0, ptr %r42
  %r43 = call ptr @gc_alloc(i64 16)
  %r44 = getelementptr inbounds { i32, [1 x i64] }, ptr %r43, i32 0, i32 0
  store i32 1, ptr %r44
  %r45 = getelementptr inbounds { i32, [1 x i64] }, ptr %r43, i32 0, i32 1
  %r46 = getelementptr inbounds { ptr }, ptr %r45, i32 0, i32 0
  store ptr %r40, ptr %r46
  br label %if.cont.13

if.else.12:
  %r47 = sext i32 0 to i64
  %r48 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i64 %r47, ptr %r48
  store ptr %r48, ptr %r49
  %r50 = load i32, ptr %r31
  %r51 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 %r50, ptr %r51
  store ptr %r51, ptr %r52
  store i1 true, ptr %r53
  store ptr %r53, ptr %r54
  %r55 = sext i32 10 to i64
  store i64 %r55, ptr %r56
  br label %while.cond.14

if.cont.13:
  %r124 = phi ptr [ %r43, %if.then.11 ], [ %r123, %if.cont.29 ]
  br label %if.cont.3

while.cond.14:
  %r57 = load ptr, ptr %r52
  %r58 = load i32, ptr %r57
  %r59 = load i32, ptr %r8
  %r60 = icmp slt i32 %r58, %r59
  br i1 %r60, label %and.rhs.17, label %and.end.18

while.body.15:
  %r64 = load ptr, ptr %r4
  %r65 = load ptr, ptr %r52
  %r66 = load i32, ptr %r65
  %r67 = icmp slt i32 %r66, 0
  br i1 %r67, label %str.oob_trap.19, label %str.ok.20

while.end.16:
  %r103 = load ptr, ptr %r54
  %r104 = load i1, ptr %r103
  br i1 %r104, label %if.then.27, label %if.else.28

and.rhs.17:
  %r61 = load ptr, ptr %r54
  %r62 = load i1, ptr %r61
  br label %and.end.18

and.end.18:
  %r63 = phi i1 [ false, %while.cond.14 ], [ %r62, %and.rhs.17 ]
  br i1 %r63, label %while.body.15, label %while.end.16

str.oob_trap.19:
  call void @gs_bounds_fail(i32 %r66, i32 0)
  unreachable

str.ok.20:
  %r68 = sext i32 %r66 to i64
  %r69 = getelementptr i8, ptr %r64, i64 %r68
  %r70 = load i8, ptr %r69
  %r71 = zext i8 %r70 to i32
  store i32 %r71, ptr %r72
  %r73 = load i32, ptr %r72
  %r74 = call i1 @std.char.isDigitByte(i32 %r73, ptr null)
  %r75 = xor i1 %r74, true
  br i1 %r75, label %if.then.21, label %if.else.22

if.then.21:
  %r76 = load ptr, ptr %r54
  store i1 false, ptr %r76
  br label %if.cont.23

if.else.22:
  %r77 = load i32, ptr %r72
  %r78 = sub i32 %r77, 48
  %r79 = sext i32 %r78 to i64
  store i64 %r79, ptr %r80
  %r81 = load i1, ptr %r24
  br i1 %r81, label %if.then.24, label %if.else.25

if.cont.23:
  %r102 = phi i8 [ 0, %if.then.21 ], [ 0, %if.cont.26 ]
  br label %while.cond.14

if.then.24:
  %r82 = load ptr, ptr %r49
  %r83 = load i64, ptr %r82
  %r84 = load i64, ptr %r56
  %r85 = mul i64 %r83, %r84
  %r86 = load i64, ptr %r80
  %r87 = sub i64 %r85, %r86
  br label %if.cont.26

if.else.25:
  %r88 = load ptr, ptr %r49
  %r89 = load i64, ptr %r88
  %r90 = load i64, ptr %r56
  %r91 = mul i64 %r89, %r90
  %r92 = load i64, ptr %r80
  %r93 = add i64 %r91, %r92
  br label %if.cont.26

if.cont.26:
  %r94 = phi i64 [ %r87, %if.then.24 ], [ %r93, %if.else.25 ]
  store i64 %r94, ptr %r95
  %r96 = load ptr, ptr %r49
  %r97 = load i64, ptr %r95
  store i64 %r97, ptr %r96
  %r98 = load ptr, ptr %r52
  %r99 = load ptr, ptr %r52
  %r100 = load i32, ptr %r99
  %r101 = add i32 %r100, 1
  store i32 %r101, ptr %r98
  br label %if.cont.23

if.then.27:
  %r105 = load ptr, ptr %r49
  %r106 = load i64, ptr %r105
  %r107 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r108 = getelementptr inbounds { i32, [1 x i64] }, ptr %r107, i32 0, i32 0
  store i32 0, ptr %r108
  %r109 = getelementptr inbounds { i32, [1 x i64] }, ptr %r107, i32 0, i32 1
  %r110 = getelementptr inbounds { i64 }, ptr %r109, i32 0, i32 0
  store i64 %r106, ptr %r110
  br label %if.cont.29

if.else.28:
  %r111 = load ptr, ptr %r1
  %r112 = call i64 @gs_strlen(ptr @.str.23)
  %r113 = call i64 @gs_strlen(ptr %r111)
  %r114 = add i64 %r112, %r113
  %r115 = add i64 %r114, 1
  %r116 = call ptr @gc_alloc_atomic_uninit(i64 %r115)
  call void @llvm.memcpy.p0.p0.i64(ptr %r116, ptr @.str.23, i64 %r112, i1 false)
  %r117 = getelementptr i8, ptr %r116, i64 %r112
  call void @llvm.memcpy.p0.p0.i64(ptr %r117, ptr %r111, i64 %r113, i1 false)
  %r118 = getelementptr i8, ptr %r116, i64 %r114
  store i8 0, ptr %r118
  %r119 = call ptr @gc_alloc(i64 16)
  %r120 = getelementptr inbounds { i32, [1 x i64] }, ptr %r119, i32 0, i32 0
  store i32 1, ptr %r120
  %r121 = getelementptr inbounds { i32, [1 x i64] }, ptr %r119, i32 0, i32 1
  %r122 = getelementptr inbounds { ptr }, ptr %r121, i32 0, i32 0
  store ptr %r116, ptr %r122
  br label %if.cont.29

if.cont.29:
  %r123 = phi ptr [ %r107, %if.then.27 ], [ %r119, %if.else.28 ]
  br label %if.cont.13
}

define internal i1 @std.str.strEndsWith(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca i32
  %r10 = alloca i32
  %r17 = alloca i32
  %r18 = alloca i32
  %r19 = alloca ptr
  %r20 = alloca i1
  %r21 = alloca ptr
  %r31 = alloca i32
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @gs_strlen(ptr %r3)
  %r5 = trunc i64 %r4 to i32
  store i32 %r5, ptr %r6
  %r7 = load ptr, ptr %r2
  %r8 = call i64 @gs_strlen(ptr %r7)
  %r9 = trunc i64 %r8 to i32
  store i32 %r9, ptr %r10
  %r11 = load i32, ptr %r10
  %r12 = load i32, ptr %r6
  %r13 = icmp sgt i32 %r11, %r12
  br i1 %r13, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r14 = load i32, ptr %r6
  %r15 = load i32, ptr %r10
  %r16 = sub i32 %r14, %r15
  store i32 %r16, ptr %r17
  store i32 0, ptr %r18
  store ptr %r18, ptr %r19
  store i1 true, ptr %r20
  store ptr %r20, ptr %r21
  br label %while.cond.4

if.cont.3:
  %r56 = phi i1 [ false, %if.then.1 ], [ %r55, %while.end.6 ]
  ret i1 %r56

while.cond.4:
  %r22 = load ptr, ptr %r19
  %r23 = load i32, ptr %r22
  %r24 = load i32, ptr %r10
  %r25 = icmp slt i32 %r23, %r24
  br i1 %r25, label %and.rhs.7, label %and.end.8

while.body.5:
  %r29 = load ptr, ptr %r19
  %r30 = load i32, ptr %r29
  store i32 %r30, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = load i32, ptr %r17
  %r34 = load i32, ptr %r31
  %r35 = add i32 %r33, %r34
  %r36 = icmp slt i32 %r35, 0
  br i1 %r36, label %str.oob_trap.9, label %str.ok.10

while.end.6:
  %r54 = load ptr, ptr %r21
  %r55 = load i1, ptr %r54
  br label %if.cont.3

and.rhs.7:
  %r26 = load ptr, ptr %r21
  %r27 = load i1, ptr %r26
  br label %and.end.8

and.end.8:
  %r28 = phi i1 [ false, %while.cond.4 ], [ %r27, %and.rhs.7 ]
  br i1 %r28, label %while.body.5, label %while.end.6

str.oob_trap.9:
  call void @gs_bounds_fail(i32 %r35, i32 0)
  unreachable

str.ok.10:
  %r37 = sext i32 %r35 to i64
  %r38 = getelementptr i8, ptr %r32, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i32
  %r41 = load ptr, ptr %r2
  %r42 = load i32, ptr %r31
  %r43 = icmp slt i32 %r42, 0
  br i1 %r43, label %str.oob_trap.11, label %str.ok.12

str.oob_trap.11:
  call void @gs_bounds_fail(i32 %r42, i32 0)
  unreachable

str.ok.12:
  %r44 = sext i32 %r42 to i64
  %r45 = getelementptr i8, ptr %r41, i64 %r44
  %r46 = load i8, ptr %r45
  %r47 = zext i8 %r46 to i32
  %r48 = icmp ne i32 %r40, %r47
  br i1 %r48, label %if.then.13, label %if.else.14

if.then.13:
  %r49 = load ptr, ptr %r21
  store i1 false, ptr %r49
  br label %if.cont.15

if.else.14:
  br label %if.cont.15

if.cont.15:
  %r50 = phi i8 [ 0, %if.then.13 ], [ 0, %if.else.14 ]
  %r51 = load ptr, ptr %r19
  %r52 = load i32, ptr %r31
  %r53 = add i32 %r52, 1
  store i32 %r53, ptr %r51
  br label %while.cond.4
}

define internal i32 @std.str.strHash(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r5 = alloca i32
  %r6 = alloca i32
  %r7 = alloca ptr
  %r8 = alloca i32
  %r9 = alloca ptr
  %r16 = alloca i32
  %r28 = alloca i32
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @gs_strlen(ptr %r2)
  %r4 = trunc i64 %r3 to i32
  store i32 %r4, ptr %r5
  store i32 5381, ptr %r6
  store ptr %r6, ptr %r7
  store i32 0, ptr %r8
  store ptr %r8, ptr %r9
  br label %while.cond.1

while.cond.1:
  %r10 = load ptr, ptr %r9
  %r11 = load i32, ptr %r10
  %r12 = load i32, ptr %r5
  %r13 = icmp slt i32 %r11, %r12
  br i1 %r13, label %while.body.2, label %while.end.3

while.body.2:
  %r14 = load ptr, ptr %r9
  %r15 = load i32, ptr %r14
  store i32 %r15, ptr %r16
  %r17 = load ptr, ptr %r7
  %r18 = load i32, ptr %r17
  %r19 = mul i32 %r18, 33
  %r20 = load ptr, ptr %r1
  %r21 = load i32, ptr %r16
  %r22 = icmp slt i32 %r21, 0
  br i1 %r22, label %str.oob_trap.4, label %str.ok.5

while.end.3:
  %r35 = load ptr, ptr %r7
  %r36 = load i32, ptr %r35
  %r37 = and i32 %r36, 2147483647
  ret i32 %r37

str.oob_trap.4:
  call void @gs_bounds_fail(i32 %r21, i32 0)
  unreachable

str.ok.5:
  %r23 = sext i32 %r21 to i64
  %r24 = getelementptr i8, ptr %r20, i64 %r23
  %r25 = load i8, ptr %r24
  %r26 = zext i8 %r25 to i32
  %r27 = xor i32 %r19, %r26
  store i32 %r27, ptr %r28
  %r29 = load ptr, ptr %r7
  %r30 = load i32, ptr %r28
  %r31 = and i32 %r30, 2147483647
  store i32 %r31, ptr %r29
  %r32 = load ptr, ptr %r9
  %r33 = load i32, ptr %r16
  %r34 = add i32 %r33, 1
  store i32 %r34, ptr %r32
  br label %while.cond.1
}

define internal ptr @std.str.strIndexOfByte(ptr %arg0, i32 %arg1, i32 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i32
  %r3 = alloca i32
  %r7 = alloca i32
  %r12 = alloca i32
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r26 = alloca i32
  store ptr %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  store i32 %arg2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call i64 @gs_strlen(ptr %r4)
  %r6 = trunc i64 %r5 to i32
  store i32 %r6, ptr %r7
  %r8 = load i32, ptr %r3
  %r9 = icmp slt i32 %r8, 0
  br i1 %r9, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r10 = load i32, ptr %r3
  br label %if.cont.3

if.cont.3:
  %r11 = phi i32 [ 0, %if.then.1 ], [ %r10, %if.else.2 ]
  store i32 %r11, ptr %r12
  store ptr %r12, ptr %r13
  %r14 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 -1, ptr %r14
  store ptr %r14, ptr %r15
  br label %while.cond.4

while.cond.4:
  %r16 = load ptr, ptr %r13
  %r17 = load i32, ptr %r16
  %r18 = load i32, ptr %r7
  %r19 = icmp slt i32 %r17, %r18
  br i1 %r19, label %and.rhs.7, label %and.end.8

while.body.5:
  %r24 = load ptr, ptr %r13
  %r25 = load i32, ptr %r24
  store i32 %r25, ptr %r26
  %r27 = load ptr, ptr %r1
  %r28 = load i32, ptr %r26
  %r29 = icmp slt i32 %r28, 0
  br i1 %r29, label %str.oob_trap.9, label %str.ok.10

while.end.6:
  %r42 = load ptr, ptr %r15
  %r43 = load i32, ptr %r42
  %r44 = icmp sge i32 %r43, 0
  br i1 %r44, label %if.then.14, label %if.else.15

and.rhs.7:
  %r20 = load ptr, ptr %r15
  %r21 = load i32, ptr %r20
  %r22 = icmp slt i32 %r21, 0
  br label %and.end.8

and.end.8:
  %r23 = phi i1 [ false, %while.cond.4 ], [ %r22, %and.rhs.7 ]
  br i1 %r23, label %while.body.5, label %while.end.6

str.oob_trap.9:
  call void @gs_bounds_fail(i32 %r28, i32 0)
  unreachable

str.ok.10:
  %r30 = sext i32 %r28 to i64
  %r31 = getelementptr i8, ptr %r27, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i32
  %r34 = load i32, ptr %r2
  %r35 = icmp eq i32 %r33, %r34
  br i1 %r35, label %if.then.11, label %if.else.12

if.then.11:
  %r36 = load ptr, ptr %r15
  %r37 = load i32, ptr %r26
  store i32 %r37, ptr %r36
  br label %if.cont.13

if.else.12:
  %r38 = load ptr, ptr %r13
  %r39 = load i32, ptr %r26
  %r40 = add i32 %r39, 1
  store i32 %r40, ptr %r38
  br label %if.cont.13

if.cont.13:
  %r41 = phi i8 [ 0, %if.then.11 ], [ 0, %if.else.12 ]
  br label %while.cond.4

if.then.14:
  %r45 = load ptr, ptr %r15
  %r46 = load i32, ptr %r45
  %r47 = call ptr @gc_alloc_atomic_uninit(i64 8)
  %r48 = getelementptr inbounds { i32, [1 x i32] }, ptr %r47, i32 0, i32 0
  store i32 1, ptr %r48
  %r49 = getelementptr inbounds { i32, [1 x i32] }, ptr %r47, i32 0, i32 1
  %r50 = getelementptr inbounds { i32 }, ptr %r49, i32 0, i32 0
  store i32 %r46, ptr %r50
  br label %if.cont.16

if.else.15:
  br label %if.cont.16

if.cont.16:
  %r51 = phi ptr [ %r47, %if.then.14 ], [ @.adt.tag.0, %if.else.15 ]
  ret ptr %r51
}

define internal i1 @std.str.strIsEmpty(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @gs_strlen(ptr %r2)
  %r4 = trunc i64 %r3 to i32
  %r5 = icmp eq i32 %r4, 0
  ret i1 %r5
}

define internal ptr @std.str.strJoin(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca { ptr, ptr, ptr }
  %r7 = alloca ptr
  %r8 = alloca i1
  %r9 = alloca ptr
  %r10 = alloca i1
  %r11 = alloca ptr
  %r22 = alloca ptr
  %r25 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r3, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @gc_alloc(i64 8)
  store ptr %r5, ptr %r6
  store ptr %r6, ptr %r7
  store i1 true, ptr %r8
  store ptr %r8, ptr %r9
  store i1 true, ptr %r10
  store ptr %r10, ptr %r11
  br label %while.cond.1

while.cond.1:
  %r12 = load ptr, ptr %r11
  %r13 = load i1, ptr %r12
  br i1 %r13, label %while.body.2, label %while.end.3

while.body.2:
  %r14 = load ptr, ptr %r7
  %r15 = load ptr, ptr %r14
  %r16 = getelementptr inbounds { i32, [2 x i32] }, ptr %r15, i32 0, i32 0
  %r17 = load i32, ptr %r16
  switch i32 %r17, label %sw.fail.7 [ i32 0, label %sw.arm.5 i32 1, label %sw.arm.6 ]

while.end.3:
  %r38 = load { ptr, ptr, ptr }, ptr %r4
  %r39 = call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r38, ptr null)
  ret ptr %r39

sw.cont.4:
  %r37 = phi i8 [ 0, %sw.arm.5 ], [ 0, %if.cont.10 ]
  br label %while.cond.1

sw.arm.5:
  %r18 = load ptr, ptr %r11
  store i1 false, ptr %r18
  br label %sw.cont.4

sw.arm.6:
  %r19 = getelementptr inbounds { i32, [2 x i32] }, ptr %r15, i32 0, i32 1
  %r20 = getelementptr inbounds { ptr, ptr }, ptr %r19, i32 0, i32 0
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %r22
  %r23 = getelementptr inbounds { ptr, ptr }, ptr %r19, i32 0, i32 1
  %r24 = load ptr, ptr %r23
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r9
  %r27 = load i1, ptr %r26
  %r28 = xor i1 %r27, true
  br i1 %r28, label %if.then.8, label %if.else.9

sw.fail.7:
  call void @gs_match_fail()
  unreachable

if.then.8:
  %r29 = load { ptr, ptr, ptr }, ptr %r4
  %r30 = load ptr, ptr %r2
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r29, ptr %r30, ptr null)
  br label %if.cont.10

if.else.9:
  %r31 = load ptr, ptr %r9
  store i1 false, ptr %r31
  br label %if.cont.10

if.cont.10:
  %r32 = phi i8 [ 0, %if.then.8 ], [ 0, %if.else.9 ]
  %r33 = load { ptr, ptr, ptr }, ptr %r4
  %r34 = load ptr, ptr %r22
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r33, ptr %r34, ptr null)
  %r35 = load ptr, ptr %r7
  %r36 = load ptr, ptr %r25
  store ptr %r36, ptr %r35
  br label %sw.cont.4
}

define internal ptr @std.str.strSplitChar(ptr %arg0, i8 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i8
  %r5 = alloca i32
  %r9 = alloca i32
  %r10 = alloca i32
  %r11 = alloca ptr
  %r12 = alloca i32
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r22 = alloca i32
  %r36 = alloca i1
  %r40 = alloca i32
  %r52 = alloca ptr
  store ptr %arg0, ptr %r1
  store i8 %arg1, ptr %r2
  %r3 = load i8, ptr %r2
  %r4 = zext i8 %r3 to i32
  store i32 %r4, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = call i64 @gs_strlen(ptr %r6)
  %r8 = trunc i64 %r7 to i32
  store i32 %r8, ptr %r9
  store i32 0, ptr %r10
  store ptr %r10, ptr %r11
  store i32 0, ptr %r12
  store ptr %r12, ptr %r13
  %r14 = call ptr @gc_alloc(i64 8)
  store ptr @.adt.tag.0, ptr %r14
  store ptr %r14, ptr %r15
  br label %while.cond.1

while.cond.1:
  %r16 = load ptr, ptr %r13
  %r17 = load i32, ptr %r16
  %r18 = load i32, ptr %r9
  %r19 = icmp sle i32 %r17, %r18
  br i1 %r19, label %while.body.2, label %while.end.3

while.body.2:
  %r20 = load ptr, ptr %r13
  %r21 = load i32, ptr %r20
  store i32 %r21, ptr %r22
  %r23 = load i32, ptr %r22
  %r24 = load i32, ptr %r9
  %r25 = icmp eq i32 %r23, %r24
  br i1 %r25, label %if.then.4, label %if.else.5

while.end.3:
  %r69 = load ptr, ptr %r15
  %r70 = load ptr, ptr %r69
  %r71 = call ptr @std.list.listRev_String(ptr %r70, ptr null)
  ret ptr %r71

if.then.4:
  br label %if.cont.6

if.else.5:
  %r26 = load ptr, ptr %r1
  %r27 = load i32, ptr %r22
  %r28 = icmp slt i32 %r27, 0
  br i1 %r28, label %str.oob_trap.7, label %str.ok.8

if.cont.6:
  %r35 = phi i1 [ true, %if.then.4 ], [ %r34, %str.ok.8 ]
  store i1 %r35, ptr %r36
  %r37 = load i1, ptr %r36
  br i1 %r37, label %if.then.9, label %if.else.10

str.oob_trap.7:
  call void @gs_bounds_fail(i32 %r27, i32 0)
  unreachable

str.ok.8:
  %r29 = sext i32 %r27 to i64
  %r30 = getelementptr i8, ptr %r26, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i32
  %r33 = load i32, ptr %r5
  %r34 = icmp eq i32 %r32, %r33
  br label %if.cont.6

if.then.9:
  %r38 = load ptr, ptr %r11
  %r39 = load i32, ptr %r38
  store i32 %r39, ptr %r40
  %r41 = load ptr, ptr %r1
  %r42 = load i32, ptr %r40
  %r43 = load i32, ptr %r22
  %r44 = load i32, ptr %r40
  %r45 = sub i32 %r43, %r44
  %r46 = sext i32 %r42 to i64
  %r47 = sext i32 %r45 to i64
  %r48 = add i64 %r47, 1
  %r49 = call ptr @gc_alloc_atomic_uninit(i64 %r48)
  %r50 = getelementptr i8, ptr %r41, i64 %r46
  call void @llvm.memcpy.p0.p0.i64(ptr %r49, ptr %r50, i64 %r47, i1 false)
  %r51 = getelementptr i8, ptr %r49, i64 %r47
  store i8 0, ptr %r51
  store ptr %r49, ptr %r52
  %r53 = load ptr, ptr %r15
  %r54 = load ptr, ptr %r52
  %r55 = load ptr, ptr %r15
  %r56 = load ptr, ptr %r55
  %r57 = call ptr @gc_alloc(i64 12)
  %r58 = getelementptr inbounds { i32, [2 x i32] }, ptr %r57, i32 0, i32 0
  store i32 1, ptr %r58
  %r59 = getelementptr inbounds { i32, [2 x i32] }, ptr %r57, i32 0, i32 1
  %r60 = getelementptr inbounds { ptr, ptr }, ptr %r59, i32 0, i32 0
  store ptr %r54, ptr %r60
  %r61 = getelementptr inbounds { ptr, ptr }, ptr %r59, i32 0, i32 1
  store ptr %r56, ptr %r61
  store ptr %r57, ptr %r53
  %r62 = load ptr, ptr %r11
  %r63 = load i32, ptr %r22
  %r64 = add i32 %r63, 1
  store i32 %r64, ptr %r62
  br label %if.cont.11

if.else.10:
  br label %if.cont.11

if.cont.11:
  %r65 = phi i8 [ 0, %if.then.9 ], [ 0, %if.else.10 ]
  %r66 = load ptr, ptr %r13
  %r67 = load i32, ptr %r22
  %r68 = add i32 %r67, 1
  store i32 %r68, ptr %r66
  br label %while.cond.1
}

define internal i1 @std.str.strStartsWith(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca i32
  %r10 = alloca i32
  %r14 = alloca i32
  %r15 = alloca ptr
  %r16 = alloca i1
  %r17 = alloca ptr
  %r27 = alloca i32
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @gs_strlen(ptr %r3)
  %r5 = trunc i64 %r4 to i32
  store i32 %r5, ptr %r6
  %r7 = load ptr, ptr %r2
  %r8 = call i64 @gs_strlen(ptr %r7)
  %r9 = trunc i64 %r8 to i32
  store i32 %r9, ptr %r10
  %r11 = load i32, ptr %r10
  %r12 = load i32, ptr %r6
  %r13 = icmp sgt i32 %r11, %r12
  br i1 %r13, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  store i32 0, ptr %r14
  store ptr %r14, ptr %r15
  store i1 true, ptr %r16
  store ptr %r16, ptr %r17
  br label %while.cond.4

if.cont.3:
  %r50 = phi i1 [ false, %if.then.1 ], [ %r49, %while.end.6 ]
  ret i1 %r50

while.cond.4:
  %r18 = load ptr, ptr %r15
  %r19 = load i32, ptr %r18
  %r20 = load i32, ptr %r10
  %r21 = icmp slt i32 %r19, %r20
  br i1 %r21, label %and.rhs.7, label %and.end.8

while.body.5:
  %r25 = load ptr, ptr %r15
  %r26 = load i32, ptr %r25
  store i32 %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = load i32, ptr %r27
  %r30 = icmp slt i32 %r29, 0
  br i1 %r30, label %str.oob_trap.9, label %str.ok.10

while.end.6:
  %r48 = load ptr, ptr %r17
  %r49 = load i1, ptr %r48
  br label %if.cont.3

and.rhs.7:
  %r22 = load ptr, ptr %r17
  %r23 = load i1, ptr %r22
  br label %and.end.8

and.end.8:
  %r24 = phi i1 [ false, %while.cond.4 ], [ %r23, %and.rhs.7 ]
  br i1 %r24, label %while.body.5, label %while.end.6

str.oob_trap.9:
  call void @gs_bounds_fail(i32 %r29, i32 0)
  unreachable

str.ok.10:
  %r31 = sext i32 %r29 to i64
  %r32 = getelementptr i8, ptr %r28, i64 %r31
  %r33 = load i8, ptr %r32
  %r34 = zext i8 %r33 to i32
  %r35 = load ptr, ptr %r2
  %r36 = load i32, ptr %r27
  %r37 = icmp slt i32 %r36, 0
  br i1 %r37, label %str.oob_trap.11, label %str.ok.12

str.oob_trap.11:
  call void @gs_bounds_fail(i32 %r36, i32 0)
  unreachable

str.ok.12:
  %r38 = sext i32 %r36 to i64
  %r39 = getelementptr i8, ptr %r35, i64 %r38
  %r40 = load i8, ptr %r39
  %r41 = zext i8 %r40 to i32
  %r42 = icmp ne i32 %r34, %r41
  br i1 %r42, label %if.then.13, label %if.else.14

if.then.13:
  %r43 = load ptr, ptr %r17
  store i1 false, ptr %r43
  br label %if.cont.15

if.else.14:
  br label %if.cont.15

if.cont.15:
  %r44 = phi i8 [ 0, %if.then.13 ], [ 0, %if.else.14 ]
  %r45 = load ptr, ptr %r15
  %r46 = load i32, ptr %r27
  %r47 = add i32 %r46, 1
  store i32 %r47, ptr %r45
  br label %while.cond.4
}

define internal ptr @std.str.strTrim(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r5 = alloca i32
  %r7 = alloca ptr
  %r28 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @gs_strlen(ptr %r2)
  %r4 = trunc i64 %r3 to i32
  store i32 %r4, ptr %r5
  %r6 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r6
  store ptr %r6, ptr %r7
  br label %while.cond.1

while.cond.1:
  %r8 = load ptr, ptr %r7
  %r9 = load i32, ptr %r8
  %r10 = load i32, ptr %r5
  %r11 = icmp slt i32 %r9, %r10
  br i1 %r11, label %and.rhs.4, label %and.end.5

while.body.2:
  %r22 = load ptr, ptr %r7
  %r23 = load ptr, ptr %r7
  %r24 = load i32, ptr %r23
  %r25 = add i32 %r24, 1
  store i32 %r25, ptr %r22
  br label %while.cond.1

while.end.3:
  %r26 = load i32, ptr %r5
  %r27 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 %r26, ptr %r27
  store ptr %r27, ptr %r28
  br label %while.cond.8

and.rhs.4:
  %r12 = load ptr, ptr %r1
  %r13 = load ptr, ptr %r7
  %r14 = load i32, ptr %r13
  %r15 = icmp slt i32 %r14, 0
  br i1 %r15, label %str.oob_trap.6, label %str.ok.7

and.end.5:
  %r21 = phi i1 [ false, %while.cond.1 ], [ %r20, %str.ok.7 ]
  br i1 %r21, label %while.body.2, label %while.end.3

str.oob_trap.6:
  call void @gs_bounds_fail(i32 %r14, i32 0)
  unreachable

str.ok.7:
  %r16 = sext i32 %r14 to i64
  %r17 = getelementptr i8, ptr %r12, i64 %r16
  %r18 = load i8, ptr %r17
  %r19 = zext i8 %r18 to i32
  %r20 = call i1 @std.char.isSpaceByte(i32 %r19, ptr null)
  br label %and.end.5

while.cond.8:
  %r29 = load ptr, ptr %r28
  %r30 = load i32, ptr %r29
  %r31 = load ptr, ptr %r7
  %r32 = load i32, ptr %r31
  %r33 = icmp sgt i32 %r30, %r32
  br i1 %r33, label %and.rhs.11, label %and.end.12

while.body.9:
  %r45 = load ptr, ptr %r28
  %r46 = load ptr, ptr %r28
  %r47 = load i32, ptr %r46
  %r48 = sub i32 %r47, 1
  store i32 %r48, ptr %r45
  br label %while.cond.8

while.end.10:
  %r49 = load ptr, ptr %r1
  %r50 = load ptr, ptr %r7
  %r51 = load i32, ptr %r50
  %r52 = load ptr, ptr %r28
  %r53 = load i32, ptr %r52
  %r54 = call i64 @gs_strlen(ptr %r49)
  %r55 = trunc i64 %r54 to i32
  %r56 = icmp slt i32 %r51, 0
  %r57 = icmp slt i32 %r53, %r51
  %r58 = icmp sgt i32 %r53, %r55
  %r59 = or i1 %r56, %r57
  %r60 = or i1 %r59, %r58
  br i1 %r60, label %sl.oob.15, label %sl.ok.16

and.rhs.11:
  %r34 = load ptr, ptr %r1
  %r35 = load ptr, ptr %r28
  %r36 = load i32, ptr %r35
  %r37 = sub i32 %r36, 1
  %r38 = icmp slt i32 %r37, 0
  br i1 %r38, label %str.oob_trap.13, label %str.ok.14

and.end.12:
  %r44 = phi i1 [ false, %while.cond.8 ], [ %r43, %str.ok.14 ]
  br i1 %r44, label %while.body.9, label %while.end.10

str.oob_trap.13:
  call void @gs_bounds_fail(i32 %r37, i32 0)
  unreachable

str.ok.14:
  %r39 = sext i32 %r37 to i64
  %r40 = getelementptr i8, ptr %r34, i64 %r39
  %r41 = load i8, ptr %r40
  %r42 = zext i8 %r41 to i32
  %r43 = call i1 @std.char.isSpaceByte(i32 %r42, ptr null)
  br label %and.end.12

sl.oob.15:
  call void @gs_bounds_fail(i32 %r53, i32 %r55)
  unreachable

sl.ok.16:
  %r61 = sext i32 %r51 to i64
  %r62 = sext i32 %r53 to i64
  %r63 = sub i64 %r62, %r61
  %r64 = add i64 %r63, 1
  %r65 = call ptr @gc_alloc_atomic_uninit(i64 %r64)
  %r66 = getelementptr i8, ptr %r49, i64 %r61
  call void @llvm.memcpy.p0.p0.i64(ptr %r65, ptr %r66, i64 %r63, i1 false)
  %r67 = getelementptr i8, ptr %r65, i64 %r63
  store i8 0, ptr %r67
  ret ptr %r65
}


