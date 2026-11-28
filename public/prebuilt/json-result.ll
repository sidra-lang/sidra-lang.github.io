; ModuleID = 'geisha_module'
source_filename = "geisha_module"
target datalayout = "e-m:e-p:32:32-p10:8:8-p20:8:8-i64:64-n32:64-S128-ni:1:10:20"
target triple = "wasm32-unknown-unknown"

@__gs_argc = internal global i32 0
@__gs_argv = internal global ptr null
@__gval_std.codec.value = internal global { ptr } zeroinitializer
@__gval_std.codec.isNull = internal global { ptr } zeroinitializer
@__gval_std.codec.bool = internal global { ptr } zeroinitializer
@__gval_std.codec.i64 = internal global { ptr } zeroinitializer
@__gval_std.codec.int = internal global { ptr } zeroinitializer
@__gval_std.codec.float = internal global { ptr } zeroinitializer
@__gval_std.codec.str = internal global { ptr } zeroinitializer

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

@.cls.0 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.value.inner.closure..tmp3132, i32 0, {} zeroinitializer }, align 8
@.cls.1 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.isNull.inner.closure..tmp3435, i32 0, {} zeroinitializer }, align 8
@.cls.2 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.bool.inner.closure..tmp3738, i32 0, {} zeroinitializer }, align 8
@.cls.3 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.i64.inner.closure..tmp4041, i32 0, {} zeroinitializer }, align 8
@.cls.4 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.int.inner.closure..tmp4344, i32 0, {} zeroinitializer }, align 8
@.cls.5 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.float.inner.closure..tmp4647, i32 0, {} zeroinitializer }, align 8
@.cls.6 = private unnamed_addr constant { ptr, i32, {} } { ptr @std.codec.str.inner.closure..tmp4950, i32 0, {} zeroinitializer }, align 8
@.str.0 = private unnamed_addr constant [95 x i8] c"{\22varietal\22:\22Panama Gesha\22,\22lot\22:2,\22notes\22:[\22jasmine\22,\22bergamot\22,\22white peach\22],\22clarity\22:100}\00", align 1
@.str.1 = private unnamed_addr constant [25 x i8] c"Parsed & formatted JSON:\00", align 1
@.str.2 = private unnamed_addr constant [19 x i8] c"JSON parse error: \00", align 1
@.str.3 = private unnamed_addr constant [42 x i8] c"-----------------------------------------\00", align 1
@.str.4 = private unnamed_addr constant [3 x i8] c"15\00", align 1
@.str.5 = private unnamed_addr constant [4 x i8] c"240\00", align 1
@.str.6 = private unnamed_addr constant [32 x i8] c"Pour-over ratio (15g -> 240g): \00", align 1
@.str.7 = private unnamed_addr constant [9 x i8] c"% (1:16)\00", align 1
@.str.8 = private unnamed_addr constant [8 x i8] c"Error: \00", align 1
@.str.9 = private unnamed_addr constant [4 x i8] c"abc\00", align 1
@.str.10 = private unnamed_addr constant [13 x i8] c"Unexpected: \00", align 1
@.str.11 = private unnamed_addr constant [32 x i8] c"Handled invalid input via `?`: \00", align 1
@.str.12 = private unnamed_addr constant [22 x i8] c"dose must be positive\00", align 1
@.str.13 = private unnamed_addr constant [12 x i8] c"-2147483648\00", align 1
@.str.14 = private unnamed_addr constant [2 x i8] c"$\00", align 1
@.str.15 = private unnamed_addr constant [20 x i8] c"expected bool, got \00", align 1
@.str.16 = private unnamed_addr constant [22 x i8] c"expected number, got \00", align 1
@.str.17 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.str.18 = private unnamed_addr constant [19 x i8] c"expected int, got \00", align 1
@.str.19 = private unnamed_addr constant [20 x i8] c"expected null, got \00", align 1
@.adt.tag.0 = private unnamed_addr constant { i32 } { i32 0 }, align 4
@.str.20 = private unnamed_addr constant [2 x i8] c".\00", align 1
@.str.21 = private unnamed_addr constant [22 x i8] c"expected string, got \00", align 1
@.str.22 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.23 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.24 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.25 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.26 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.27 = private unnamed_addr constant [6 x i8] c"array\00", align 1
@.str.28 = private unnamed_addr constant [7 x i8] c"object\00", align 1
@.str.29 = private unnamed_addr constant [3 x i8] c"\5C\22\00", align 1
@.str.30 = private unnamed_addr constant [3 x i8] c"\5C\5C\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c"\5Cb\00", align 1
@.str.32 = private unnamed_addr constant [3 x i8] c"\5Cf\00", align 1
@.str.33 = private unnamed_addr constant [3 x i8] c"\5Cn\00", align 1
@.str.34 = private unnamed_addr constant [3 x i8] c"\5Cr\00", align 1
@.str.35 = private unnamed_addr constant [3 x i8] c"\5Ct\00", align 1
@.str.36 = private unnamed_addr constant [5 x i8] c"\5Cu00\00", align 1
@.str.37 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.38 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.39 = private unnamed_addr constant [3 x i8] c"[]\00", align 1
@.str.40 = private unnamed_addr constant [3 x i8] c"{}\00", align 1
@.str.41 = private unnamed_addr constant [33 x i8] c"unexpected EOF while expecting '\00", align 1
@.str.42 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@.str.43 = private unnamed_addr constant [11 x i8] c"expected '\00", align 1
@.str.44 = private unnamed_addr constant [11 x i8] c"' at byte \00", align 1
@.str.45 = private unnamed_addr constant [46 x i8] c"trailing characters after JSON value at byte \00", align 1
@.str.46 = private unnamed_addr constant [1 x i8] c"\00", align 1
@.str.47 = private unnamed_addr constant [43 x i8] c"expected ',' or ']' in JSON array at byte \00", align 1
@.str.48 = private unnamed_addr constant [29 x i8] c"invalid JSON number at byte \00", align 1
@.str.49 = private unnamed_addr constant [39 x i8] c"expected ':' after object key at byte \00", align 1
@.str.50 = private unnamed_addr constant [44 x i8] c"expected ',' or '}' in JSON object at byte \00", align 1
@.str.51 = private unnamed_addr constant [22 x i8] c"expected '\22' at byte \00", align 1
@.str.52 = private unnamed_addr constant [25 x i8] c"unterminated JSON string\00", align 1
@.str.53 = private unnamed_addr constant [43 x i8] c"unescaped control character in JSON string\00", align 1
@.str.54 = private unnamed_addr constant [44 x i8] c"expected low surrogate after high surrogate\00", align 1
@.str.55 = private unnamed_addr constant [29 x i8] c"invalid low surrogate escape\00", align 1
@.str.56 = private unnamed_addr constant [39 x i8] c"invalid escape sequence in JSON string\00", align 1
@.str.57 = private unnamed_addr constant [32 x i8] c"JSON nesting depth exceeded 128\00", align 1
@.str.58 = private unnamed_addr constant [23 x i8] c"unexpected EOF in JSON\00", align 1
@.str.59 = private unnamed_addr constant [38 x i8] c"unexpected character in JSON at byte \00", align 1
@.str.60 = private unnamed_addr constant [35 x i8] c"invalid \5CuXXXX hex escape at byte \00", align 1
@.str.61 = private unnamed_addr constant [4 x i8] c"NaN\00", align 1
@.str.62 = private unnamed_addr constant [5 x i8] c"-inf\00", align 1
@.str.63 = private unnamed_addr constant [4 x i8] c"inf\00", align 1
@.str.64 = private unnamed_addr constant [3 x i8] c"0x\00", align 1
@.str.65 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.66 = private unnamed_addr constant [21 x i8] c"-9223372036854775808\00", align 1
@.str.67 = private unnamed_addr constant [19 x i8] c"empty float string\00", align 1
@.str.68 = private unnamed_addr constant [16 x i8] c"invalid float: \00", align 1
@.str.69 = private unnamed_addr constant [19 x i8] c"integer overflow: \00", align 1
@.str.70 = private unnamed_addr constant [21 x i8] c"empty integer string\00", align 1
@.str.71 = private unnamed_addr constant [18 x i8] c"invalid integer: \00", align 1

define void @__geisha_init() nounwind "wasm-export-name"="__geisha_init" {
entry:
  %r2 = alloca ptr
  %r6 = alloca ptr
  %r10 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca ptr
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca ptr
  %r37 = alloca ptr
  %r43 = alloca ptr
  %r59 = alloca i32
  %r79 = alloca ptr
  %r95 = alloca i32
  %r108 = alloca ptr
  %r1 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.value, i32 0, i32 0
  call void @gc_register_root(ptr %r1)
  store ptr @.cls.0, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = insertvalue { ptr } undef, ptr %r3, 0
  store { ptr } %r4, ptr @__gval_std.codec.value
  %r5 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.isNull, i32 0, i32 0
  call void @gc_register_root(ptr %r5)
  store ptr @.cls.1, ptr %r6
  %r7 = load ptr, ptr %r6
  %r8 = insertvalue { ptr } undef, ptr %r7, 0
  store { ptr } %r8, ptr @__gval_std.codec.isNull
  %r9 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.bool, i32 0, i32 0
  call void @gc_register_root(ptr %r9)
  store ptr @.cls.2, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = insertvalue { ptr } undef, ptr %r11, 0
  store { ptr } %r12, ptr @__gval_std.codec.bool
  %r13 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.i64, i32 0, i32 0
  call void @gc_register_root(ptr %r13)
  store ptr @.cls.3, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = insertvalue { ptr } undef, ptr %r15, 0
  store { ptr } %r16, ptr @__gval_std.codec.i64
  %r17 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.int, i32 0, i32 0
  call void @gc_register_root(ptr %r17)
  store ptr @.cls.4, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = insertvalue { ptr } undef, ptr %r19, 0
  store { ptr } %r20, ptr @__gval_std.codec.int
  %r21 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.float, i32 0, i32 0
  call void @gc_register_root(ptr %r21)
  store ptr @.cls.5, ptr %r22
  %r23 = load ptr, ptr %r22
  %r24 = insertvalue { ptr } undef, ptr %r23, 0
  store { ptr } %r24, ptr @__gval_std.codec.float
  %r25 = getelementptr inbounds { ptr }, ptr @__gval_std.codec.str, i32 0, i32 0
  call void @gc_register_root(ptr %r25)
  store ptr @.cls.6, ptr %r26
  %r27 = load ptr, ptr %r26
  %r28 = insertvalue { ptr } undef, ptr %r27, 0
  store { ptr } %r28, ptr @__gval_std.codec.str
  store ptr @.str.0, ptr %r29
  %r30 = load ptr, ptr %r29
  %r31 = call ptr @std.json.parse(ptr %r30, ptr null)
  %r32 = getelementptr inbounds { i32, [1 x i32] }, ptr %r31, i32 0, i32 0
  %r33 = load i32, ptr %r32
  switch i32 %r33, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r52 = phi i8 [ 0, %sw.arm.2 ], [ 0, %sw.arm.3 ]
  call void @printLn(ptr @.str.3, ptr null)
  %r53 = call ptr @computeExtractionYield(ptr @.str.4, ptr @.str.5, ptr null)
  %r54 = getelementptr inbounds { i32, [1 x i32] }, ptr %r53, i32 0, i32 0
  %r55 = load i32, ptr %r54
  switch i32 %r55, label %sw.fail.8 [ i32 0, label %sw.arm.6 i32 1, label %sw.arm.7 ]

sw.arm.2:
  %r34 = getelementptr inbounds { i32, [1 x i32] }, ptr %r31, i32 0, i32 1
  %r35 = getelementptr inbounds { ptr }, ptr %r34, i32 0, i32 0
  %r36 = load ptr, ptr %r35
  store ptr %r36, ptr %r37
  call void @printLn(ptr @.str.1, ptr null)
  %r38 = load ptr, ptr %r37
  %r39 = call ptr @std.json.stringifyPretty(ptr %r38, ptr null)
  call void @printLn(ptr %r39, ptr null)
  br label %sw.cont.1

sw.arm.3:
  %r40 = getelementptr inbounds { i32, [1 x i32] }, ptr %r31, i32 0, i32 1
  %r41 = getelementptr inbounds { ptr }, ptr %r40, i32 0, i32 0
  %r42 = load ptr, ptr %r41
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r43
  %r45 = call i64 @gs_strlen(ptr @.str.2)
  %r46 = call i64 @gs_strlen(ptr %r44)
  %r47 = add i64 %r45, %r46
  %r48 = add i64 %r47, 1
  %r49 = call ptr @gc_alloc_atomic_uninit(i64 %r48)
  call void @llvm.memcpy.p0.p0.i64(ptr %r49, ptr @.str.2, i64 %r45, i1 false)
  %r50 = getelementptr i8, ptr %r49, i64 %r45
  call void @llvm.memcpy.p0.p0.i64(ptr %r50, ptr %r44, i64 %r46, i1 false)
  %r51 = getelementptr i8, ptr %r49, i64 %r47
  store i8 0, ptr %r51
  call void @printLn(ptr %r49, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable

sw.cont.5:
  %r88 = phi i8 [ 0, %sw.arm.6 ], [ 0, %sw.arm.7 ]
  %r89 = call ptr @computeExtractionYield(ptr @.str.9, ptr @.str.5, ptr null)
  %r90 = getelementptr inbounds { i32, [1 x i32] }, ptr %r89, i32 0, i32 0
  %r91 = load i32, ptr %r90
  switch i32 %r91, label %sw.fail.12 [ i32 0, label %sw.arm.10 i32 1, label %sw.arm.11 ]

sw.arm.6:
  %r56 = getelementptr inbounds { i32, [1 x i32] }, ptr %r53, i32 0, i32 1
  %r57 = getelementptr inbounds { i32 }, ptr %r56, i32 0, i32 0
  %r58 = load i32, ptr %r57
  store i32 %r58, ptr %r59
  %r60 = load i32, ptr %r59
  %r61 = call ptr @std.str.intToStr(i32 %r60, ptr null)
  %r62 = call i64 @gs_strlen(ptr @.str.6)
  %r63 = call i64 @gs_strlen(ptr %r61)
  %r64 = add i64 %r62, %r63
  %r65 = add i64 %r64, 1
  %r66 = call ptr @gc_alloc_atomic_uninit(i64 %r65)
  call void @llvm.memcpy.p0.p0.i64(ptr %r66, ptr @.str.6, i64 %r62, i1 false)
  %r67 = getelementptr i8, ptr %r66, i64 %r62
  call void @llvm.memcpy.p0.p0.i64(ptr %r67, ptr %r61, i64 %r63, i1 false)
  %r68 = getelementptr i8, ptr %r66, i64 %r64
  store i8 0, ptr %r68
  %r69 = call i64 @gs_strlen(ptr %r66)
  %r70 = call i64 @gs_strlen(ptr @.str.7)
  %r71 = add i64 %r69, %r70
  %r72 = add i64 %r71, 1
  %r73 = call ptr @gc_alloc_atomic_uninit(i64 %r72)
  call void @llvm.memcpy.p0.p0.i64(ptr %r73, ptr %r66, i64 %r69, i1 false)
  %r74 = getelementptr i8, ptr %r73, i64 %r69
  call void @llvm.memcpy.p0.p0.i64(ptr %r74, ptr @.str.7, i64 %r70, i1 false)
  %r75 = getelementptr i8, ptr %r73, i64 %r71
  store i8 0, ptr %r75
  call void @printLn(ptr %r73, ptr null)
  br label %sw.cont.5

sw.arm.7:
  %r76 = getelementptr inbounds { i32, [1 x i32] }, ptr %r53, i32 0, i32 1
  %r77 = getelementptr inbounds { ptr }, ptr %r76, i32 0, i32 0
  %r78 = load ptr, ptr %r77
  store ptr %r78, ptr %r79
  %r80 = load ptr, ptr %r79
  %r81 = call i64 @gs_strlen(ptr @.str.8)
  %r82 = call i64 @gs_strlen(ptr %r80)
  %r83 = add i64 %r81, %r82
  %r84 = add i64 %r83, 1
  %r85 = call ptr @gc_alloc_atomic_uninit(i64 %r84)
  call void @llvm.memcpy.p0.p0.i64(ptr %r85, ptr @.str.8, i64 %r81, i1 false)
  %r86 = getelementptr i8, ptr %r85, i64 %r81
  call void @llvm.memcpy.p0.p0.i64(ptr %r86, ptr %r80, i64 %r82, i1 false)
  %r87 = getelementptr i8, ptr %r85, i64 %r83
  store i8 0, ptr %r87
  call void @printLn(ptr %r85, ptr null)
  br label %sw.cont.5

sw.fail.8:
  call void @gs_match_fail()
  unreachable

sw.cont.9:
  %r117 = phi i8 [ 0, %sw.arm.10 ], [ 0, %sw.arm.11 ]
  ret void

sw.arm.10:
  %r92 = getelementptr inbounds { i32, [1 x i32] }, ptr %r89, i32 0, i32 1
  %r93 = getelementptr inbounds { i32 }, ptr %r92, i32 0, i32 0
  %r94 = load i32, ptr %r93
  store i32 %r94, ptr %r95
  %r96 = load i32, ptr %r95
  %r97 = call ptr @std.str.intToStr(i32 %r96, ptr null)
  %r98 = call i64 @gs_strlen(ptr @.str.10)
  %r99 = call i64 @gs_strlen(ptr %r97)
  %r100 = add i64 %r98, %r99
  %r101 = add i64 %r100, 1
  %r102 = call ptr @gc_alloc_atomic_uninit(i64 %r101)
  call void @llvm.memcpy.p0.p0.i64(ptr %r102, ptr @.str.10, i64 %r98, i1 false)
  %r103 = getelementptr i8, ptr %r102, i64 %r98
  call void @llvm.memcpy.p0.p0.i64(ptr %r103, ptr %r97, i64 %r99, i1 false)
  %r104 = getelementptr i8, ptr %r102, i64 %r100
  store i8 0, ptr %r104
  call void @printLn(ptr %r102, ptr null)
  br label %sw.cont.9

sw.arm.11:
  %r105 = getelementptr inbounds { i32, [1 x i32] }, ptr %r89, i32 0, i32 1
  %r106 = getelementptr inbounds { ptr }, ptr %r105, i32 0, i32 0
  %r107 = load ptr, ptr %r106
  store ptr %r107, ptr %r108
  %r109 = load ptr, ptr %r108
  %r110 = call i64 @gs_strlen(ptr @.str.11)
  %r111 = call i64 @gs_strlen(ptr %r109)
  %r112 = add i64 %r110, %r111
  %r113 = add i64 %r112, 1
  %r114 = call ptr @gc_alloc_atomic_uninit(i64 %r113)
  call void @llvm.memcpy.p0.p0.i64(ptr %r114, ptr @.str.11, i64 %r110, i1 false)
  %r115 = getelementptr i8, ptr %r114, i64 %r110
  call void @llvm.memcpy.p0.p0.i64(ptr %r115, ptr %r109, i64 %r111, i1 false)
  %r116 = getelementptr i8, ptr %r114, i64 %r112
  store i8 0, ptr %r116
  call void @printLn(ptr %r114, ptr null)
  br label %sw.cont.9

sw.fail.12:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @"__inst_std$codec$Encode_Bool_std.codec.encode"(i1 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i1
  store i1 %arg0, ptr %r1
  %r2 = load i1, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 1, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { i1 }, ptr %r5, i32 0, i32 0
  store i1 %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @"__inst_std$codec$Encode_Float_std.codec.encode"(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 3, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  store double %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @"__inst_std$codec$Encode_Int64_std.codec.encode"(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 2, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { i64 }, ptr %r5, i32 0, i32 0
  store i64 %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @"__inst_std$codec$Encode_Int_std.codec.encode"(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = sext i32 %r2 to i64
  %r4 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r4, i32 0, i32 0
  store i32 2, ptr %r5
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r4, i32 0, i32 1
  %r7 = getelementptr inbounds { i64 }, ptr %r6, i32 0, i32 0
  store i64 %r3, ptr %r7
  ret ptr %r4
}

define internal ptr @"__inst_std$codec$Encode_String_std.codec.encode"(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @gc_alloc(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 4, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr }, ptr %r5, i32 0, i32 0
  store ptr %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @"__inst_std$codec$Encode_std$codec$Value_std.codec.encode"(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  ret ptr %r2
}

define ptr @computeExtractionYield(ptr %arg0, ptr %arg1, ptr %fvs) nounwind "wasm-export-name"="computeExtractionYield" {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca ptr
  %r19 = alloca i32
  %r21 = alloca i32
  %r29 = alloca ptr
  %r38 = alloca i32
  %r40 = alloca i32
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @std.str.parseInt(ptr %r3, ptr null)
  %r5 = getelementptr inbounds { i32, [1 x i32] }, ptr %r4, i32 0, i32 0
  %r6 = load i32, ptr %r5
  switch i32 %r6, label %sw.fail.4 [ i32 1, label %sw.arm.2 i32 0, label %sw.arm.3 ]

sw.cont.1:
  %r62 = phi ptr [ %r12, %sw.arm.2 ], [ %r61, %sw.cont.5 ]
  ret ptr %r62

sw.arm.2:
  %r7 = getelementptr inbounds { i32, [1 x i32] }, ptr %r4, i32 0, i32 1
  %r8 = getelementptr inbounds { ptr }, ptr %r7, i32 0, i32 0
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call ptr @gc_alloc(i64 8)
  %r13 = getelementptr inbounds { i32, [1 x i32] }, ptr %r12, i32 0, i32 0
  store i32 1, ptr %r13
  %r14 = getelementptr inbounds { i32, [1 x i32] }, ptr %r12, i32 0, i32 1
  %r15 = getelementptr inbounds { ptr }, ptr %r14, i32 0, i32 0
  store ptr %r11, ptr %r15
  br label %sw.cont.1

sw.arm.3:
  %r16 = getelementptr inbounds { i32, [1 x i32] }, ptr %r4, i32 0, i32 1
  %r17 = getelementptr inbounds { i32 }, ptr %r16, i32 0, i32 0
  %r18 = load i32, ptr %r17
  store i32 %r18, ptr %r19
  %r20 = load i32, ptr %r19
  store i32 %r20, ptr %r21
  %r22 = load ptr, ptr %r2
  %r23 = call ptr @std.str.parseInt(ptr %r22, ptr null)
  %r24 = getelementptr inbounds { i32, [1 x i32] }, ptr %r23, i32 0, i32 0
  %r25 = load i32, ptr %r24
  switch i32 %r25, label %sw.fail.8 [ i32 1, label %sw.arm.6 i32 0, label %sw.arm.7 ]

sw.fail.4:
  call void @gs_match_fail()
  unreachable

sw.cont.5:
  %r61 = phi ptr [ %r31, %sw.arm.6 ], [ %r60, %if.cont.11 ]
  br label %sw.cont.1

sw.arm.6:
  %r26 = getelementptr inbounds { i32, [1 x i32] }, ptr %r23, i32 0, i32 1
  %r27 = getelementptr inbounds { ptr }, ptr %r26, i32 0, i32 0
  %r28 = load ptr, ptr %r27
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r29
  %r31 = call ptr @gc_alloc(i64 8)
  %r32 = getelementptr inbounds { i32, [1 x i32] }, ptr %r31, i32 0, i32 0
  store i32 1, ptr %r32
  %r33 = getelementptr inbounds { i32, [1 x i32] }, ptr %r31, i32 0, i32 1
  %r34 = getelementptr inbounds { ptr }, ptr %r33, i32 0, i32 0
  store ptr %r30, ptr %r34
  br label %sw.cont.5

sw.arm.7:
  %r35 = getelementptr inbounds { i32, [1 x i32] }, ptr %r23, i32 0, i32 1
  %r36 = getelementptr inbounds { i32 }, ptr %r35, i32 0, i32 0
  %r37 = load i32, ptr %r36
  store i32 %r37, ptr %r38
  %r39 = load i32, ptr %r38
  store i32 %r39, ptr %r40
  %r41 = load i32, ptr %r21
  %r42 = icmp sle i32 %r41, 0
  br i1 %r42, label %if.then.9, label %if.else.10

sw.fail.8:
  call void @gs_match_fail()
  unreachable

if.then.9:
  %r43 = call ptr @gc_alloc(i64 8)
  %r44 = getelementptr inbounds { i32, [1 x i32] }, ptr %r43, i32 0, i32 0
  store i32 1, ptr %r44
  %r45 = getelementptr inbounds { i32, [1 x i32] }, ptr %r43, i32 0, i32 1
  %r46 = getelementptr inbounds { ptr }, ptr %r45, i32 0, i32 0
  store ptr @.str.12, ptr %r46
  br label %if.cont.11

if.else.10:
  %r47 = load i32, ptr %r40
  %r48 = mul i32 %r47, 100
  %r49 = load i32, ptr %r21
  %r50 = icmp eq i32 %r49, 0
  br i1 %r50, label %div.zero.12, label %div.nonzero.13

if.cont.11:
  %r60 = phi ptr [ %r43, %if.then.9 ], [ %r56, %div.done.16 ]
  br label %sw.cont.5

div.zero.12:
  call void @gs_div_zero_fail()
  unreachable

div.nonzero.13:
  %r51 = icmp eq i32 %r48, -2147483648
  %r52 = icmp eq i32 %r49, -1
  %r53 = and i1 %r51, %r52
  br i1 %r53, label %div.ov.14, label %div.normal.15

div.ov.14:
  br label %div.done.16

div.normal.15:
  %r54 = sdiv i32 %r48, %r49
  br label %div.done.16

div.done.16:
  %r55 = phi i32 [ -2147483648, %div.ov.14 ], [ %r54, %div.normal.15 ]
  %r56 = call ptr @gc_alloc_atomic_uninit(i64 8)
  %r57 = getelementptr inbounds { i32, [1 x i32] }, ptr %r56, i32 0, i32 0
  store i32 0, ptr %r57
  %r58 = getelementptr inbounds { i32, [1 x i32] }, ptr %r56, i32 0, i32 1
  %r59 = getelementptr inbounds { i32 }, ptr %r58, i32 0, i32 0
  store i32 %r55, ptr %r59
  br label %if.cont.11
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
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r9, ptr @.str.13, ptr null)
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

define internal ptr @std.codec.array(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @gc_alloc(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 5, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr }, ptr %r5, i32 0, i32 0
  store ptr %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.bool.inner.closure..tmp3738(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r9 = alloca i1
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  br label %match.test.3

match.cont.1:
  %r29 = phi ptr [ %r11, %pat.ctor.ok.5 ], [ %r25, %match.test.4 ]
  ret ptr %r29

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  %r5 = icmp eq i32 %r4, 1
  br i1 %r5, label %pat.ctor.ok.5, label %match.test.4

match.test.4:
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @std.codec.valueTypeName(ptr %r15, ptr null)
  %r17 = call i64 @gs_strlen(ptr @.str.15)
  %r18 = call i64 @gs_strlen(ptr %r16)
  %r19 = add i64 %r17, %r18
  %r20 = add i64 %r19, 1
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 %r20)
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr @.str.15, i64 %r17, i1 false)
  %r22 = getelementptr i8, ptr %r21, i64 %r17
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r16, i64 %r18, i1 false)
  %r23 = getelementptr i8, ptr %r21, i64 %r19
  store i8 0, ptr %r23
  %r24 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r21, ptr null)
  %r25 = call ptr @gc_alloc(i64 12)
  %r26 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 0
  store i32 1, ptr %r26
  %r27 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 1
  %r28 = getelementptr inbounds { { ptr, ptr } }, ptr %r27, i32 0, i32 0
  store { ptr, ptr } %r24, ptr %r28
  br label %match.cont.1

pat.ctor.ok.5:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r7 = getelementptr inbounds { i1 }, ptr %r6, i32 0, i32 0
  %r8 = load i1, ptr %r7
  store i1 %r8, ptr %r9
  %r10 = load i1, ptr %r9
  %r11 = call ptr @gc_alloc_atomic_uninit(i64 12)
  %r12 = getelementptr inbounds { i32, [2 x i32] }, ptr %r11, i32 0, i32 0
  store i32 0, ptr %r12
  %r13 = getelementptr inbounds { i32, [2 x i32] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { i1 }, ptr %r13, i32 0, i32 0
  store i1 %r10, ptr %r14
  br label %match.cont.1
}

define internal ptr @std.codec.boolVal(i1 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i1
  store i1 %arg0, ptr %r1
  %r2 = load i1, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 1, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { i1 }, ptr %r5, i32 0, i32 0
  store i1 %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.float.inner.closure..tmp4647(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r8 = alloca double
  %r17 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  switch i32 %r4, label %sw.arm.4 [ i32 3, label %sw.arm.2 i32 2, label %sw.arm.3 ]

sw.cont.1:
  %r39 = phi ptr [ %r10, %sw.arm.2 ], [ %r21, %sw.arm.3 ], [ %r35, %sw.arm.4 ]
  ret ptr %r39

sw.arm.2:
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  %r7 = load double, ptr %r6
  store double %r7, ptr %r8
  %r9 = load double, ptr %r8
  %r10 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r11 = getelementptr inbounds { i32, [1 x i64] }, ptr %r10, i32 0, i32 0
  store i32 0, ptr %r11
  %r12 = getelementptr inbounds { i32, [1 x i64] }, ptr %r10, i32 0, i32 1
  %r13 = getelementptr inbounds { double }, ptr %r12, i32 0, i32 0
  store double %r9, ptr %r13
  br label %sw.cont.1

sw.arm.3:
  %r14 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r15 = getelementptr inbounds { i64 }, ptr %r14, i32 0, i32 0
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = load i64, ptr %r17
  %r19 = trunc i64 %r18 to i32
  %r20 = sitofp i32 %r19 to double
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r22 = getelementptr inbounds { i32, [1 x i64] }, ptr %r21, i32 0, i32 0
  store i32 0, ptr %r22
  %r23 = getelementptr inbounds { i32, [1 x i64] }, ptr %r21, i32 0, i32 1
  %r24 = getelementptr inbounds { double }, ptr %r23, i32 0, i32 0
  store double %r20, ptr %r24
  br label %sw.cont.1

sw.arm.4:
  %r25 = load ptr, ptr %r1
  %r26 = call ptr @std.codec.valueTypeName(ptr %r25, ptr null)
  %r27 = call i64 @gs_strlen(ptr @.str.16)
  %r28 = call i64 @gs_strlen(ptr %r26)
  %r29 = add i64 %r27, %r28
  %r30 = add i64 %r29, 1
  %r31 = call ptr @gc_alloc_atomic_uninit(i64 %r30)
  call void @llvm.memcpy.p0.p0.i64(ptr %r31, ptr @.str.16, i64 %r27, i1 false)
  %r32 = getelementptr i8, ptr %r31, i64 %r27
  call void @llvm.memcpy.p0.p0.i64(ptr %r32, ptr %r26, i64 %r28, i1 false)
  %r33 = getelementptr i8, ptr %r31, i64 %r29
  store i8 0, ptr %r33
  %r34 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r31, ptr null)
  %r35 = call ptr @gc_alloc(i64 16)
  %r36 = getelementptr inbounds { i32, [1 x i64] }, ptr %r35, i32 0, i32 0
  store i32 1, ptr %r36
  %r37 = getelementptr inbounds { i32, [1 x i64] }, ptr %r35, i32 0, i32 1
  %r38 = getelementptr inbounds { { ptr, ptr } }, ptr %r37, i32 0, i32 0
  store { ptr, ptr } %r34, ptr %r38
  br label %sw.cont.1
}

define internal ptr @std.codec.floatVal(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 3, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  store double %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.formatErr({ ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr }
  %r4 = alloca ptr
  %r16 = alloca ptr
  store { ptr, ptr } %arg0, ptr %r1
  %r2 = load { ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi ptr [ %r5, %match.test.3 ]
  %r7 = call i64 @gs_strlen(ptr %r6)
  %r8 = call i64 @gs_strlen(ptr @.str.17)
  %r9 = add i64 %r7, %r8
  %r10 = add i64 %r9, 1
  %r11 = call ptr @gc_alloc_atomic_uninit(i64 %r10)
  call void @llvm.memcpy.p0.p0.i64(ptr %r11, ptr %r6, i64 %r7, i1 false)
  %r12 = getelementptr i8, ptr %r11, i64 %r7
  call void @llvm.memcpy.p0.p0.i64(ptr %r12, ptr @.str.17, i64 %r8, i1 false)
  %r13 = getelementptr i8, ptr %r11, i64 %r9
  store i8 0, ptr %r13
  %r14 = load { ptr, ptr }, ptr %r1
  br label %match.test.6

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr } %r2, 0
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  br label %match.cont.1

match.cont.4:
  %r18 = phi ptr [ %r17, %match.test.6 ]
  %r19 = call i64 @gs_strlen(ptr %r11)
  %r20 = call i64 @gs_strlen(ptr %r18)
  %r21 = add i64 %r19, %r20
  %r22 = add i64 %r21, 1
  %r23 = call ptr @gc_alloc_atomic_uninit(i64 %r22)
  call void @llvm.memcpy.p0.p0.i64(ptr %r23, ptr %r11, i64 %r19, i1 false)
  %r24 = getelementptr i8, ptr %r23, i64 %r19
  call void @llvm.memcpy.p0.p0.i64(ptr %r24, ptr %r18, i64 %r20, i1 false)
  %r25 = getelementptr i8, ptr %r23, i64 %r21
  store i8 0, ptr %r25
  ret ptr %r23

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r15 = extractvalue { ptr, ptr } %r14, 1
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  br label %match.cont.4
}

define internal ptr @std.codec.i64.inner.closure..tmp4041(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r9 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  br label %match.test.3

match.cont.1:
  %r29 = phi ptr [ %r11, %pat.ctor.ok.5 ], [ %r25, %match.test.4 ]
  ret ptr %r29

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  %r5 = icmp eq i32 %r4, 2
  br i1 %r5, label %pat.ctor.ok.5, label %match.test.4

match.test.4:
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @std.codec.valueTypeName(ptr %r15, ptr null)
  %r17 = call i64 @gs_strlen(ptr @.str.18)
  %r18 = call i64 @gs_strlen(ptr %r16)
  %r19 = add i64 %r17, %r18
  %r20 = add i64 %r19, 1
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 %r20)
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr @.str.18, i64 %r17, i1 false)
  %r22 = getelementptr i8, ptr %r21, i64 %r17
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r16, i64 %r18, i1 false)
  %r23 = getelementptr i8, ptr %r21, i64 %r19
  store i8 0, ptr %r23
  %r24 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r21, ptr null)
  %r25 = call ptr @gc_alloc(i64 16)
  %r26 = getelementptr inbounds { i32, [1 x i64] }, ptr %r25, i32 0, i32 0
  store i32 1, ptr %r26
  %r27 = getelementptr inbounds { i32, [1 x i64] }, ptr %r25, i32 0, i32 1
  %r28 = getelementptr inbounds { { ptr, ptr } }, ptr %r27, i32 0, i32 0
  store { ptr, ptr } %r24, ptr %r28
  br label %match.cont.1

pat.ctor.ok.5:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r7 = getelementptr inbounds { i64 }, ptr %r6, i32 0, i32 0
  %r8 = load i64, ptr %r7
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r12 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 0
  store i32 0, ptr %r12
  %r13 = getelementptr inbounds { i32, [1 x i64] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { i64 }, ptr %r13, i32 0, i32 0
  store i64 %r10, ptr %r14
  br label %match.cont.1
}

define internal ptr @std.codec.i64Val(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 2, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { i64 }, ptr %r5, i32 0, i32 0
  store i64 %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.int.inner.closure..tmp4344(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r9 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  br label %match.test.3

match.cont.1:
  %r30 = phi ptr [ %r12, %pat.ctor.ok.5 ], [ %r26, %match.test.4 ]
  ret ptr %r30

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  %r5 = icmp eq i32 %r4, 2
  br i1 %r5, label %pat.ctor.ok.5, label %match.test.4

match.test.4:
  %r16 = load ptr, ptr %r1
  %r17 = call ptr @std.codec.valueTypeName(ptr %r16, ptr null)
  %r18 = call i64 @gs_strlen(ptr @.str.18)
  %r19 = call i64 @gs_strlen(ptr %r17)
  %r20 = add i64 %r18, %r19
  %r21 = add i64 %r20, 1
  %r22 = call ptr @gc_alloc_atomic_uninit(i64 %r21)
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr @.str.18, i64 %r18, i1 false)
  %r23 = getelementptr i8, ptr %r22, i64 %r18
  call void @llvm.memcpy.p0.p0.i64(ptr %r23, ptr %r17, i64 %r19, i1 false)
  %r24 = getelementptr i8, ptr %r22, i64 %r20
  store i8 0, ptr %r24
  %r25 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r22, ptr null)
  %r26 = call ptr @gc_alloc(i64 12)
  %r27 = getelementptr inbounds { i32, [2 x i32] }, ptr %r26, i32 0, i32 0
  store i32 1, ptr %r27
  %r28 = getelementptr inbounds { i32, [2 x i32] }, ptr %r26, i32 0, i32 1
  %r29 = getelementptr inbounds { { ptr, ptr } }, ptr %r28, i32 0, i32 0
  store { ptr, ptr } %r25, ptr %r29
  br label %match.cont.1

pat.ctor.ok.5:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r7 = getelementptr inbounds { i64 }, ptr %r6, i32 0, i32 0
  %r8 = load i64, ptr %r7
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = trunc i64 %r10 to i32
  %r12 = call ptr @gc_alloc_atomic_uninit(i64 12)
  %r13 = getelementptr inbounds { i32, [2 x i32] }, ptr %r12, i32 0, i32 0
  store i32 0, ptr %r13
  %r14 = getelementptr inbounds { i32, [2 x i32] }, ptr %r12, i32 0, i32 1
  %r15 = getelementptr inbounds { i32 }, ptr %r14, i32 0, i32 0
  store i32 %r11, ptr %r15
  br label %match.cont.1
}

define internal ptr @std.codec.intVal(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  store i32 %arg0, ptr %r1
  %r2 = load i32, ptr %r1
  %r3 = sext i32 %r2 to i64
  %r4 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r4, i32 0, i32 0
  store i32 2, ptr %r5
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r4, i32 0, i32 1
  %r7 = getelementptr inbounds { i64 }, ptr %r6, i32 0, i32 0
  store i64 %r3, ptr %r7
  ret ptr %r4
}

define internal ptr @std.codec.isNull.inner.closure..tmp3435(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  br label %match.test.3

match.cont.1:
  %r24 = phi ptr [ %r6, %pat.ctor.ok.5 ], [ %r20, %match.test.4 ]
  ret ptr %r24

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  %r5 = icmp eq i32 %r4, 0
  br i1 %r5, label %pat.ctor.ok.5, label %match.test.4

match.test.4:
  %r10 = load ptr, ptr %r1
  %r11 = call ptr @std.codec.valueTypeName(ptr %r10, ptr null)
  %r12 = call i64 @gs_strlen(ptr @.str.19)
  %r13 = call i64 @gs_strlen(ptr %r11)
  %r14 = add i64 %r12, %r13
  %r15 = add i64 %r14, 1
  %r16 = call ptr @gc_alloc_atomic_uninit(i64 %r15)
  call void @llvm.memcpy.p0.p0.i64(ptr %r16, ptr @.str.19, i64 %r12, i1 false)
  %r17 = getelementptr i8, ptr %r16, i64 %r12
  call void @llvm.memcpy.p0.p0.i64(ptr %r17, ptr %r11, i64 %r13, i1 false)
  %r18 = getelementptr i8, ptr %r16, i64 %r14
  store i8 0, ptr %r18
  %r19 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r16, ptr null)
  %r20 = call ptr @gc_alloc(i64 12)
  %r21 = getelementptr inbounds { i32, [2 x i32] }, ptr %r20, i32 0, i32 0
  store i32 1, ptr %r21
  %r22 = getelementptr inbounds { i32, [2 x i32] }, ptr %r20, i32 0, i32 1
  %r23 = getelementptr inbounds { { ptr, ptr } }, ptr %r22, i32 0, i32 0
  store { ptr, ptr } %r19, ptr %r23
  br label %match.cont.1

pat.ctor.ok.5:
  %r6 = call ptr @gc_alloc_atomic_uninit(i64 12)
  %r7 = getelementptr inbounds { i32, [2 x i32] }, ptr %r6, i32 0, i32 0
  store i32 0, ptr %r7
  %r8 = getelementptr inbounds { i32, [2 x i32] }, ptr %r6, i32 0, i32 1
  %r9 = getelementptr inbounds { i8 }, ptr %r8, i32 0, i32 0
  store i8 0, ptr %r9
  br label %match.cont.1
}

define internal ptr @std.codec.lookupField(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds { i32, [3 x i32] }, ptr %r3, i32 0, i32 0
  %r5 = load i32, ptr %r4
  switch i32 %r5, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r29 = phi ptr [ @.adt.tag.0, %sw.arm.2 ], [ %r28, %if.cont.7 ]
  ret ptr %r29

sw.arm.2:
  br label %sw.cont.1

sw.arm.3:
  %r6 = getelementptr inbounds { i32, [3 x i32] }, ptr %r3, i32 0, i32 1
  %r7 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r6, i32 0, i32 0
  %r8 = load { ptr, ptr }, ptr %r7
  %r9 = extractvalue { ptr, ptr } %r8, 0
  store ptr %r9, ptr %r10
  %r11 = extractvalue { ptr, ptr } %r8, 1
  store ptr %r11, ptr %r12
  %r13 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r6, i32 0, i32 1
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r10
  %r17 = load ptr, ptr %r2
  %r18 = call i32 @gs_str_cmp(ptr %r16, ptr %r17)
  %r19 = icmp eq i32 %r18, 0
  br i1 %r19, label %if.then.5, label %if.else.6

sw.fail.4:
  call void @gs_match_fail()
  unreachable

if.then.5:
  %r20 = load ptr, ptr %r12
  %r21 = call ptr @gc_alloc(i64 8)
  %r22 = getelementptr inbounds { i32, [1 x i32] }, ptr %r21, i32 0, i32 0
  store i32 1, ptr %r22
  %r23 = getelementptr inbounds { i32, [1 x i32] }, ptr %r21, i32 0, i32 1
  %r24 = getelementptr inbounds { ptr }, ptr %r23, i32 0, i32 0
  store ptr %r20, ptr %r24
  br label %if.cont.7

if.else.6:
  %r25 = load ptr, ptr %r15
  %r26 = load ptr, ptr %r2
  %r27 = tail call ptr @std.codec.lookupField(ptr %r25, ptr %r26, ptr null)
  br label %if.cont.7

if.cont.7:
  %r28 = phi ptr [ %r21, %if.then.5 ], [ %r27, %if.else.6 ]
  br label %sw.cont.1
}

define internal { ptr, ptr } @std.codec.makeErr(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = insertvalue { ptr, ptr } undef, ptr %r3, 0
  %r6 = insertvalue { ptr, ptr } %r5, ptr %r4, 1
  ret { ptr, ptr } %r6
}

define internal ptr @std.codec.null(ptr %fvs) nounwind {
entry:
  ret ptr @.adt.tag.0
}

define internal ptr @std.codec.object(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @gc_alloc(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 6, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr }, ptr %r5, i32 0, i32 0
  store ptr %r2, ptr %r6
  ret ptr %r3
}

define internal { ptr, ptr } @std.codec.prefixPath(ptr %arg0, { ptr, ptr } %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca { ptr, ptr }
  %r5 = alloca ptr
  %r12 = alloca ptr
  %r22 = alloca ptr
  %r29 = alloca ptr
  %r37 = alloca ptr
  %r50 = alloca ptr
  %r55 = alloca ptr
  %r83 = alloca ptr
  %r98 = alloca ptr
  %r110 = alloca ptr
  store ptr %arg0, ptr %r1
  store { ptr, ptr } %arg1, ptr %r2
  %r3 = load { ptr, ptr }, ptr %r2
  br label %match.test.3

match.cont.1:
  %r7 = phi ptr [ %r6, %match.test.3 ]
  %r8 = call i32 @gs_str_cmp(ptr %r7, ptr @.str.14)
  %r9 = icmp eq i32 %r8, 0
  br i1 %r9, label %or.end.5, label %or.rhs.4

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r4 = extractvalue { ptr, ptr } %r3, 0
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  br label %match.cont.1

or.rhs.4:
  %r10 = load { ptr, ptr }, ptr %r2
  br label %match.test.8

or.end.5:
  %r18 = phi i1 [ true, %match.cont.1 ], [ %r17, %match.cont.6 ]
  br i1 %r18, label %if.then.9, label %if.else.10

match.cont.6:
  %r14 = phi ptr [ %r13, %match.test.8 ]
  %r15 = call i64 @gs_strlen(ptr %r14)
  %r16 = trunc i64 %r15 to i32
  %r17 = icmp eq i32 %r16, 0
  br label %or.end.5

match.fail.7:
  call void @gs_match_fail()
  unreachable

match.test.8:
  %r11 = extractvalue { ptr, ptr } %r10, 0
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r12
  br label %match.cont.6

if.then.9:
  %r19 = load ptr, ptr %r1
  %r20 = load { ptr, ptr }, ptr %r2
  br label %match.test.14

if.else.10:
  %r27 = load { ptr, ptr }, ptr %r2
  br label %match.test.17

if.cont.11:
  %r116 = phi { ptr, ptr } [ %r26, %match.cont.12 ], [ %r115, %if.cont.27 ]
  ret { ptr, ptr } %r116

match.cont.12:
  %r24 = phi ptr [ %r23, %match.test.14 ]
  %r25 = insertvalue { ptr, ptr } undef, ptr %r19, 0
  %r26 = insertvalue { ptr, ptr } %r25, ptr %r24, 1
  br label %if.cont.11

match.fail.13:
  call void @gs_match_fail()
  unreachable

match.test.14:
  %r21 = extractvalue { ptr, ptr } %r20, 1
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r22
  br label %match.cont.12

match.cont.15:
  %r31 = phi ptr [ %r30, %match.test.17 ]
  %r32 = call i64 @gs_strlen(ptr %r31)
  %r33 = trunc i64 %r32 to i32
  %r34 = icmp sgt i32 %r33, 0
  br i1 %r34, label %and.rhs.18, label %and.end.19

match.fail.16:
  call void @gs_match_fail()
  unreachable

match.test.17:
  %r28 = extractvalue { ptr, ptr } %r27, 0
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r29
  br label %match.cont.15

and.rhs.18:
  %r35 = load { ptr, ptr }, ptr %r2
  br label %match.test.22

and.end.19:
  %r46 = phi i1 [ false, %match.cont.15 ], [ %r45, %str.ok.24 ]
  br i1 %r46, label %if.then.25, label %if.else.26

match.cont.20:
  %r39 = phi ptr [ %r38, %match.test.22 ]
  %r40 = icmp slt i32 0, 0
  br i1 %r40, label %str.oob_trap.23, label %str.ok.24

match.fail.21:
  call void @gs_match_fail()
  unreachable

match.test.22:
  %r36 = extractvalue { ptr, ptr } %r35, 0
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r37
  br label %match.cont.20

str.oob_trap.23:
  call void @gs_bounds_fail(i32 0, i32 0)
  unreachable

str.ok.24:
  %r41 = sext i32 0 to i64
  %r42 = getelementptr i8, ptr %r39, i64 %r41
  %r43 = load i8, ptr %r42
  %r44 = zext i8 %r43 to i32
  %r45 = icmp eq i32 %r44, 36
  br label %and.end.19

if.then.25:
  %r47 = load ptr, ptr %r1
  %r48 = load { ptr, ptr }, ptr %r2
  br label %match.test.30

if.else.26:
  %r88 = load ptr, ptr %r1
  %r89 = call i64 @gs_strlen(ptr %r88)
  %r90 = call i64 @gs_strlen(ptr @.str.20)
  %r91 = add i64 %r89, %r90
  %r92 = add i64 %r91, 1
  %r93 = call ptr @gc_alloc_atomic_uninit(i64 %r92)
  call void @llvm.memcpy.p0.p0.i64(ptr %r93, ptr %r88, i64 %r89, i1 false)
  %r94 = getelementptr i8, ptr %r93, i64 %r89
  call void @llvm.memcpy.p0.p0.i64(ptr %r94, ptr @.str.20, i64 %r90, i1 false)
  %r95 = getelementptr i8, ptr %r93, i64 %r91
  store i8 0, ptr %r95
  %r96 = load { ptr, ptr }, ptr %r2
  br label %match.test.41

if.cont.27:
  %r115 = phi { ptr, ptr } [ %r87, %match.cont.36 ], [ %r114, %match.cont.42 ]
  br label %if.cont.11

match.cont.28:
  %r52 = phi ptr [ %r51, %match.test.30 ]
  %r53 = load { ptr, ptr }, ptr %r2
  br label %match.test.33

match.fail.29:
  call void @gs_match_fail()
  unreachable

match.test.30:
  %r49 = extractvalue { ptr, ptr } %r48, 0
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r50
  br label %match.cont.28

match.cont.31:
  %r57 = phi ptr [ %r56, %match.test.33 ]
  %r58 = call i64 @gs_strlen(ptr %r57)
  %r59 = trunc i64 %r58 to i32
  %r60 = call i64 @gs_strlen(ptr %r52)
  %r61 = trunc i64 %r60 to i32
  %r62 = icmp slt i32 1, 0
  %r63 = icmp slt i32 %r59, 1
  %r64 = icmp sgt i32 %r59, %r61
  %r65 = or i1 %r62, %r63
  %r66 = or i1 %r65, %r64
  br i1 %r66, label %sl.oob.34, label %sl.ok.35

match.fail.32:
  call void @gs_match_fail()
  unreachable

match.test.33:
  %r54 = extractvalue { ptr, ptr } %r53, 0
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r55
  br label %match.cont.31

sl.oob.34:
  call void @gs_bounds_fail(i32 %r59, i32 %r61)
  unreachable

sl.ok.35:
  %r67 = sext i32 1 to i64
  %r68 = sext i32 %r59 to i64
  %r69 = sub i64 %r68, %r67
  %r70 = add i64 %r69, 1
  %r71 = call ptr @gc_alloc_atomic_uninit(i64 %r70)
  %r72 = getelementptr i8, ptr %r52, i64 %r67
  call void @llvm.memcpy.p0.p0.i64(ptr %r71, ptr %r72, i64 %r69, i1 false)
  %r73 = getelementptr i8, ptr %r71, i64 %r69
  store i8 0, ptr %r73
  %r74 = call i64 @gs_strlen(ptr %r47)
  %r75 = call i64 @gs_strlen(ptr %r71)
  %r76 = add i64 %r74, %r75
  %r77 = add i64 %r76, 1
  %r78 = call ptr @gc_alloc_atomic_uninit(i64 %r77)
  call void @llvm.memcpy.p0.p0.i64(ptr %r78, ptr %r47, i64 %r74, i1 false)
  %r79 = getelementptr i8, ptr %r78, i64 %r74
  call void @llvm.memcpy.p0.p0.i64(ptr %r79, ptr %r71, i64 %r75, i1 false)
  %r80 = getelementptr i8, ptr %r78, i64 %r76
  store i8 0, ptr %r80
  %r81 = load { ptr, ptr }, ptr %r2
  br label %match.test.38

match.cont.36:
  %r85 = phi ptr [ %r84, %match.test.38 ]
  %r86 = insertvalue { ptr, ptr } undef, ptr %r78, 0
  %r87 = insertvalue { ptr, ptr } %r86, ptr %r85, 1
  br label %if.cont.27

match.fail.37:
  call void @gs_match_fail()
  unreachable

match.test.38:
  %r82 = extractvalue { ptr, ptr } %r81, 1
  store ptr %r82, ptr %r83
  %r84 = load ptr, ptr %r83
  br label %match.cont.36

match.cont.39:
  %r100 = phi ptr [ %r99, %match.test.41 ]
  %r101 = call i64 @gs_strlen(ptr %r93)
  %r102 = call i64 @gs_strlen(ptr %r100)
  %r103 = add i64 %r101, %r102
  %r104 = add i64 %r103, 1
  %r105 = call ptr @gc_alloc_atomic_uninit(i64 %r104)
  call void @llvm.memcpy.p0.p0.i64(ptr %r105, ptr %r93, i64 %r101, i1 false)
  %r106 = getelementptr i8, ptr %r105, i64 %r101
  call void @llvm.memcpy.p0.p0.i64(ptr %r106, ptr %r100, i64 %r102, i1 false)
  %r107 = getelementptr i8, ptr %r105, i64 %r103
  store i8 0, ptr %r107
  %r108 = load { ptr, ptr }, ptr %r2
  br label %match.test.44

match.fail.40:
  call void @gs_match_fail()
  unreachable

match.test.41:
  %r97 = extractvalue { ptr, ptr } %r96, 0
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r98
  br label %match.cont.39

match.cont.42:
  %r112 = phi ptr [ %r111, %match.test.44 ]
  %r113 = insertvalue { ptr, ptr } undef, ptr %r105, 0
  %r114 = insertvalue { ptr, ptr } %r113, ptr %r112, 1
  br label %if.cont.27

match.fail.43:
  call void @gs_match_fail()
  unreachable

match.test.44:
  %r109 = extractvalue { ptr, ptr } %r108, 1
  store ptr %r109, ptr %r110
  %r111 = load ptr, ptr %r110
  br label %match.cont.42
}

define internal ptr @std.codec.str.inner.closure..tmp4950(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r9 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  br label %match.test.3

match.cont.1:
  %r29 = phi ptr [ %r11, %pat.ctor.ok.5 ], [ %r25, %match.test.4 ]
  ret ptr %r29

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  %r5 = icmp eq i32 %r4, 4
  br i1 %r5, label %pat.ctor.ok.5, label %match.test.4

match.test.4:
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @std.codec.valueTypeName(ptr %r15, ptr null)
  %r17 = call i64 @gs_strlen(ptr @.str.21)
  %r18 = call i64 @gs_strlen(ptr %r16)
  %r19 = add i64 %r17, %r18
  %r20 = add i64 %r19, 1
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 %r20)
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr @.str.21, i64 %r17, i1 false)
  %r22 = getelementptr i8, ptr %r21, i64 %r17
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r16, i64 %r18, i1 false)
  %r23 = getelementptr i8, ptr %r21, i64 %r19
  store i8 0, ptr %r23
  %r24 = call { ptr, ptr } @std.codec.makeErr(ptr @.str.14, ptr %r21, ptr null)
  %r25 = call ptr @gc_alloc(i64 12)
  %r26 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 0
  store i32 1, ptr %r26
  %r27 = getelementptr inbounds { i32, [2 x i32] }, ptr %r25, i32 0, i32 1
  %r28 = getelementptr inbounds { { ptr, ptr } }, ptr %r27, i32 0, i32 0
  store { ptr, ptr } %r24, ptr %r28
  br label %match.cont.1

pat.ctor.ok.5:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  %r7 = getelementptr inbounds { ptr }, ptr %r6, i32 0, i32 0
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  %r11 = call ptr @gc_alloc(i64 12)
  %r12 = getelementptr inbounds { i32, [2 x i32] }, ptr %r11, i32 0, i32 0
  store i32 0, ptr %r12
  %r13 = getelementptr inbounds { i32, [2 x i32] }, ptr %r11, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr }, ptr %r13, i32 0, i32 0
  store ptr %r10, ptr %r14
  br label %match.cont.1
}

define internal ptr @std.codec.strVal(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @gc_alloc(i64 16)
  %r4 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 0
  store i32 4, ptr %r4
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr }, ptr %r5, i32 0, i32 0
  store ptr %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.value.inner.closure..tmp3132(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @gc_alloc(i64 12)
  %r4 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 0
  store i32 0, ptr %r4
  %r5 = getelementptr inbounds { i32, [2 x i32] }, ptr %r3, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr }, ptr %r5, i32 0, i32 0
  store ptr %r2, ptr %r6
  ret ptr %r3
}

define internal ptr @std.codec.valueTypeName(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  switch i32 %r4, label %sw.fail.9 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 i32 2, label %sw.arm.4 i32 3, label %sw.arm.5 i32 4, label %sw.arm.6 i32 5, label %sw.arm.7 i32 6, label %sw.arm.8 ]

sw.cont.1:
  %r11 = phi ptr [ @.str.22, %sw.arm.2 ], [ @.str.23, %sw.arm.3 ], [ @.str.24, %sw.arm.4 ], [ @.str.25, %sw.arm.5 ], [ @.str.26, %sw.arm.6 ], [ @.str.27, %sw.arm.7 ], [ @.str.28, %sw.arm.8 ]
  ret ptr %r11

sw.arm.2:
  br label %sw.cont.1

sw.arm.3:
  %r5 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.arm.4:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.arm.5:
  %r7 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.arm.6:
  %r8 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.arm.7:
  %r9 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.arm.8:
  %r10 = getelementptr inbounds { i32, [1 x i64] }, ptr %r2, i32 0, i32 1
  br label %sw.cont.1

sw.fail.9:
  call void @gs_match_fail()
  unreachable
}

define internal i32 @std.json.bump({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r4 = alloca ptr
  %r8 = alloca i32
  %r12 = alloca i32
  %r18 = alloca ptr
  %r25 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  %r2 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi ptr [ %r5, %match.test.3 ]
  %r7 = load i32, ptr %r6
  store i32 %r7, ptr %r8
  %r9 = load i32, ptr %r8
  %r10 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.6

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, i32, ptr } %r2, 2
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  br label %match.cont.1

match.cont.4:
  %r14 = phi i32 [ %r13, %match.test.6 ]
  %r15 = icmp sge i32 %r9, %r14
  br i1 %r15, label %if.then.7, label %if.else.8

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r11 = extractvalue { ptr, i32, ptr } %r10, 1
  store i32 %r11, ptr %r12
  %r13 = load i32, ptr %r12
  br label %match.cont.4

if.then.7:
  br label %if.cont.9

if.else.8:
  %r16 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.12

if.cont.9:
  %r34 = phi i32 [ -1, %if.then.7 ], [ %r33, %str.ok.17 ]
  ret i32 %r34

match.cont.10:
  %r20 = phi ptr [ %r19, %match.test.12 ]
  %r21 = load i32, ptr %r8
  %r22 = add i32 %r21, 1
  store i32 %r22, ptr %r20
  %r23 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.15

match.fail.11:
  call void @gs_match_fail()
  unreachable

match.test.12:
  %r17 = extractvalue { ptr, i32, ptr } %r16, 2
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  br label %match.cont.10

match.cont.13:
  %r27 = phi ptr [ %r26, %match.test.15 ]
  %r28 = load i32, ptr %r8
  %r29 = icmp slt i32 %r28, 0
  br i1 %r29, label %str.oob_trap.16, label %str.ok.17

match.fail.14:
  call void @gs_match_fail()
  unreachable

match.test.15:
  %r24 = extractvalue { ptr, i32, ptr } %r23, 0
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r25
  br label %match.cont.13

str.oob_trap.16:
  call void @gs_bounds_fail(i32 %r28, i32 0)
  unreachable

str.ok.17:
  %r30 = sext i32 %r28 to i64
  %r31 = getelementptr i8, ptr %r27, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i32
  br label %if.cont.9
}

define internal void @std.json.emitIndent({ ptr, ptr, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i32
  %r3 = alloca i32
  %r4 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  store i32 0, ptr %r3
  store ptr %r3, ptr %r4
  br label %while.cond.1

while.cond.1:
  %r5 = load ptr, ptr %r4
  %r6 = load i32, ptr %r5
  %r7 = load i32, ptr %r2
  %r8 = icmp slt i32 %r6, %r7
  br i1 %r8, label %while.body.2, label %while.end.3

while.body.2:
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r9, i32 32, ptr null)
  %r10 = load ptr, ptr %r4
  %r11 = load ptr, ptr %r4
  %r12 = load i32, ptr %r11
  %r13 = add i32 %r12, 1
  store i32 %r13, ptr %r10
  br label %while.cond.1

while.end.3:
  ret void
}

define internal void @std.json.emitJsonString({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r7 = alloca i32
  %r8 = alloca i1
  %r9 = alloca ptr
  %r10 = alloca i32
  %r11 = alloca ptr
  %r22 = alloca i32
  %r30 = alloca i32
  %r49 = alloca i32
  %r50 = alloca ptr
  %r57 = alloca i32
  %r65 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r3, i32 34, ptr null)
  %r4 = load ptr, ptr %r2
  %r5 = call i64 @gs_strlen(ptr %r4)
  %r6 = trunc i64 %r5 to i32
  store i32 %r6, ptr %r7
  store i1 false, ptr %r8
  store ptr %r8, ptr %r9
  store i32 0, ptr %r10
  store ptr %r10, ptr %r11
  br label %while.cond.1

while.cond.1:
  %r12 = load ptr, ptr %r11
  %r13 = load i32, ptr %r12
  %r14 = load i32, ptr %r7
  %r15 = icmp slt i32 %r13, %r14
  br i1 %r15, label %and.rhs.4, label %and.end.5

while.body.2:
  %r20 = load ptr, ptr %r11
  %r21 = load i32, ptr %r20
  store i32 %r21, ptr %r22
  %r23 = load ptr, ptr %r2
  %r24 = load i32, ptr %r22
  %r25 = icmp slt i32 %r24, 0
  br i1 %r25, label %str.oob_trap.6, label %str.ok.7

while.end.3:
  %r44 = load ptr, ptr %r9
  %r45 = load i1, ptr %r44
  %r46 = xor i1 %r45, true
  br i1 %r46, label %if.then.15, label %if.else.16

and.rhs.4:
  %r16 = load ptr, ptr %r9
  %r17 = load i1, ptr %r16
  %r18 = xor i1 %r17, true
  br label %and.end.5

and.end.5:
  %r19 = phi i1 [ false, %while.cond.1 ], [ %r18, %and.rhs.4 ]
  br i1 %r19, label %while.body.2, label %while.end.3

str.oob_trap.6:
  call void @gs_bounds_fail(i32 %r24, i32 0)
  unreachable

str.ok.7:
  %r26 = sext i32 %r24 to i64
  %r27 = getelementptr i8, ptr %r23, i64 %r26
  %r28 = load i8, ptr %r27
  %r29 = zext i8 %r28 to i32
  store i32 %r29, ptr %r30
  %r31 = load i32, ptr %r30
  %r32 = icmp eq i32 %r31, 34
  br i1 %r32, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r33 = load i32, ptr %r30
  %r34 = icmp eq i32 %r33, 92
  br label %or.end.9

or.end.9:
  %r35 = phi i1 [ true, %str.ok.7 ], [ %r34, %or.rhs.8 ]
  br i1 %r35, label %or.end.11, label %or.rhs.10

or.rhs.10:
  %r36 = load i32, ptr %r30
  %r37 = icmp slt i32 %r36, 32
  br label %or.end.11

or.end.11:
  %r38 = phi i1 [ true, %or.end.9 ], [ %r37, %or.rhs.10 ]
  br i1 %r38, label %if.then.12, label %if.else.13

if.then.12:
  %r39 = load ptr, ptr %r9
  store i1 true, ptr %r39
  br label %if.cont.14

if.else.13:
  br label %if.cont.14

if.cont.14:
  %r40 = phi i8 [ 0, %if.then.12 ], [ 0, %if.else.13 ]
  %r41 = load ptr, ptr %r11
  %r42 = load i32, ptr %r22
  %r43 = add i32 %r42, 1
  store i32 %r43, ptr %r41
  br label %while.cond.1

if.then.15:
  %r47 = load { ptr, ptr, ptr }, ptr %r1
  %r48 = load ptr, ptr %r2
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r47, ptr %r48, ptr null)
  br label %if.cont.17

if.else.16:
  store i32 0, ptr %r49
  store ptr %r49, ptr %r50
  br label %while.cond.18

if.cont.17:
  %r113 = phi i8 [ 0, %if.then.15 ], [ 0, %while.end.20 ]
  %r114 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r114, i32 34, ptr null)
  ret void

while.cond.18:
  %r51 = load ptr, ptr %r50
  %r52 = load i32, ptr %r51
  %r53 = load i32, ptr %r7
  %r54 = icmp slt i32 %r52, %r53
  br i1 %r54, label %while.body.19, label %while.end.20

while.body.19:
  %r55 = load ptr, ptr %r50
  %r56 = load i32, ptr %r55
  store i32 %r56, ptr %r57
  %r58 = load ptr, ptr %r2
  %r59 = load i32, ptr %r57
  %r60 = icmp slt i32 %r59, 0
  br i1 %r60, label %str.oob_trap.21, label %str.ok.22

while.end.20:
  br label %if.cont.17

str.oob_trap.21:
  call void @gs_bounds_fail(i32 %r59, i32 0)
  unreachable

str.ok.22:
  %r61 = sext i32 %r59 to i64
  %r62 = getelementptr i8, ptr %r58, i64 %r61
  %r63 = load i8, ptr %r62
  %r64 = zext i8 %r63 to i32
  store i32 %r64, ptr %r65
  %r66 = load i32, ptr %r65
  %r67 = icmp eq i32 %r66, 34
  br i1 %r67, label %if.then.23, label %if.else.24

if.then.23:
  %r68 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r68, ptr @.str.29, ptr null)
  br label %if.cont.25

if.else.24:
  %r69 = load i32, ptr %r65
  %r70 = icmp eq i32 %r69, 92
  br i1 %r70, label %if.then.26, label %if.else.27

if.cont.25:
  %r109 = phi i8 [ 0, %if.then.23 ], [ %r108, %if.cont.28 ]
  %r110 = load ptr, ptr %r50
  %r111 = load i32, ptr %r57
  %r112 = add i32 %r111, 1
  store i32 %r112, ptr %r110
  br label %while.cond.18

if.then.26:
  %r71 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r71, ptr @.str.30, ptr null)
  br label %if.cont.28

if.else.27:
  %r72 = load i32, ptr %r65
  %r73 = icmp eq i32 %r72, 8
  br i1 %r73, label %if.then.29, label %if.else.30

if.cont.28:
  %r108 = phi i8 [ 0, %if.then.26 ], [ %r107, %if.cont.31 ]
  br label %if.cont.25

if.then.29:
  %r74 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r74, ptr @.str.31, ptr null)
  br label %if.cont.31

if.else.30:
  %r75 = load i32, ptr %r65
  %r76 = icmp eq i32 %r75, 12
  br i1 %r76, label %if.then.32, label %if.else.33

if.cont.31:
  %r107 = phi i8 [ 0, %if.then.29 ], [ %r106, %if.cont.34 ]
  br label %if.cont.28

if.then.32:
  %r77 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r77, ptr @.str.32, ptr null)
  br label %if.cont.34

if.else.33:
  %r78 = load i32, ptr %r65
  %r79 = icmp eq i32 %r78, 10
  br i1 %r79, label %if.then.35, label %if.else.36

if.cont.34:
  %r106 = phi i8 [ 0, %if.then.32 ], [ %r105, %if.cont.37 ]
  br label %if.cont.31

if.then.35:
  %r80 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r80, ptr @.str.33, ptr null)
  br label %if.cont.37

if.else.36:
  %r81 = load i32, ptr %r65
  %r82 = icmp eq i32 %r81, 13
  br i1 %r82, label %if.then.38, label %if.else.39

if.cont.37:
  %r105 = phi i8 [ 0, %if.then.35 ], [ %r104, %if.cont.40 ]
  br label %if.cont.34

if.then.38:
  %r83 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r83, ptr @.str.34, ptr null)
  br label %if.cont.40

if.else.39:
  %r84 = load i32, ptr %r65
  %r85 = icmp eq i32 %r84, 9
  br i1 %r85, label %if.then.41, label %if.else.42

if.cont.40:
  %r104 = phi i8 [ 0, %if.then.38 ], [ %r103, %if.cont.43 ]
  br label %if.cont.37

if.then.41:
  %r86 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r86, ptr @.str.35, ptr null)
  br label %if.cont.43

if.else.42:
  %r87 = load i32, ptr %r65
  %r88 = icmp slt i32 %r87, 32
  br i1 %r88, label %if.then.44, label %if.else.45

if.cont.43:
  %r103 = phi i8 [ 0, %if.then.41 ], [ %r102, %if.cont.46 ]
  br label %if.cont.40

if.then.44:
  %r89 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r89, ptr @.str.36, ptr null)
  %r90 = load { ptr, ptr, ptr }, ptr %r1
  %r91 = load i32, ptr %r65
  %r92 = and i32 4, 31
  %r93 = lshr i32 %r91, %r92
  %r94 = and i32 %r93, 15
  %r95 = call i32 @std.json.hexDigitByte(i32 %r94, ptr null)
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r90, i32 %r95, ptr null)
  %r96 = load { ptr, ptr, ptr }, ptr %r1
  %r97 = load i32, ptr %r65
  %r98 = and i32 %r97, 15
  %r99 = call i32 @std.json.hexDigitByte(i32 %r98, ptr null)
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r96, i32 %r99, ptr null)
  br label %if.cont.46

if.else.45:
  %r100 = load { ptr, ptr, ptr }, ptr %r1
  %r101 = load i32, ptr %r65
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r100, i32 %r101, ptr null)
  br label %if.cont.46

if.cont.46:
  %r102 = phi i8 [ 0, %if.then.44 ], [ 0, %if.else.45 ]
  br label %if.cont.43
}

define internal void @std.json.emitValue({ ptr, ptr, ptr } %arg0, ptr %arg1, i1 %arg2, i32 %arg3, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i32
  %r32 = alloca i64
  %r42 = alloca double
  %r52 = alloca ptr
  %r71 = alloca ptr
  %r75 = alloca ptr
  %r76 = alloca i1
  %r77 = alloca ptr
  %r91 = alloca ptr
  %r94 = alloca ptr
  %r137 = alloca ptr
  %r141 = alloca ptr
  %r142 = alloca i1
  %r143 = alloca ptr
  %r158 = alloca ptr
  %r160 = alloca ptr
  %r163 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  store i1 %arg2, ptr %r3
  store i32 %arg3, ptr %r4
  %r5 = load ptr, ptr %r2
  br label %match.test.3

match.cont.1:
  %r196 = phi i8 [ 0, %pat.ctor.ok.13 ], [ 0, %pat.lit.ok.15 ], [ 0, %pat.lit.ok.17 ], [ 0, %pat.ctor.ok.18 ], [ 0, %pat.ctor.ok.19 ], [ 0, %pat.ctor.ok.20 ], [ 0, %pat.ctor.ok.22 ], [ 0, %if.cont.44 ], [ 0, %pat.ctor.ok.46 ], [ 0, %if.cont.71 ]
  ret void

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r6 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r7 = load i32, ptr %r6
  %r8 = icmp eq i32 %r7, 0
  br i1 %r8, label %pat.ctor.ok.13, label %match.test.4

match.test.4:
  %r10 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r11 = load i32, ptr %r10
  %r12 = icmp eq i32 %r11, 1
  br i1 %r12, label %pat.ctor.ok.14, label %match.test.5

match.test.5:
  %r18 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r19 = load i32, ptr %r18
  %r20 = icmp eq i32 %r19, 1
  br i1 %r20, label %pat.ctor.ok.16, label %match.test.6

match.test.6:
  %r26 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r27 = load i32, ptr %r26
  %r28 = icmp eq i32 %r27, 2
  br i1 %r28, label %pat.ctor.ok.18, label %match.test.7

match.test.7:
  %r36 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r37 = load i32, ptr %r36
  %r38 = icmp eq i32 %r37, 3
  br i1 %r38, label %pat.ctor.ok.19, label %match.test.8

match.test.8:
  %r46 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r47 = load i32, ptr %r46
  %r48 = icmp eq i32 %r47, 4
  br i1 %r48, label %pat.ctor.ok.20, label %match.test.9

match.test.9:
  %r55 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r56 = load i32, ptr %r55
  %r57 = icmp eq i32 %r56, 5
  br i1 %r57, label %pat.ctor.ok.21, label %match.test.10

match.test.10:
  %r65 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r66 = load i32, ptr %r65
  %r67 = icmp eq i32 %r66, 5
  br i1 %r67, label %pat.ctor.ok.23, label %match.test.11

match.test.11:
  %r121 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r122 = load i32, ptr %r121
  %r123 = icmp eq i32 %r122, 6
  br i1 %r123, label %pat.ctor.ok.45, label %match.test.12

match.test.12:
  %r131 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 0
  %r132 = load i32, ptr %r131
  %r133 = icmp eq i32 %r132, 6
  br i1 %r133, label %pat.ctor.ok.47, label %match.fail.2

pat.ctor.ok.13:
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r9, ptr @.str.22, ptr null)
  br label %match.cont.1

pat.ctor.ok.14:
  %r13 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r14 = getelementptr inbounds { i1 }, ptr %r13, i32 0, i32 0
  %r15 = load i1, ptr %r14
  %r16 = icmp eq i1 %r15, true
  br i1 %r16, label %pat.lit.ok.15, label %match.test.5

pat.lit.ok.15:
  %r17 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r17, ptr @.str.37, ptr null)
  br label %match.cont.1

pat.ctor.ok.16:
  %r21 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r22 = getelementptr inbounds { i1 }, ptr %r21, i32 0, i32 0
  %r23 = load i1, ptr %r22
  %r24 = icmp eq i1 %r23, false
  br i1 %r24, label %pat.lit.ok.17, label %match.test.6

pat.lit.ok.17:
  %r25 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r25, ptr @.str.38, ptr null)
  br label %match.cont.1

pat.ctor.ok.18:
  %r29 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r30 = getelementptr inbounds { i64 }, ptr %r29, i32 0, i32 0
  %r31 = load i64, ptr %r30
  store i64 %r31, ptr %r32
  %r33 = load { ptr, ptr, ptr }, ptr %r1
  %r34 = load i64, ptr %r32
  %r35 = call ptr @std.str.i64ToStr(i64 %r34, ptr null)
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r33, ptr %r35, ptr null)
  br label %match.cont.1

pat.ctor.ok.19:
  %r39 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r40 = getelementptr inbounds { double }, ptr %r39, i32 0, i32 0
  %r41 = load double, ptr %r40
  store double %r41, ptr %r42
  %r43 = load { ptr, ptr, ptr }, ptr %r1
  %r44 = load double, ptr %r42
  %r45 = call ptr @std.str.floatToStr(double %r44, ptr null)
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r43, ptr %r45, ptr null)
  br label %match.cont.1

pat.ctor.ok.20:
  %r49 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r50 = getelementptr inbounds { ptr }, ptr %r49, i32 0, i32 0
  %r51 = load ptr, ptr %r50
  store ptr %r51, ptr %r52
  %r53 = load { ptr, ptr, ptr }, ptr %r1
  %r54 = load ptr, ptr %r52
  call void @std.json.emitJsonString({ ptr, ptr, ptr } %r53, ptr %r54, ptr null)
  br label %match.cont.1

pat.ctor.ok.21:
  %r58 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r59 = getelementptr inbounds { ptr }, ptr %r58, i32 0, i32 0
  %r60 = load ptr, ptr %r59
  %r61 = getelementptr inbounds { i32, [2 x i32] }, ptr %r60, i32 0, i32 0
  %r62 = load i32, ptr %r61
  %r63 = icmp eq i32 %r62, 0
  br i1 %r63, label %pat.ctor.ok.22, label %match.test.10

pat.ctor.ok.22:
  %r64 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r64, ptr @.str.39, ptr null)
  br label %match.cont.1

pat.ctor.ok.23:
  %r68 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r69 = getelementptr inbounds { ptr }, ptr %r68, i32 0, i32 0
  %r70 = load ptr, ptr %r69
  store ptr %r70, ptr %r71
  %r72 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r72, i32 91, ptr null)
  %r73 = load ptr, ptr %r71
  %r74 = call ptr @gc_alloc(i64 8)
  store ptr %r73, ptr %r74
  store ptr %r74, ptr %r75
  store i1 true, ptr %r76
  store ptr %r76, ptr %r77
  br label %while.cond.24

while.cond.24:
  %r78 = load ptr, ptr %r75
  %r79 = load ptr, ptr %r78
  br label %match.test.29

while.body.25:
  %r84 = load ptr, ptr %r75
  %r85 = load ptr, ptr %r84
  %r86 = getelementptr inbounds { i32, [2 x i32] }, ptr %r85, i32 0, i32 0
  %r87 = load i32, ptr %r86
  switch i32 %r87, label %sw.fail.35 [ i32 1, label %sw.arm.33 i32 0, label %sw.arm.34 ]

while.end.26:
  %r115 = load i1, ptr %r3
  br i1 %r115, label %if.then.42, label %if.else.43

match.cont.27:
  %r83 = phi i1 [ false, %pat.ctor.ok.31 ], [ true, %match.test.30 ]
  br i1 %r83, label %while.body.25, label %while.end.26

match.fail.28:
  call void @gs_match_fail()
  unreachable

match.test.29:
  %r80 = getelementptr inbounds { i32, [2 x i32] }, ptr %r79, i32 0, i32 0
  %r81 = load i32, ptr %r80
  %r82 = icmp eq i32 %r81, 0
  br i1 %r82, label %pat.ctor.ok.31, label %match.test.30

match.test.30:
  br label %match.cont.27

pat.ctor.ok.31:
  br label %match.cont.27

sw.cont.32:
  %r114 = phi i8 [ 0, %if.cont.41 ], [ 0, %sw.arm.34 ]
  br label %while.cond.24

sw.arm.33:
  %r88 = getelementptr inbounds { i32, [2 x i32] }, ptr %r85, i32 0, i32 1
  %r89 = getelementptr inbounds { ptr, ptr }, ptr %r88, i32 0, i32 0
  %r90 = load ptr, ptr %r89
  store ptr %r90, ptr %r91
  %r92 = getelementptr inbounds { ptr, ptr }, ptr %r88, i32 0, i32 1
  %r93 = load ptr, ptr %r92
  store ptr %r93, ptr %r94
  %r95 = load ptr, ptr %r77
  %r96 = load i1, ptr %r95
  %r97 = xor i1 %r96, true
  br i1 %r97, label %if.then.36, label %if.else.37

sw.arm.34:
  br label %sw.cont.32

sw.fail.35:
  call void @gs_match_fail()
  unreachable

if.then.36:
  %r98 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r98, i32 44, ptr null)
  br label %if.cont.38

if.else.37:
  br label %if.cont.38

if.cont.38:
  %r99 = phi i8 [ 0, %if.then.36 ], [ 0, %if.else.37 ]
  %r100 = load ptr, ptr %r77
  store i1 false, ptr %r100
  %r101 = load i1, ptr %r3
  br i1 %r101, label %if.then.39, label %if.else.40

if.then.39:
  %r102 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r102, i32 10, ptr null)
  %r103 = load { ptr, ptr, ptr }, ptr %r1
  %r104 = load i32, ptr %r4
  %r105 = add i32 %r104, 2
  call void @std.json.emitIndent({ ptr, ptr, ptr } %r103, i32 %r105, ptr null)
  br label %if.cont.41

if.else.40:
  br label %if.cont.41

if.cont.41:
  %r106 = phi i8 [ 0, %if.then.39 ], [ 0, %if.else.40 ]
  %r107 = load { ptr, ptr, ptr }, ptr %r1
  %r108 = load ptr, ptr %r91
  %r109 = load i1, ptr %r3
  %r110 = load i32, ptr %r4
  %r111 = add i32 %r110, 2
  call void @std.json.emitValue({ ptr, ptr, ptr } %r107, ptr %r108, i1 %r109, i32 %r111, ptr null)
  %r112 = load ptr, ptr %r75
  %r113 = load ptr, ptr %r94
  store ptr %r113, ptr %r112
  br label %sw.cont.32

if.then.42:
  %r116 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r116, i32 10, ptr null)
  %r117 = load { ptr, ptr, ptr }, ptr %r1
  %r118 = load i32, ptr %r4
  call void @std.json.emitIndent({ ptr, ptr, ptr } %r117, i32 %r118, ptr null)
  br label %if.cont.44

if.else.43:
  br label %if.cont.44

if.cont.44:
  %r119 = phi i8 [ 0, %if.then.42 ], [ 0, %if.else.43 ]
  %r120 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r120, i32 93, ptr null)
  br label %match.cont.1

pat.ctor.ok.45:
  %r124 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r125 = getelementptr inbounds { ptr }, ptr %r124, i32 0, i32 0
  %r126 = load ptr, ptr %r125
  %r127 = getelementptr inbounds { i32, [3 x i32] }, ptr %r126, i32 0, i32 0
  %r128 = load i32, ptr %r127
  %r129 = icmp eq i32 %r128, 0
  br i1 %r129, label %pat.ctor.ok.46, label %match.test.12

pat.ctor.ok.46:
  %r130 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r130, ptr @.str.40, ptr null)
  br label %match.cont.1

pat.ctor.ok.47:
  %r134 = getelementptr inbounds { i32, [1 x i64] }, ptr %r5, i32 0, i32 1
  %r135 = getelementptr inbounds { ptr }, ptr %r134, i32 0, i32 0
  %r136 = load ptr, ptr %r135
  store ptr %r136, ptr %r137
  %r138 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r138, i32 123, ptr null)
  %r139 = load ptr, ptr %r137
  %r140 = call ptr @gc_alloc(i64 8)
  store ptr %r139, ptr %r140
  store ptr %r140, ptr %r141
  store i1 true, ptr %r142
  store ptr %r142, ptr %r143
  br label %while.cond.48

while.cond.48:
  %r144 = load ptr, ptr %r141
  %r145 = load ptr, ptr %r144
  br label %match.test.53

while.body.49:
  %r150 = load ptr, ptr %r141
  %r151 = load ptr, ptr %r150
  %r152 = getelementptr inbounds { i32, [3 x i32] }, ptr %r151, i32 0, i32 0
  %r153 = load i32, ptr %r152
  switch i32 %r153, label %sw.fail.59 [ i32 1, label %sw.arm.57 i32 0, label %sw.arm.58 ]

while.end.50:
  %r190 = load i1, ptr %r3
  br i1 %r190, label %if.then.69, label %if.else.70

match.cont.51:
  %r149 = phi i1 [ false, %pat.ctor.ok.55 ], [ true, %match.test.54 ]
  br i1 %r149, label %while.body.49, label %while.end.50

match.fail.52:
  call void @gs_match_fail()
  unreachable

match.test.53:
  %r146 = getelementptr inbounds { i32, [3 x i32] }, ptr %r145, i32 0, i32 0
  %r147 = load i32, ptr %r146
  %r148 = icmp eq i32 %r147, 0
  br i1 %r148, label %pat.ctor.ok.55, label %match.test.54

match.test.54:
  br label %match.cont.51

pat.ctor.ok.55:
  br label %match.cont.51

sw.cont.56:
  %r189 = phi i8 [ 0, %if.cont.68 ], [ 0, %sw.arm.58 ]
  br label %while.cond.48

sw.arm.57:
  %r154 = getelementptr inbounds { i32, [3 x i32] }, ptr %r151, i32 0, i32 1
  %r155 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r154, i32 0, i32 0
  %r156 = load { ptr, ptr }, ptr %r155
  %r157 = extractvalue { ptr, ptr } %r156, 0
  store ptr %r157, ptr %r158
  %r159 = extractvalue { ptr, ptr } %r156, 1
  store ptr %r159, ptr %r160
  %r161 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r154, i32 0, i32 1
  %r162 = load ptr, ptr %r161
  store ptr %r162, ptr %r163
  %r164 = load ptr, ptr %r143
  %r165 = load i1, ptr %r164
  %r166 = xor i1 %r165, true
  br i1 %r166, label %if.then.60, label %if.else.61

sw.arm.58:
  br label %sw.cont.56

sw.fail.59:
  call void @gs_match_fail()
  unreachable

if.then.60:
  %r167 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r167, i32 44, ptr null)
  br label %if.cont.62

if.else.61:
  br label %if.cont.62

if.cont.62:
  %r168 = phi i8 [ 0, %if.then.60 ], [ 0, %if.else.61 ]
  %r169 = load ptr, ptr %r143
  store i1 false, ptr %r169
  %r170 = load i1, ptr %r3
  br i1 %r170, label %if.then.63, label %if.else.64

if.then.63:
  %r171 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r171, i32 10, ptr null)
  %r172 = load { ptr, ptr, ptr }, ptr %r1
  %r173 = load i32, ptr %r4
  %r174 = add i32 %r173, 2
  call void @std.json.emitIndent({ ptr, ptr, ptr } %r172, i32 %r174, ptr null)
  br label %if.cont.65

if.else.64:
  br label %if.cont.65

if.cont.65:
  %r175 = phi i8 [ 0, %if.then.63 ], [ 0, %if.else.64 ]
  %r176 = load { ptr, ptr, ptr }, ptr %r1
  %r177 = load ptr, ptr %r158
  call void @std.json.emitJsonString({ ptr, ptr, ptr } %r176, ptr %r177, ptr null)
  %r178 = load i1, ptr %r3
  br i1 %r178, label %if.then.66, label %if.else.67

if.then.66:
  %r179 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r179, ptr @.str.17, ptr null)
  br label %if.cont.68

if.else.67:
  %r180 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r180, i32 58, ptr null)
  br label %if.cont.68

if.cont.68:
  %r181 = phi i8 [ 0, %if.then.66 ], [ 0, %if.else.67 ]
  %r182 = load { ptr, ptr, ptr }, ptr %r1
  %r183 = load ptr, ptr %r160
  %r184 = load i1, ptr %r3
  %r185 = load i32, ptr %r4
  %r186 = add i32 %r185, 2
  call void @std.json.emitValue({ ptr, ptr, ptr } %r182, ptr %r183, i1 %r184, i32 %r186, ptr null)
  %r187 = load ptr, ptr %r141
  %r188 = load ptr, ptr %r163
  store ptr %r188, ptr %r187
  br label %sw.cont.56

if.then.69:
  %r191 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r191, i32 10, ptr null)
  %r192 = load { ptr, ptr, ptr }, ptr %r1
  %r193 = load i32, ptr %r4
  call void @std.json.emitIndent({ ptr, ptr, ptr } %r192, i32 %r193, ptr null)
  br label %if.cont.71

if.else.70:
  br label %if.cont.71

if.cont.71:
  %r194 = phi i8 [ 0, %if.then.69 ], [ 0, %if.else.70 ]
  %r195 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r195, i32 125, ptr null)
  br label %match.cont.1
}

define internal ptr @std.json.expectLiteral({ ptr, i32, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r2 = alloca ptr
  %r6 = alloca i32
  %r9 = alloca ptr
  %r13 = alloca i32
  %r19 = alloca i32
  %r42 = alloca i32
  %r43 = alloca ptr
  %r44 = alloca i1
  %r45 = alloca ptr
  %r55 = alloca i32
  %r58 = alloca ptr
  %r86 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call i64 @gs_strlen(ptr %r3)
  %r5 = trunc i64 %r4 to i32
  store i32 %r5, ptr %r6
  %r7 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r11 = phi ptr [ %r10, %match.test.3 ]
  %r12 = load i32, ptr %r11
  store i32 %r12, ptr %r13
  %r14 = load i32, ptr %r13
  %r15 = load i32, ptr %r6
  %r16 = add i32 %r14, %r15
  %r17 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.6

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r8 = extractvalue { ptr, i32, ptr } %r7, 2
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  br label %match.cont.1

match.cont.4:
  %r21 = phi i32 [ %r20, %match.test.6 ]
  %r22 = icmp sgt i32 %r16, %r21
  br i1 %r22, label %if.then.7, label %if.else.8

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r18 = extractvalue { ptr, i32, ptr } %r17, 1
  store i32 %r18, ptr %r19
  %r20 = load i32, ptr %r19
  br label %match.cont.4

if.then.7:
  %r23 = load ptr, ptr %r2
  %r24 = call i64 @gs_strlen(ptr @.str.41)
  %r25 = call i64 @gs_strlen(ptr %r23)
  %r26 = add i64 %r24, %r25
  %r27 = add i64 %r26, 1
  %r28 = call ptr @gc_alloc_atomic_uninit(i64 %r27)
  call void @llvm.memcpy.p0.p0.i64(ptr %r28, ptr @.str.41, i64 %r24, i1 false)
  %r29 = getelementptr i8, ptr %r28, i64 %r24
  call void @llvm.memcpy.p0.p0.i64(ptr %r29, ptr %r23, i64 %r25, i1 false)
  %r30 = getelementptr i8, ptr %r28, i64 %r26
  store i8 0, ptr %r30
  %r31 = call i64 @gs_strlen(ptr %r28)
  %r32 = call i64 @gs_strlen(ptr @.str.42)
  %r33 = add i64 %r31, %r32
  %r34 = add i64 %r33, 1
  %r35 = call ptr @gc_alloc_atomic_uninit(i64 %r34)
  call void @llvm.memcpy.p0.p0.i64(ptr %r35, ptr %r28, i64 %r31, i1 false)
  %r36 = getelementptr i8, ptr %r35, i64 %r31
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr @.str.42, i64 %r32, i1 false)
  %r37 = getelementptr i8, ptr %r35, i64 %r33
  store i8 0, ptr %r37
  %r38 = call ptr @gc_alloc(i64 8)
  %r39 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 0
  store i32 1, ptr %r39
  %r40 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 1
  %r41 = getelementptr inbounds { ptr }, ptr %r40, i32 0, i32 0
  store ptr %r35, ptr %r41
  br label %if.cont.9

if.else.8:
  store i32 0, ptr %r42
  store ptr %r42, ptr %r43
  store i1 true, ptr %r44
  store ptr %r44, ptr %r45
  br label %while.cond.10

if.cont.9:
  %r125 = phi ptr [ %r38, %if.then.7 ], [ %r124, %if.cont.27 ]
  ret ptr %r125

while.cond.10:
  %r46 = load ptr, ptr %r43
  %r47 = load i32, ptr %r46
  %r48 = load i32, ptr %r6
  %r49 = icmp slt i32 %r47, %r48
  br i1 %r49, label %and.rhs.13, label %and.end.14

while.body.11:
  %r53 = load ptr, ptr %r43
  %r54 = load i32, ptr %r53
  store i32 %r54, ptr %r55
  %r56 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.17

while.end.12:
  %r82 = load ptr, ptr %r45
  %r83 = load i1, ptr %r82
  br i1 %r83, label %if.then.25, label %if.else.26

and.rhs.13:
  %r50 = load ptr, ptr %r45
  %r51 = load i1, ptr %r50
  br label %and.end.14

and.end.14:
  %r52 = phi i1 [ false, %while.cond.10 ], [ %r51, %and.rhs.13 ]
  br i1 %r52, label %while.body.11, label %while.end.12

match.cont.15:
  %r60 = phi ptr [ %r59, %match.test.17 ]
  %r61 = load i32, ptr %r13
  %r62 = load i32, ptr %r55
  %r63 = add i32 %r61, %r62
  %r64 = icmp slt i32 %r63, 0
  br i1 %r64, label %str.oob_trap.18, label %str.ok.19

match.fail.16:
  call void @gs_match_fail()
  unreachable

match.test.17:
  %r57 = extractvalue { ptr, i32, ptr } %r56, 0
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  br label %match.cont.15

str.oob_trap.18:
  call void @gs_bounds_fail(i32 %r63, i32 0)
  unreachable

str.ok.19:
  %r65 = sext i32 %r63 to i64
  %r66 = getelementptr i8, ptr %r60, i64 %r65
  %r67 = load i8, ptr %r66
  %r68 = zext i8 %r67 to i32
  %r69 = load ptr, ptr %r2
  %r70 = load i32, ptr %r55
  %r71 = icmp slt i32 %r70, 0
  br i1 %r71, label %str.oob_trap.20, label %str.ok.21

str.oob_trap.20:
  call void @gs_bounds_fail(i32 %r70, i32 0)
  unreachable

str.ok.21:
  %r72 = sext i32 %r70 to i64
  %r73 = getelementptr i8, ptr %r69, i64 %r72
  %r74 = load i8, ptr %r73
  %r75 = zext i8 %r74 to i32
  %r76 = icmp ne i32 %r68, %r75
  br i1 %r76, label %if.then.22, label %if.else.23

if.then.22:
  %r77 = load ptr, ptr %r45
  store i1 false, ptr %r77
  br label %if.cont.24

if.else.23:
  br label %if.cont.24

if.cont.24:
  %r78 = phi i8 [ 0, %if.then.22 ], [ 0, %if.else.23 ]
  %r79 = load ptr, ptr %r43
  %r80 = load i32, ptr %r55
  %r81 = add i32 %r80, 1
  store i32 %r81, ptr %r79
  br label %while.cond.10

if.then.25:
  %r84 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.30

if.else.26:
  %r96 = load ptr, ptr %r2
  %r97 = call i64 @gs_strlen(ptr @.str.43)
  %r98 = call i64 @gs_strlen(ptr %r96)
  %r99 = add i64 %r97, %r98
  %r100 = add i64 %r99, 1
  %r101 = call ptr @gc_alloc_atomic_uninit(i64 %r100)
  call void @llvm.memcpy.p0.p0.i64(ptr %r101, ptr @.str.43, i64 %r97, i1 false)
  %r102 = getelementptr i8, ptr %r101, i64 %r97
  call void @llvm.memcpy.p0.p0.i64(ptr %r102, ptr %r96, i64 %r98, i1 false)
  %r103 = getelementptr i8, ptr %r101, i64 %r99
  store i8 0, ptr %r103
  %r104 = call i64 @gs_strlen(ptr %r101)
  %r105 = call i64 @gs_strlen(ptr @.str.44)
  %r106 = add i64 %r104, %r105
  %r107 = add i64 %r106, 1
  %r108 = call ptr @gc_alloc_atomic_uninit(i64 %r107)
  call void @llvm.memcpy.p0.p0.i64(ptr %r108, ptr %r101, i64 %r104, i1 false)
  %r109 = getelementptr i8, ptr %r108, i64 %r104
  call void @llvm.memcpy.p0.p0.i64(ptr %r109, ptr @.str.44, i64 %r105, i1 false)
  %r110 = getelementptr i8, ptr %r108, i64 %r106
  store i8 0, ptr %r110
  %r111 = load i32, ptr %r13
  %r112 = call ptr @std.str.intToStr(i32 %r111, ptr null)
  %r113 = call i64 @gs_strlen(ptr %r108)
  %r114 = call i64 @gs_strlen(ptr %r112)
  %r115 = add i64 %r113, %r114
  %r116 = add i64 %r115, 1
  %r117 = call ptr @gc_alloc_atomic_uninit(i64 %r116)
  call void @llvm.memcpy.p0.p0.i64(ptr %r117, ptr %r108, i64 %r113, i1 false)
  %r118 = getelementptr i8, ptr %r117, i64 %r113
  call void @llvm.memcpy.p0.p0.i64(ptr %r118, ptr %r112, i64 %r114, i1 false)
  %r119 = getelementptr i8, ptr %r117, i64 %r115
  store i8 0, ptr %r119
  %r120 = call ptr @gc_alloc(i64 8)
  %r121 = getelementptr inbounds { i32, [1 x i32] }, ptr %r120, i32 0, i32 0
  store i32 1, ptr %r121
  %r122 = getelementptr inbounds { i32, [1 x i32] }, ptr %r120, i32 0, i32 1
  %r123 = getelementptr inbounds { ptr }, ptr %r122, i32 0, i32 0
  store ptr %r117, ptr %r123
  br label %if.cont.27

if.cont.27:
  %r124 = phi ptr [ %r92, %match.cont.28 ], [ %r120, %if.else.26 ]
  br label %if.cont.9

match.cont.28:
  %r88 = phi ptr [ %r87, %match.test.30 ]
  %r89 = load i32, ptr %r13
  %r90 = load i32, ptr %r6
  %r91 = add i32 %r89, %r90
  store i32 %r91, ptr %r88
  %r92 = call ptr @gc_alloc_atomic_uninit(i64 8)
  %r93 = getelementptr inbounds { i32, [1 x i32] }, ptr %r92, i32 0, i32 0
  store i32 0, ptr %r93
  %r94 = getelementptr inbounds { i32, [1 x i32] }, ptr %r92, i32 0, i32 1
  %r95 = getelementptr inbounds { i8 }, ptr %r94, i32 0, i32 0
  store i8 0, ptr %r95
  br label %if.cont.27

match.fail.29:
  call void @gs_match_fail()
  unreachable

match.test.30:
  %r85 = extractvalue { ptr, i32, ptr } %r84, 2
  store ptr %r85, ptr %r86
  %r87 = load ptr, ptr %r86
  br label %match.cont.28
}

define internal i32 @std.json.hexDigitByte(i32 %arg0, ptr %fvs) nounwind {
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
  %r7 = add i32 87, %r6
  br label %if.cont.3

if.cont.3:
  %r8 = phi i32 [ %r5, %if.then.1 ], [ %r7, %if.else.2 ]
  ret i32 %r8
}

define internal i32 @std.json.hexVal(i32 %arg0, ptr %fvs) nounwind {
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
  br i1 %r6, label %if.then.3, label %if.else.4

if.then.3:
  %r7 = load i32, ptr %r1
  %r8 = sub i32 %r7, 48
  br label %if.cont.5

if.else.4:
  %r9 = load i32, ptr %r1
  %r10 = icmp sge i32 %r9, 65
  br i1 %r10, label %and.rhs.6, label %and.end.7

if.cont.5:
  %r25 = phi i32 [ %r8, %if.then.3 ], [ %r24, %if.cont.10 ]
  ret i32 %r25

and.rhs.6:
  %r11 = load i32, ptr %r1
  %r12 = icmp sle i32 %r11, 70
  br label %and.end.7

and.end.7:
  %r13 = phi i1 [ false, %if.else.4 ], [ %r12, %and.rhs.6 ]
  br i1 %r13, label %if.then.8, label %if.else.9

if.then.8:
  %r14 = load i32, ptr %r1
  %r15 = sub i32 %r14, 55
  br label %if.cont.10

if.else.9:
  %r16 = load i32, ptr %r1
  %r17 = icmp sge i32 %r16, 97
  br i1 %r17, label %and.rhs.11, label %and.end.12

if.cont.10:
  %r24 = phi i32 [ %r15, %if.then.8 ], [ %r23, %if.cont.15 ]
  br label %if.cont.5

and.rhs.11:
  %r18 = load i32, ptr %r1
  %r19 = icmp sle i32 %r18, 102
  br label %and.end.12

and.end.12:
  %r20 = phi i1 [ false, %if.else.9 ], [ %r19, %and.rhs.11 ]
  br i1 %r20, label %if.then.13, label %if.else.14

if.then.13:
  %r21 = load i32, ptr %r1
  %r22 = sub i32 %r21, 87
  br label %if.cont.15

if.else.14:
  br label %if.cont.15

if.cont.15:
  %r23 = phi i32 [ %r22, %if.then.13 ], [ -1, %if.else.14 ]
  br label %if.cont.10
}

define internal ptr @std.json.parse(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r10 = alloca { ptr, i32, ptr }
  %r18 = alloca ptr
  %r27 = alloca ptr
  %r29 = alloca ptr
  %r33 = alloca ptr
  %r39 = alloca i32
  %r45 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @gs_strlen(ptr %r3)
  %r5 = trunc i64 %r4 to i32
  %r6 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r6
  %r7 = insertvalue { ptr, i32, ptr } undef, ptr %r2, 0
  %r8 = insertvalue { ptr, i32, ptr } %r7, i32 %r5, 1
  %r9 = insertvalue { ptr, i32, ptr } %r8, ptr %r6, 2
  store { ptr, i32, ptr } %r9, ptr %r10
  %r11 = load { ptr, i32, ptr }, ptr %r10
  %r12 = call ptr @std.json.parseValue({ ptr, i32, ptr } %r11, i32 0, ptr null)
  %r13 = getelementptr inbounds { i32, [1 x i32] }, ptr %r12, i32 0, i32 0
  %r14 = load i32, ptr %r13
  switch i32 %r14, label %sw.fail.4 [ i32 1, label %sw.arm.2 i32 0, label %sw.arm.3 ]

sw.cont.1:
  %r67 = phi ptr [ %r20, %sw.arm.2 ], [ %r66, %if.cont.13 ]
  ret ptr %r67

sw.arm.2:
  %r15 = getelementptr inbounds { i32, [1 x i32] }, ptr %r12, i32 0, i32 1
  %r16 = getelementptr inbounds { ptr }, ptr %r15, i32 0, i32 0
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = call ptr @gc_alloc(i64 8)
  %r21 = getelementptr inbounds { i32, [1 x i32] }, ptr %r20, i32 0, i32 0
  store i32 1, ptr %r21
  %r22 = getelementptr inbounds { i32, [1 x i32] }, ptr %r20, i32 0, i32 1
  %r23 = getelementptr inbounds { ptr }, ptr %r22, i32 0, i32 0
  store ptr %r19, ptr %r23
  br label %sw.cont.1

sw.arm.3:
  %r24 = getelementptr inbounds { i32, [1 x i32] }, ptr %r12, i32 0, i32 1
  %r25 = getelementptr inbounds { ptr }, ptr %r24, i32 0, i32 0
  %r26 = load ptr, ptr %r25
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  store ptr %r28, ptr %r29
  %r30 = load { ptr, i32, ptr }, ptr %r10
  call void @std.json.skipWs({ ptr, i32, ptr } %r30, ptr null)
  %r31 = load { ptr, i32, ptr }, ptr %r10
  br label %match.test.7

sw.fail.4:
  call void @gs_match_fail()
  unreachable

match.cont.5:
  %r35 = phi ptr [ %r34, %match.test.7 ]
  %r36 = load i32, ptr %r35
  %r37 = load { ptr, i32, ptr }, ptr %r10
  br label %match.test.10

match.fail.6:
  call void @gs_match_fail()
  unreachable

match.test.7:
  %r32 = extractvalue { ptr, i32, ptr } %r31, 2
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r33
  br label %match.cont.5

match.cont.8:
  %r41 = phi i32 [ %r40, %match.test.10 ]
  %r42 = icmp ne i32 %r36, %r41
  br i1 %r42, label %if.then.11, label %if.else.12

match.fail.9:
  call void @gs_match_fail()
  unreachable

match.test.10:
  %r38 = extractvalue { ptr, i32, ptr } %r37, 1
  store i32 %r38, ptr %r39
  %r40 = load i32, ptr %r39
  br label %match.cont.8

if.then.11:
  %r43 = load { ptr, i32, ptr }, ptr %r10
  br label %match.test.16

if.else.12:
  %r61 = load ptr, ptr %r29
  %r62 = call ptr @gc_alloc(i64 8)
  %r63 = getelementptr inbounds { i32, [1 x i32] }, ptr %r62, i32 0, i32 0
  store i32 0, ptr %r63
  %r64 = getelementptr inbounds { i32, [1 x i32] }, ptr %r62, i32 0, i32 1
  %r65 = getelementptr inbounds { ptr }, ptr %r64, i32 0, i32 0
  store ptr %r61, ptr %r65
  br label %if.cont.13

if.cont.13:
  %r66 = phi ptr [ %r57, %match.cont.14 ], [ %r62, %if.else.12 ]
  br label %sw.cont.1

match.cont.14:
  %r47 = phi ptr [ %r46, %match.test.16 ]
  %r48 = load i32, ptr %r47
  %r49 = call ptr @std.str.intToStr(i32 %r48, ptr null)
  %r50 = call i64 @gs_strlen(ptr @.str.45)
  %r51 = call i64 @gs_strlen(ptr %r49)
  %r52 = add i64 %r50, %r51
  %r53 = add i64 %r52, 1
  %r54 = call ptr @gc_alloc_atomic_uninit(i64 %r53)
  call void @llvm.memcpy.p0.p0.i64(ptr %r54, ptr @.str.45, i64 %r50, i1 false)
  %r55 = getelementptr i8, ptr %r54, i64 %r50
  call void @llvm.memcpy.p0.p0.i64(ptr %r55, ptr %r49, i64 %r51, i1 false)
  %r56 = getelementptr i8, ptr %r54, i64 %r52
  store i8 0, ptr %r56
  %r57 = call ptr @gc_alloc(i64 8)
  %r58 = getelementptr inbounds { i32, [1 x i32] }, ptr %r57, i32 0, i32 0
  store i32 1, ptr %r58
  %r59 = getelementptr inbounds { i32, [1 x i32] }, ptr %r57, i32 0, i32 1
  %r60 = getelementptr inbounds { ptr }, ptr %r59, i32 0, i32 0
  store ptr %r54, ptr %r60
  br label %if.cont.13

match.fail.15:
  call void @gs_match_fail()
  unreachable

match.test.16:
  %r44 = extractvalue { ptr, i32, ptr } %r43, 2
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r45
  br label %match.cont.14
}

define internal ptr @std.json.parseArray({ ptr, i32, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r2 = alloca i32
  %r5 = alloca i32
  %r12 = alloca i32
  %r22 = alloca ptr
  %r23 = alloca i1
  %r24 = alloca ptr
  %r26 = alloca ptr
  %r44 = alloca ptr
  %r50 = alloca ptr
  %r63 = alloca i32
  %r68 = alloca i32
  %r73 = alloca i32
  %r78 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load { ptr, i32, ptr }, ptr %r1
  %r4 = call i32 @std.json.bump({ ptr, i32, ptr } %r3, ptr null)
  store i32 %r4, ptr %r5
  %r6 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r6, ptr null)
  %r7 = load { ptr, i32, ptr }, ptr %r1
  %r8 = call i32 @std.json.peek({ ptr, i32, ptr } %r7, ptr null)
  %r9 = icmp eq i32 %r8, 93
  br i1 %r9, label %if.then.1, label %if.else.2

if.then.1:
  %r10 = load { ptr, i32, ptr }, ptr %r1
  %r11 = call i32 @std.json.bump({ ptr, i32, ptr } %r10, ptr null)
  store i32 %r11, ptr %r12
  %r13 = call ptr @gc_alloc(i64 16)
  %r14 = getelementptr inbounds { i32, [1 x i64] }, ptr %r13, i32 0, i32 0
  store i32 5, ptr %r14
  %r15 = getelementptr inbounds { i32, [1 x i64] }, ptr %r13, i32 0, i32 1
  %r16 = getelementptr inbounds { ptr }, ptr %r15, i32 0, i32 0
  store ptr @.adt.tag.0, ptr %r16
  %r17 = call ptr @gc_alloc(i64 8)
  %r18 = getelementptr inbounds { i32, [1 x i32] }, ptr %r17, i32 0, i32 0
  store i32 0, ptr %r18
  %r19 = getelementptr inbounds { i32, [1 x i32] }, ptr %r17, i32 0, i32 1
  %r20 = getelementptr inbounds { ptr }, ptr %r19, i32 0, i32 0
  store ptr %r13, ptr %r20
  br label %if.cont.3

if.else.2:
  %r21 = call ptr @gc_alloc(i64 8)
  store ptr @.adt.tag.0, ptr %r21
  store ptr %r21, ptr %r22
  store i1 false, ptr %r23
  store ptr %r23, ptr %r24
  %r25 = call ptr @gc_alloc(i64 8)
  store ptr @.str.46, ptr %r25
  store ptr %r25, ptr %r26
  br label %while.cond.4

if.cont.3:
  %r116 = phi ptr [ %r17, %if.then.1 ], [ %r115, %if.cont.24 ]
  ret ptr %r116

while.cond.4:
  %r27 = load ptr, ptr %r24
  %r28 = load i1, ptr %r27
  %r29 = xor i1 %r28, true
  br i1 %r29, label %and.rhs.7, label %and.end.8

while.body.5:
  %r36 = load { ptr, i32, ptr }, ptr %r1
  %r37 = load i32, ptr %r2
  %r38 = call ptr @std.json.parseValue({ ptr, i32, ptr } %r36, i32 %r37, ptr null)
  %r39 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 0
  %r40 = load i32, ptr %r39
  switch i32 %r40, label %sw.fail.12 [ i32 1, label %sw.arm.10 i32 0, label %sw.arm.11 ]

while.end.6:
  %r93 = load ptr, ptr %r26
  %r94 = load ptr, ptr %r93
  %r95 = call i64 @gs_strlen(ptr %r94)
  %r96 = trunc i64 %r95 to i32
  %r97 = icmp sgt i32 %r96, 0
  br i1 %r97, label %if.then.22, label %if.else.23

and.rhs.7:
  %r30 = load ptr, ptr %r26
  %r31 = load ptr, ptr %r30
  %r32 = call i64 @gs_strlen(ptr %r31)
  %r33 = trunc i64 %r32 to i32
  %r34 = icmp eq i32 %r33, 0
  br label %and.end.8

and.end.8:
  %r35 = phi i1 [ false, %while.cond.4 ], [ %r34, %and.rhs.7 ]
  br i1 %r35, label %while.body.5, label %while.end.6

sw.cont.9:
  %r92 = phi i8 [ 0, %sw.arm.10 ], [ %r91, %if.cont.15 ]
  br label %while.cond.4

sw.arm.10:
  %r41 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 1
  %r42 = getelementptr inbounds { ptr }, ptr %r41, i32 0, i32 0
  %r43 = load ptr, ptr %r42
  store ptr %r43, ptr %r44
  %r45 = load ptr, ptr %r26
  %r46 = load ptr, ptr %r44
  store ptr %r46, ptr %r45
  br label %sw.cont.9

sw.arm.11:
  %r47 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 1
  %r48 = getelementptr inbounds { ptr }, ptr %r47, i32 0, i32 0
  %r49 = load ptr, ptr %r48
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r22
  %r52 = load ptr, ptr %r50
  %r53 = load ptr, ptr %r22
  %r54 = load ptr, ptr %r53
  %r55 = call ptr @gc_alloc(i64 12)
  %r56 = getelementptr inbounds { i32, [2 x i32] }, ptr %r55, i32 0, i32 0
  store i32 1, ptr %r56
  %r57 = getelementptr inbounds { i32, [2 x i32] }, ptr %r55, i32 0, i32 1
  %r58 = getelementptr inbounds { ptr, ptr }, ptr %r57, i32 0, i32 0
  store ptr %r52, ptr %r58
  %r59 = getelementptr inbounds { ptr, ptr }, ptr %r57, i32 0, i32 1
  store ptr %r54, ptr %r59
  store ptr %r55, ptr %r51
  %r60 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r60, ptr null)
  %r61 = load { ptr, i32, ptr }, ptr %r1
  %r62 = call i32 @std.json.peek({ ptr, i32, ptr } %r61, ptr null)
  store i32 %r62, ptr %r63
  %r64 = load i32, ptr %r63
  %r65 = icmp eq i32 %r64, 44
  br i1 %r65, label %if.then.13, label %if.else.14

sw.fail.12:
  call void @gs_match_fail()
  unreachable

if.then.13:
  %r66 = load { ptr, i32, ptr }, ptr %r1
  %r67 = call i32 @std.json.bump({ ptr, i32, ptr } %r66, ptr null)
  store i32 %r67, ptr %r68
  br label %if.cont.15

if.else.14:
  %r69 = load i32, ptr %r63
  %r70 = icmp eq i32 %r69, 93
  br i1 %r70, label %if.then.16, label %if.else.17

if.cont.15:
  %r91 = phi i8 [ 0, %if.then.13 ], [ %r90, %if.cont.18 ]
  br label %sw.cont.9

if.then.16:
  %r71 = load { ptr, i32, ptr }, ptr %r1
  %r72 = call i32 @std.json.bump({ ptr, i32, ptr } %r71, ptr null)
  store i32 %r72, ptr %r73
  %r74 = load ptr, ptr %r24
  store i1 true, ptr %r74
  br label %if.cont.18

if.else.17:
  %r75 = load ptr, ptr %r26
  %r76 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.21

if.cont.18:
  %r90 = phi i8 [ 0, %if.then.16 ], [ 0, %match.cont.19 ]
  br label %if.cont.15

match.cont.19:
  %r80 = phi ptr [ %r79, %match.test.21 ]
  %r81 = load i32, ptr %r80
  %r82 = call ptr @std.str.intToStr(i32 %r81, ptr null)
  %r83 = call i64 @gs_strlen(ptr @.str.47)
  %r84 = call i64 @gs_strlen(ptr %r82)
  %r85 = add i64 %r83, %r84
  %r86 = add i64 %r85, 1
  %r87 = call ptr @gc_alloc_atomic_uninit(i64 %r86)
  call void @llvm.memcpy.p0.p0.i64(ptr %r87, ptr @.str.47, i64 %r83, i1 false)
  %r88 = getelementptr i8, ptr %r87, i64 %r83
  call void @llvm.memcpy.p0.p0.i64(ptr %r88, ptr %r82, i64 %r84, i1 false)
  %r89 = getelementptr i8, ptr %r87, i64 %r85
  store i8 0, ptr %r89
  store ptr %r87, ptr %r75
  br label %if.cont.18

match.fail.20:
  call void @gs_match_fail()
  unreachable

match.test.21:
  %r77 = extractvalue { ptr, i32, ptr } %r76, 2
  store ptr %r77, ptr %r78
  %r79 = load ptr, ptr %r78
  br label %match.cont.19

if.then.22:
  %r98 = load ptr, ptr %r26
  %r99 = load ptr, ptr %r98
  %r100 = call ptr @gc_alloc(i64 8)
  %r101 = getelementptr inbounds { i32, [1 x i32] }, ptr %r100, i32 0, i32 0
  store i32 1, ptr %r101
  %r102 = getelementptr inbounds { i32, [1 x i32] }, ptr %r100, i32 0, i32 1
  %r103 = getelementptr inbounds { ptr }, ptr %r102, i32 0, i32 0
  store ptr %r99, ptr %r103
  br label %if.cont.24

if.else.23:
  %r104 = load ptr, ptr %r22
  %r105 = load ptr, ptr %r104
  %r106 = call ptr @"std.list.listRev_std$codec$Value"(ptr %r105, ptr null)
  %r107 = call ptr @gc_alloc(i64 16)
  %r108 = getelementptr inbounds { i32, [1 x i64] }, ptr %r107, i32 0, i32 0
  store i32 5, ptr %r108
  %r109 = getelementptr inbounds { i32, [1 x i64] }, ptr %r107, i32 0, i32 1
  %r110 = getelementptr inbounds { ptr }, ptr %r109, i32 0, i32 0
  store ptr %r106, ptr %r110
  %r111 = call ptr @gc_alloc(i64 8)
  %r112 = getelementptr inbounds { i32, [1 x i32] }, ptr %r111, i32 0, i32 0
  store i32 0, ptr %r112
  %r113 = getelementptr inbounds { i32, [1 x i32] }, ptr %r111, i32 0, i32 1
  %r114 = getelementptr inbounds { ptr }, ptr %r113, i32 0, i32 0
  store ptr %r107, ptr %r114
  br label %if.cont.24

if.cont.24:
  %r115 = phi ptr [ %r100, %if.then.22 ], [ %r111, %if.else.23 ]
  br label %if.cont.3
}

define internal ptr @std.json.parseNumber({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r4 = alloca ptr
  %r8 = alloca i32
  %r9 = alloca i1
  %r10 = alloca ptr
  %r16 = alloca i32
  %r20 = alloca ptr
  %r24 = alloca i32
  %r34 = alloca i32
  %r37 = alloca ptr
  %r62 = alloca i32
  %r65 = alloca ptr
  %r69 = alloca i32
  %r79 = alloca i32
  %r82 = alloca ptr
  %r90 = alloca ptr
  %r98 = alloca i32
  %r107 = alloca i32
  %r110 = alloca i32
  %r118 = alloca i32
  %r129 = alloca i32
  %r133 = alloca ptr
  %r137 = alloca i32
  %r156 = alloca ptr
  %r169 = alloca ptr
  %r179 = alloca double
  %r192 = alloca ptr
  %r206 = alloca i64
  %r219 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  %r2 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi ptr [ %r5, %match.test.3 ]
  %r7 = load i32, ptr %r6
  store i32 %r7, ptr %r8
  store i1 false, ptr %r9
  store ptr %r9, ptr %r10
  %r11 = load { ptr, i32, ptr }, ptr %r1
  %r12 = call i32 @std.json.peek({ ptr, i32, ptr } %r11, ptr null)
  %r13 = icmp eq i32 %r12, 45
  br i1 %r13, label %if.then.4, label %if.else.5

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, i32, ptr } %r2, 2
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  br label %match.cont.1

if.then.4:
  %r14 = load { ptr, i32, ptr }, ptr %r1
  %r15 = call i32 @std.json.bump({ ptr, i32, ptr } %r14, ptr null)
  store i32 %r15, ptr %r16
  br label %if.cont.6

if.else.5:
  br label %if.cont.6

if.cont.6:
  %r17 = phi i8 [ 0, %if.then.4 ], [ 0, %if.else.5 ]
  %r18 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.9

match.cont.7:
  %r22 = phi ptr [ %r21, %match.test.9 ]
  %r23 = load i32, ptr %r22
  store i32 %r23, ptr %r24
  br label %while.cond.10

match.fail.8:
  call void @gs_match_fail()
  unreachable

match.test.9:
  %r19 = extractvalue { ptr, i32, ptr } %r18, 2
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r20
  br label %match.cont.7

while.cond.10:
  %r25 = load { ptr, i32, ptr }, ptr %r1
  %r26 = call i32 @std.json.peek({ ptr, i32, ptr } %r25, ptr null)
  %r27 = icmp sge i32 %r26, 48
  br i1 %r27, label %and.rhs.13, label %and.end.14

while.body.11:
  %r32 = load { ptr, i32, ptr }, ptr %r1
  %r33 = call i32 @std.json.bump({ ptr, i32, ptr } %r32, ptr null)
  store i32 %r33, ptr %r34
  br label %while.cond.10

while.end.12:
  %r35 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.17

and.rhs.13:
  %r28 = load { ptr, i32, ptr }, ptr %r1
  %r29 = call i32 @std.json.peek({ ptr, i32, ptr } %r28, ptr null)
  %r30 = icmp sle i32 %r29, 57
  br label %and.end.14

and.end.14:
  %r31 = phi i1 [ false, %while.cond.10 ], [ %r30, %and.rhs.13 ]
  br i1 %r31, label %while.body.11, label %while.end.12

match.cont.15:
  %r39 = phi ptr [ %r38, %match.test.17 ]
  %r40 = load i32, ptr %r39
  %r41 = load i32, ptr %r24
  %r42 = icmp eq i32 %r40, %r41
  br i1 %r42, label %if.then.18, label %if.else.19

match.fail.16:
  call void @gs_match_fail()
  unreachable

match.test.17:
  %r36 = extractvalue { ptr, i32, ptr } %r35, 2
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r37
  br label %match.cont.15

if.then.18:
  %r43 = load i32, ptr %r8
  %r44 = call ptr @std.str.intToStr(i32 %r43, ptr null)
  %r45 = call i64 @gs_strlen(ptr @.str.48)
  %r46 = call i64 @gs_strlen(ptr %r44)
  %r47 = add i64 %r45, %r46
  %r48 = add i64 %r47, 1
  %r49 = call ptr @gc_alloc_atomic_uninit(i64 %r48)
  call void @llvm.memcpy.p0.p0.i64(ptr %r49, ptr @.str.48, i64 %r45, i1 false)
  %r50 = getelementptr i8, ptr %r49, i64 %r45
  call void @llvm.memcpy.p0.p0.i64(ptr %r50, ptr %r44, i64 %r46, i1 false)
  %r51 = getelementptr i8, ptr %r49, i64 %r47
  store i8 0, ptr %r51
  %r52 = call ptr @gc_alloc(i64 8)
  %r53 = getelementptr inbounds { i32, [1 x i32] }, ptr %r52, i32 0, i32 0
  store i32 1, ptr %r53
  %r54 = getelementptr inbounds { i32, [1 x i32] }, ptr %r52, i32 0, i32 1
  %r55 = getelementptr inbounds { ptr }, ptr %r54, i32 0, i32 0
  store ptr %r49, ptr %r55
  br label %if.cont.20

if.else.19:
  %r56 = load { ptr, i32, ptr }, ptr %r1
  %r57 = call i32 @std.json.peek({ ptr, i32, ptr } %r56, ptr null)
  %r58 = icmp eq i32 %r57, 46
  br i1 %r58, label %if.then.21, label %if.else.22

if.cont.20:
  %r228 = phi ptr [ %r52, %if.then.18 ], [ %r227, %if.cont.61 ]
  ret ptr %r228

if.then.21:
  %r59 = load ptr, ptr %r10
  store i1 true, ptr %r59
  %r60 = load { ptr, i32, ptr }, ptr %r1
  %r61 = call i32 @std.json.bump({ ptr, i32, ptr } %r60, ptr null)
  store i32 %r61, ptr %r62
  %r63 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.26

if.else.22:
  br label %if.cont.23

if.cont.23:
  %r95 = phi i8 [ %r94, %if.cont.37 ], [ 0, %if.else.22 ]
  %r96 = load { ptr, i32, ptr }, ptr %r1
  %r97 = call i32 @std.json.peek({ ptr, i32, ptr } %r96, ptr null)
  store i32 %r97, ptr %r98
  %r99 = load i32, ptr %r98
  %r100 = icmp eq i32 %r99, 101
  br i1 %r100, label %or.end.42, label %or.rhs.41

match.cont.24:
  %r67 = phi ptr [ %r66, %match.test.26 ]
  %r68 = load i32, ptr %r67
  store i32 %r68, ptr %r69
  br label %while.cond.27

match.fail.25:
  call void @gs_match_fail()
  unreachable

match.test.26:
  %r64 = extractvalue { ptr, i32, ptr } %r63, 2
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r65
  br label %match.cont.24

while.cond.27:
  %r70 = load { ptr, i32, ptr }, ptr %r1
  %r71 = call i32 @std.json.peek({ ptr, i32, ptr } %r70, ptr null)
  %r72 = icmp sge i32 %r71, 48
  br i1 %r72, label %and.rhs.30, label %and.end.31

while.body.28:
  %r77 = load { ptr, i32, ptr }, ptr %r1
  %r78 = call i32 @std.json.bump({ ptr, i32, ptr } %r77, ptr null)
  store i32 %r78, ptr %r79
  br label %while.cond.27

while.end.29:
  %r80 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.34

and.rhs.30:
  %r73 = load { ptr, i32, ptr }, ptr %r1
  %r74 = call i32 @std.json.peek({ ptr, i32, ptr } %r73, ptr null)
  %r75 = icmp sle i32 %r74, 57
  br label %and.end.31

and.end.31:
  %r76 = phi i1 [ false, %while.cond.27 ], [ %r75, %and.rhs.30 ]
  br i1 %r76, label %while.body.28, label %while.end.29

match.cont.32:
  %r84 = phi ptr [ %r83, %match.test.34 ]
  %r85 = load i32, ptr %r84
  %r86 = load i32, ptr %r69
  %r87 = icmp eq i32 %r85, %r86
  br i1 %r87, label %if.then.35, label %if.else.36

match.fail.33:
  call void @gs_match_fail()
  unreachable

match.test.34:
  %r81 = extractvalue { ptr, i32, ptr } %r80, 2
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r82
  br label %match.cont.32

if.then.35:
  %r88 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.40

if.else.36:
  br label %if.cont.37

if.cont.37:
  %r94 = phi i8 [ 0, %match.cont.38 ], [ 0, %if.else.36 ]
  br label %if.cont.23

match.cont.38:
  %r92 = phi ptr [ %r91, %match.test.40 ]
  %r93 = load i32, ptr %r8
  store i32 %r93, ptr %r92
  br label %if.cont.37

match.fail.39:
  call void @gs_match_fail()
  unreachable

match.test.40:
  %r89 = extractvalue { ptr, i32, ptr } %r88, 2
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r90
  br label %match.cont.38

or.rhs.41:
  %r101 = load i32, ptr %r98
  %r102 = icmp eq i32 %r101, 69
  br label %or.end.42

or.end.42:
  %r103 = phi i1 [ true, %if.cont.23 ], [ %r102, %or.rhs.41 ]
  br i1 %r103, label %if.then.43, label %if.else.44

if.then.43:
  %r104 = load ptr, ptr %r10
  store i1 true, ptr %r104
  %r105 = load { ptr, i32, ptr }, ptr %r1
  %r106 = call i32 @std.json.bump({ ptr, i32, ptr } %r105, ptr null)
  store i32 %r106, ptr %r107
  %r108 = load { ptr, i32, ptr }, ptr %r1
  %r109 = call i32 @std.json.peek({ ptr, i32, ptr } %r108, ptr null)
  store i32 %r109, ptr %r110
  %r111 = load i32, ptr %r110
  %r112 = icmp eq i32 %r111, 43
  br i1 %r112, label %or.end.47, label %or.rhs.46

if.else.44:
  br label %if.cont.45

if.cont.45:
  %r130 = phi i8 [ 0, %while.end.53 ], [ 0, %if.else.44 ]
  %r131 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.58

or.rhs.46:
  %r113 = load i32, ptr %r110
  %r114 = icmp eq i32 %r113, 45
  br label %or.end.47

or.end.47:
  %r115 = phi i1 [ true, %if.then.43 ], [ %r114, %or.rhs.46 ]
  br i1 %r115, label %if.then.48, label %if.else.49

if.then.48:
  %r116 = load { ptr, i32, ptr }, ptr %r1
  %r117 = call i32 @std.json.bump({ ptr, i32, ptr } %r116, ptr null)
  store i32 %r117, ptr %r118
  br label %if.cont.50

if.else.49:
  br label %if.cont.50

if.cont.50:
  %r119 = phi i8 [ 0, %if.then.48 ], [ 0, %if.else.49 ]
  br label %while.cond.51

while.cond.51:
  %r120 = load { ptr, i32, ptr }, ptr %r1
  %r121 = call i32 @std.json.peek({ ptr, i32, ptr } %r120, ptr null)
  %r122 = icmp sge i32 %r121, 48
  br i1 %r122, label %and.rhs.54, label %and.end.55

while.body.52:
  %r127 = load { ptr, i32, ptr }, ptr %r1
  %r128 = call i32 @std.json.bump({ ptr, i32, ptr } %r127, ptr null)
  store i32 %r128, ptr %r129
  br label %while.cond.51

while.end.53:
  br label %if.cont.45

and.rhs.54:
  %r123 = load { ptr, i32, ptr }, ptr %r1
  %r124 = call i32 @std.json.peek({ ptr, i32, ptr } %r123, ptr null)
  %r125 = icmp sle i32 %r124, 57
  br label %and.end.55

and.end.55:
  %r126 = phi i1 [ false, %while.cond.51 ], [ %r125, %and.rhs.54 ]
  br i1 %r126, label %while.body.52, label %while.end.53

match.cont.56:
  %r135 = phi ptr [ %r134, %match.test.58 ]
  %r136 = load i32, ptr %r135
  store i32 %r136, ptr %r137
  %r138 = load i32, ptr %r137
  %r139 = load i32, ptr %r8
  %r140 = icmp sle i32 %r138, %r139
  br i1 %r140, label %if.then.59, label %if.else.60

match.fail.57:
  call void @gs_match_fail()
  unreachable

match.test.58:
  %r132 = extractvalue { ptr, i32, ptr } %r131, 2
  store ptr %r132, ptr %r133
  %r134 = load ptr, ptr %r133
  br label %match.cont.56

if.then.59:
  %r141 = load i32, ptr %r8
  %r142 = call ptr @std.str.intToStr(i32 %r141, ptr null)
  %r143 = call i64 @gs_strlen(ptr @.str.48)
  %r144 = call i64 @gs_strlen(ptr %r142)
  %r145 = add i64 %r143, %r144
  %r146 = add i64 %r145, 1
  %r147 = call ptr @gc_alloc_atomic_uninit(i64 %r146)
  call void @llvm.memcpy.p0.p0.i64(ptr %r147, ptr @.str.48, i64 %r143, i1 false)
  %r148 = getelementptr i8, ptr %r147, i64 %r143
  call void @llvm.memcpy.p0.p0.i64(ptr %r148, ptr %r142, i64 %r144, i1 false)
  %r149 = getelementptr i8, ptr %r147, i64 %r145
  store i8 0, ptr %r149
  %r150 = call ptr @gc_alloc(i64 8)
  %r151 = getelementptr inbounds { i32, [1 x i32] }, ptr %r150, i32 0, i32 0
  store i32 1, ptr %r151
  %r152 = getelementptr inbounds { i32, [1 x i32] }, ptr %r150, i32 0, i32 1
  %r153 = getelementptr inbounds { ptr }, ptr %r152, i32 0, i32 0
  store ptr %r147, ptr %r153
  br label %if.cont.61

if.else.60:
  %r154 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.64

if.cont.61:
  %r227 = phi ptr [ %r150, %if.then.59 ], [ %r226, %if.cont.67 ]
  br label %if.cont.20

match.cont.62:
  %r158 = phi ptr [ %r157, %match.test.64 ]
  %r159 = load i32, ptr %r8
  %r160 = load i32, ptr %r137
  %r161 = load i32, ptr %r8
  %r162 = sub i32 %r160, %r161
  %r163 = sext i32 %r159 to i64
  %r164 = sext i32 %r162 to i64
  %r165 = add i64 %r164, 1
  %r166 = call ptr @gc_alloc_atomic_uninit(i64 %r165)
  %r167 = getelementptr i8, ptr %r158, i64 %r163
  call void @llvm.memcpy.p0.p0.i64(ptr %r166, ptr %r167, i64 %r164, i1 false)
  %r168 = getelementptr i8, ptr %r166, i64 %r164
  store i8 0, ptr %r168
  store ptr %r166, ptr %r169
  %r170 = load ptr, ptr %r10
  %r171 = load i1, ptr %r170
  br i1 %r171, label %if.then.65, label %if.else.66

match.fail.63:
  call void @gs_match_fail()
  unreachable

match.test.64:
  %r155 = extractvalue { ptr, i32, ptr } %r154, 0
  store ptr %r155, ptr %r156
  %r157 = load ptr, ptr %r156
  br label %match.cont.62

if.then.65:
  %r172 = load ptr, ptr %r169
  %r173 = call ptr @std.str.parseFloat(ptr %r172, ptr null)
  %r174 = getelementptr inbounds { i32, [1 x i64] }, ptr %r173, i32 0, i32 0
  %r175 = load i32, ptr %r174
  switch i32 %r175, label %sw.fail.71 [ i32 0, label %sw.arm.69 i32 1, label %sw.arm.70 ]

if.else.66:
  %r199 = load ptr, ptr %r169
  %r200 = call ptr @std.str.parseInt64(ptr %r199, ptr null)
  %r201 = getelementptr inbounds { i32, [1 x i64] }, ptr %r200, i32 0, i32 0
  %r202 = load i32, ptr %r201
  switch i32 %r202, label %sw.fail.75 [ i32 0, label %sw.arm.73 i32 1, label %sw.arm.74 ]

if.cont.67:
  %r226 = phi ptr [ %r198, %sw.cont.68 ], [ %r225, %sw.cont.72 ]
  br label %if.cont.61

sw.cont.68:
  %r198 = phi ptr [ %r185, %sw.arm.69 ], [ %r194, %sw.arm.70 ]
  br label %if.cont.67

sw.arm.69:
  %r176 = getelementptr inbounds { i32, [1 x i64] }, ptr %r173, i32 0, i32 1
  %r177 = getelementptr inbounds { double }, ptr %r176, i32 0, i32 0
  %r178 = load double, ptr %r177
  store double %r178, ptr %r179
  %r180 = load double, ptr %r179
  %r181 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r182 = getelementptr inbounds { i32, [1 x i64] }, ptr %r181, i32 0, i32 0
  store i32 3, ptr %r182
  %r183 = getelementptr inbounds { i32, [1 x i64] }, ptr %r181, i32 0, i32 1
  %r184 = getelementptr inbounds { double }, ptr %r183, i32 0, i32 0
  store double %r180, ptr %r184
  %r185 = call ptr @gc_alloc(i64 8)
  %r186 = getelementptr inbounds { i32, [1 x i32] }, ptr %r185, i32 0, i32 0
  store i32 0, ptr %r186
  %r187 = getelementptr inbounds { i32, [1 x i32] }, ptr %r185, i32 0, i32 1
  %r188 = getelementptr inbounds { ptr }, ptr %r187, i32 0, i32 0
  store ptr %r181, ptr %r188
  br label %sw.cont.68

sw.arm.70:
  %r189 = getelementptr inbounds { i32, [1 x i64] }, ptr %r173, i32 0, i32 1
  %r190 = getelementptr inbounds { ptr }, ptr %r189, i32 0, i32 0
  %r191 = load ptr, ptr %r190
  store ptr %r191, ptr %r192
  %r193 = load ptr, ptr %r192
  %r194 = call ptr @gc_alloc(i64 8)
  %r195 = getelementptr inbounds { i32, [1 x i32] }, ptr %r194, i32 0, i32 0
  store i32 1, ptr %r195
  %r196 = getelementptr inbounds { i32, [1 x i32] }, ptr %r194, i32 0, i32 1
  %r197 = getelementptr inbounds { ptr }, ptr %r196, i32 0, i32 0
  store ptr %r193, ptr %r197
  br label %sw.cont.68

sw.fail.71:
  call void @gs_match_fail()
  unreachable

sw.cont.72:
  %r225 = phi ptr [ %r212, %sw.arm.73 ], [ %r221, %sw.arm.74 ]
  br label %if.cont.67

sw.arm.73:
  %r203 = getelementptr inbounds { i32, [1 x i64] }, ptr %r200, i32 0, i32 1
  %r204 = getelementptr inbounds { i64 }, ptr %r203, i32 0, i32 0
  %r205 = load i64, ptr %r204
  store i64 %r205, ptr %r206
  %r207 = load i64, ptr %r206
  %r208 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r209 = getelementptr inbounds { i32, [1 x i64] }, ptr %r208, i32 0, i32 0
  store i32 2, ptr %r209
  %r210 = getelementptr inbounds { i32, [1 x i64] }, ptr %r208, i32 0, i32 1
  %r211 = getelementptr inbounds { i64 }, ptr %r210, i32 0, i32 0
  store i64 %r207, ptr %r211
  %r212 = call ptr @gc_alloc(i64 8)
  %r213 = getelementptr inbounds { i32, [1 x i32] }, ptr %r212, i32 0, i32 0
  store i32 0, ptr %r213
  %r214 = getelementptr inbounds { i32, [1 x i32] }, ptr %r212, i32 0, i32 1
  %r215 = getelementptr inbounds { ptr }, ptr %r214, i32 0, i32 0
  store ptr %r208, ptr %r215
  br label %sw.cont.72

sw.arm.74:
  %r216 = getelementptr inbounds { i32, [1 x i64] }, ptr %r200, i32 0, i32 1
  %r217 = getelementptr inbounds { ptr }, ptr %r216, i32 0, i32 0
  %r218 = load ptr, ptr %r217
  store ptr %r218, ptr %r219
  %r220 = load ptr, ptr %r219
  %r221 = call ptr @gc_alloc(i64 8)
  %r222 = getelementptr inbounds { i32, [1 x i32] }, ptr %r221, i32 0, i32 0
  store i32 1, ptr %r222
  %r223 = getelementptr inbounds { i32, [1 x i32] }, ptr %r221, i32 0, i32 1
  %r224 = getelementptr inbounds { ptr }, ptr %r223, i32 0, i32 0
  store ptr %r220, ptr %r224
  br label %sw.cont.72

sw.fail.75:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @std.json.parseObject({ ptr, i32, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r2 = alloca i32
  %r5 = alloca i32
  %r12 = alloca i32
  %r22 = alloca ptr
  %r23 = alloca i1
  %r24 = alloca ptr
  %r26 = alloca ptr
  %r44 = alloca ptr
  %r50 = alloca ptr
  %r58 = alloca ptr
  %r72 = alloca i32
  %r81 = alloca ptr
  %r87 = alloca ptr
  %r103 = alloca i32
  %r108 = alloca i32
  %r113 = alloca i32
  %r118 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load { ptr, i32, ptr }, ptr %r1
  %r4 = call i32 @std.json.bump({ ptr, i32, ptr } %r3, ptr null)
  store i32 %r4, ptr %r5
  %r6 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r6, ptr null)
  %r7 = load { ptr, i32, ptr }, ptr %r1
  %r8 = call i32 @std.json.peek({ ptr, i32, ptr } %r7, ptr null)
  %r9 = icmp eq i32 %r8, 125
  br i1 %r9, label %if.then.1, label %if.else.2

if.then.1:
  %r10 = load { ptr, i32, ptr }, ptr %r1
  %r11 = call i32 @std.json.bump({ ptr, i32, ptr } %r10, ptr null)
  store i32 %r11, ptr %r12
  %r13 = call ptr @gc_alloc(i64 16)
  %r14 = getelementptr inbounds { i32, [1 x i64] }, ptr %r13, i32 0, i32 0
  store i32 6, ptr %r14
  %r15 = getelementptr inbounds { i32, [1 x i64] }, ptr %r13, i32 0, i32 1
  %r16 = getelementptr inbounds { ptr }, ptr %r15, i32 0, i32 0
  store ptr @.adt.tag.0, ptr %r16
  %r17 = call ptr @gc_alloc(i64 8)
  %r18 = getelementptr inbounds { i32, [1 x i32] }, ptr %r17, i32 0, i32 0
  store i32 0, ptr %r18
  %r19 = getelementptr inbounds { i32, [1 x i32] }, ptr %r17, i32 0, i32 1
  %r20 = getelementptr inbounds { ptr }, ptr %r19, i32 0, i32 0
  store ptr %r13, ptr %r20
  br label %if.cont.3

if.else.2:
  %r21 = call ptr @gc_alloc(i64 8)
  store ptr @.adt.tag.0, ptr %r21
  store ptr %r21, ptr %r22
  store i1 false, ptr %r23
  store ptr %r23, ptr %r24
  %r25 = call ptr @gc_alloc(i64 8)
  store ptr @.str.46, ptr %r25
  store ptr %r25, ptr %r26
  br label %while.cond.4

if.cont.3:
  %r158 = phi ptr [ %r17, %if.then.1 ], [ %r157, %if.cont.34 ]
  ret ptr %r158

while.cond.4:
  %r27 = load ptr, ptr %r24
  %r28 = load i1, ptr %r27
  %r29 = xor i1 %r28, true
  br i1 %r29, label %and.rhs.7, label %and.end.8

while.body.5:
  %r36 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r36, ptr null)
  %r37 = load { ptr, i32, ptr }, ptr %r1
  %r38 = call ptr @std.json.parseStringRaw({ ptr, i32, ptr } %r37, ptr null)
  %r39 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 0
  %r40 = load i32, ptr %r39
  switch i32 %r40, label %sw.fail.12 [ i32 1, label %sw.arm.10 i32 0, label %sw.arm.11 ]

while.end.6:
  %r135 = load ptr, ptr %r26
  %r136 = load ptr, ptr %r135
  %r137 = call i64 @gs_strlen(ptr %r136)
  %r138 = trunc i64 %r137 to i32
  %r139 = icmp sgt i32 %r138, 0
  br i1 %r139, label %if.then.32, label %if.else.33

and.rhs.7:
  %r30 = load ptr, ptr %r26
  %r31 = load ptr, ptr %r30
  %r32 = call i64 @gs_strlen(ptr %r31)
  %r33 = trunc i64 %r32 to i32
  %r34 = icmp eq i32 %r33, 0
  br label %and.end.8

and.end.8:
  %r35 = phi i1 [ false, %while.cond.4 ], [ %r34, %and.rhs.7 ]
  br i1 %r35, label %while.body.5, label %while.end.6

sw.cont.9:
  %r134 = phi i8 [ 0, %sw.arm.10 ], [ %r133, %if.cont.15 ]
  br label %while.cond.4

sw.arm.10:
  %r41 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 1
  %r42 = getelementptr inbounds { ptr }, ptr %r41, i32 0, i32 0
  %r43 = load ptr, ptr %r42
  store ptr %r43, ptr %r44
  %r45 = load ptr, ptr %r26
  %r46 = load ptr, ptr %r44
  store ptr %r46, ptr %r45
  br label %sw.cont.9

sw.arm.11:
  %r47 = getelementptr inbounds { i32, [1 x i32] }, ptr %r38, i32 0, i32 1
  %r48 = getelementptr inbounds { ptr }, ptr %r47, i32 0, i32 0
  %r49 = load ptr, ptr %r48
  store ptr %r49, ptr %r50
  %r51 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r51, ptr null)
  %r52 = load { ptr, i32, ptr }, ptr %r1
  %r53 = call i32 @std.json.peek({ ptr, i32, ptr } %r52, ptr null)
  %r54 = icmp ne i32 %r53, 58
  br i1 %r54, label %if.then.13, label %if.else.14

sw.fail.12:
  call void @gs_match_fail()
  unreachable

if.then.13:
  %r55 = load ptr, ptr %r26
  %r56 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.18

if.else.14:
  %r70 = load { ptr, i32, ptr }, ptr %r1
  %r71 = call i32 @std.json.bump({ ptr, i32, ptr } %r70, ptr null)
  store i32 %r71, ptr %r72
  %r73 = load { ptr, i32, ptr }, ptr %r1
  %r74 = load i32, ptr %r2
  %r75 = call ptr @std.json.parseValue({ ptr, i32, ptr } %r73, i32 %r74, ptr null)
  %r76 = getelementptr inbounds { i32, [1 x i32] }, ptr %r75, i32 0, i32 0
  %r77 = load i32, ptr %r76
  switch i32 %r77, label %sw.fail.22 [ i32 1, label %sw.arm.20 i32 0, label %sw.arm.21 ]

if.cont.15:
  %r133 = phi i8 [ 0, %match.cont.16 ], [ %r132, %sw.cont.19 ]
  br label %sw.cont.9

match.cont.16:
  %r60 = phi ptr [ %r59, %match.test.18 ]
  %r61 = load i32, ptr %r60
  %r62 = call ptr @std.str.intToStr(i32 %r61, ptr null)
  %r63 = call i64 @gs_strlen(ptr @.str.49)
  %r64 = call i64 @gs_strlen(ptr %r62)
  %r65 = add i64 %r63, %r64
  %r66 = add i64 %r65, 1
  %r67 = call ptr @gc_alloc_atomic_uninit(i64 %r66)
  call void @llvm.memcpy.p0.p0.i64(ptr %r67, ptr @.str.49, i64 %r63, i1 false)
  %r68 = getelementptr i8, ptr %r67, i64 %r63
  call void @llvm.memcpy.p0.p0.i64(ptr %r68, ptr %r62, i64 %r64, i1 false)
  %r69 = getelementptr i8, ptr %r67, i64 %r65
  store i8 0, ptr %r69
  store ptr %r67, ptr %r55
  br label %if.cont.15

match.fail.17:
  call void @gs_match_fail()
  unreachable

match.test.18:
  %r57 = extractvalue { ptr, i32, ptr } %r56, 2
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  br label %match.cont.16

sw.cont.19:
  %r132 = phi i8 [ 0, %sw.arm.20 ], [ %r131, %if.cont.25 ]
  br label %if.cont.15

sw.arm.20:
  %r78 = getelementptr inbounds { i32, [1 x i32] }, ptr %r75, i32 0, i32 1
  %r79 = getelementptr inbounds { ptr }, ptr %r78, i32 0, i32 0
  %r80 = load ptr, ptr %r79
  store ptr %r80, ptr %r81
  %r82 = load ptr, ptr %r26
  %r83 = load ptr, ptr %r81
  store ptr %r83, ptr %r82
  br label %sw.cont.19

sw.arm.21:
  %r84 = getelementptr inbounds { i32, [1 x i32] }, ptr %r75, i32 0, i32 1
  %r85 = getelementptr inbounds { ptr }, ptr %r84, i32 0, i32 0
  %r86 = load ptr, ptr %r85
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r22
  %r89 = load ptr, ptr %r50
  %r90 = insertvalue { ptr, ptr } undef, ptr %r89, 0
  %r91 = load ptr, ptr %r87
  %r92 = insertvalue { ptr, ptr } %r90, ptr %r91, 1
  %r93 = load ptr, ptr %r22
  %r94 = load ptr, ptr %r93
  %r95 = call ptr @gc_alloc(i64 16)
  %r96 = getelementptr inbounds { i32, [3 x i32] }, ptr %r95, i32 0, i32 0
  store i32 1, ptr %r96
  %r97 = getelementptr inbounds { i32, [3 x i32] }, ptr %r95, i32 0, i32 1
  %r98 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r97, i32 0, i32 0
  store { ptr, ptr } %r92, ptr %r98
  %r99 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r97, i32 0, i32 1
  store ptr %r94, ptr %r99
  store ptr %r95, ptr %r88
  %r100 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r100, ptr null)
  %r101 = load { ptr, i32, ptr }, ptr %r1
  %r102 = call i32 @std.json.peek({ ptr, i32, ptr } %r101, ptr null)
  store i32 %r102, ptr %r103
  %r104 = load i32, ptr %r103
  %r105 = icmp eq i32 %r104, 44
  br i1 %r105, label %if.then.23, label %if.else.24

sw.fail.22:
  call void @gs_match_fail()
  unreachable

if.then.23:
  %r106 = load { ptr, i32, ptr }, ptr %r1
  %r107 = call i32 @std.json.bump({ ptr, i32, ptr } %r106, ptr null)
  store i32 %r107, ptr %r108
  br label %if.cont.25

if.else.24:
  %r109 = load i32, ptr %r103
  %r110 = icmp eq i32 %r109, 125
  br i1 %r110, label %if.then.26, label %if.else.27

if.cont.25:
  %r131 = phi i8 [ 0, %if.then.23 ], [ %r130, %if.cont.28 ]
  br label %sw.cont.19

if.then.26:
  %r111 = load { ptr, i32, ptr }, ptr %r1
  %r112 = call i32 @std.json.bump({ ptr, i32, ptr } %r111, ptr null)
  store i32 %r112, ptr %r113
  %r114 = load ptr, ptr %r24
  store i1 true, ptr %r114
  br label %if.cont.28

if.else.27:
  %r115 = load ptr, ptr %r26
  %r116 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.31

if.cont.28:
  %r130 = phi i8 [ 0, %if.then.26 ], [ 0, %match.cont.29 ]
  br label %if.cont.25

match.cont.29:
  %r120 = phi ptr [ %r119, %match.test.31 ]
  %r121 = load i32, ptr %r120
  %r122 = call ptr @std.str.intToStr(i32 %r121, ptr null)
  %r123 = call i64 @gs_strlen(ptr @.str.50)
  %r124 = call i64 @gs_strlen(ptr %r122)
  %r125 = add i64 %r123, %r124
  %r126 = add i64 %r125, 1
  %r127 = call ptr @gc_alloc_atomic_uninit(i64 %r126)
  call void @llvm.memcpy.p0.p0.i64(ptr %r127, ptr @.str.50, i64 %r123, i1 false)
  %r128 = getelementptr i8, ptr %r127, i64 %r123
  call void @llvm.memcpy.p0.p0.i64(ptr %r128, ptr %r122, i64 %r124, i1 false)
  %r129 = getelementptr i8, ptr %r127, i64 %r125
  store i8 0, ptr %r129
  store ptr %r127, ptr %r115
  br label %if.cont.28

match.fail.30:
  call void @gs_match_fail()
  unreachable

match.test.31:
  %r117 = extractvalue { ptr, i32, ptr } %r116, 2
  store ptr %r117, ptr %r118
  %r119 = load ptr, ptr %r118
  br label %match.cont.29

if.then.32:
  %r140 = load ptr, ptr %r26
  %r141 = load ptr, ptr %r140
  %r142 = call ptr @gc_alloc(i64 8)
  %r143 = getelementptr inbounds { i32, [1 x i32] }, ptr %r142, i32 0, i32 0
  store i32 1, ptr %r143
  %r144 = getelementptr inbounds { i32, [1 x i32] }, ptr %r142, i32 0, i32 1
  %r145 = getelementptr inbounds { ptr }, ptr %r144, i32 0, i32 0
  store ptr %r141, ptr %r145
  br label %if.cont.34

if.else.33:
  %r146 = load ptr, ptr %r22
  %r147 = load ptr, ptr %r146
  %r148 = call ptr @"std.list.listRev_TupStringAndstd$codec$Value"(ptr %r147, ptr null)
  %r149 = call ptr @gc_alloc(i64 16)
  %r150 = getelementptr inbounds { i32, [1 x i64] }, ptr %r149, i32 0, i32 0
  store i32 6, ptr %r150
  %r151 = getelementptr inbounds { i32, [1 x i64] }, ptr %r149, i32 0, i32 1
  %r152 = getelementptr inbounds { ptr }, ptr %r151, i32 0, i32 0
  store ptr %r148, ptr %r152
  %r153 = call ptr @gc_alloc(i64 8)
  %r154 = getelementptr inbounds { i32, [1 x i32] }, ptr %r153, i32 0, i32 0
  store i32 0, ptr %r154
  %r155 = getelementptr inbounds { i32, [1 x i32] }, ptr %r153, i32 0, i32 1
  %r156 = getelementptr inbounds { ptr }, ptr %r155, i32 0, i32 0
  store ptr %r149, ptr %r156
  br label %if.cont.34

if.cont.34:
  %r157 = phi ptr [ %r142, %if.then.32 ], [ %r153, %if.else.33 ]
  br label %if.cont.3
}

define internal ptr @std.json.parseStringRaw({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r4 = alloca i32
  %r9 = alloca ptr
  %r27 = alloca ptr
  %r31 = alloca i32
  %r34 = alloca ptr
  %r35 = alloca i1
  %r36 = alloca ptr
  %r37 = alloca i1
  %r38 = alloca ptr
  %r40 = alloca ptr
  %r46 = alloca i32
  %r50 = alloca i32
  %r58 = alloca ptr
  %r67 = alloca i32
  %r72 = alloca ptr
  %r97 = alloca ptr
  %r127 = alloca { ptr, ptr, ptr }
  %r132 = alloca i32
  %r138 = alloca ptr
  %r152 = alloca ptr
  %r157 = alloca i1
  %r158 = alloca ptr
  %r159 = alloca i1
  %r160 = alloca ptr
  %r162 = alloca ptr
  %r172 = alloca i32
  %r184 = alloca i32
  %r218 = alloca ptr
  %r225 = alloca i32
  %r233 = alloca i32
  %r236 = alloca i32
  %r251 = alloca ptr
  %r258 = alloca i32
  %r272 = alloca i32
  store { ptr, i32, ptr } %arg0, ptr %r1
  %r2 = load { ptr, i32, ptr }, ptr %r1
  %r3 = call i32 @std.json.bump({ ptr, i32, ptr } %r2, ptr null)
  store i32 %r3, ptr %r4
  %r5 = load i32, ptr %r4
  %r6 = icmp ne i32 %r5, 34
  br i1 %r6, label %if.then.1, label %if.else.2

if.then.1:
  %r7 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.6

if.else.2:
  %r25 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.9

if.cont.3:
  %r322 = phi ptr [ %r21, %match.cont.4 ], [ %r321, %if.cont.38 ]
  ret ptr %r322

match.cont.4:
  %r11 = phi ptr [ %r10, %match.test.6 ]
  %r12 = load i32, ptr %r11
  %r13 = call ptr @std.str.intToStr(i32 %r12, ptr null)
  %r14 = call i64 @gs_strlen(ptr @.str.51)
  %r15 = call i64 @gs_strlen(ptr %r13)
  %r16 = add i64 %r14, %r15
  %r17 = add i64 %r16, 1
  %r18 = call ptr @gc_alloc_atomic_uninit(i64 %r17)
  call void @llvm.memcpy.p0.p0.i64(ptr %r18, ptr @.str.51, i64 %r14, i1 false)
  %r19 = getelementptr i8, ptr %r18, i64 %r14
  call void @llvm.memcpy.p0.p0.i64(ptr %r19, ptr %r13, i64 %r15, i1 false)
  %r20 = getelementptr i8, ptr %r18, i64 %r16
  store i8 0, ptr %r20
  %r21 = call ptr @gc_alloc(i64 8)
  %r22 = getelementptr inbounds { i32, [1 x i32] }, ptr %r21, i32 0, i32 0
  store i32 1, ptr %r22
  %r23 = getelementptr inbounds { i32, [1 x i32] }, ptr %r21, i32 0, i32 1
  %r24 = getelementptr inbounds { ptr }, ptr %r23, i32 0, i32 0
  store ptr %r18, ptr %r24
  br label %if.cont.3

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r8 = extractvalue { ptr, i32, ptr } %r7, 2
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  br label %match.cont.4

match.cont.7:
  %r29 = phi ptr [ %r28, %match.test.9 ]
  %r30 = load i32, ptr %r29
  store i32 %r30, ptr %r31
  %r32 = load i32, ptr %r31
  %r33 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 %r32, ptr %r33
  store ptr %r33, ptr %r34
  store i1 false, ptr %r35
  store ptr %r35, ptr %r36
  store i1 false, ptr %r37
  store ptr %r37, ptr %r38
  %r39 = call ptr @gc_alloc(i64 8)
  store ptr @.str.46, ptr %r39
  store ptr %r39, ptr %r40
  br label %while.cond.10

match.fail.8:
  call void @gs_match_fail()
  unreachable

match.test.9:
  %r26 = extractvalue { ptr, i32, ptr } %r25, 2
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  br label %match.cont.7

while.cond.10:
  %r41 = load ptr, ptr %r36
  %r42 = load i1, ptr %r41
  %r43 = xor i1 %r42, true
  br i1 %r43, label %while.body.11, label %while.end.12

while.body.11:
  %r44 = load ptr, ptr %r34
  %r45 = load i32, ptr %r44
  store i32 %r45, ptr %r46
  %r47 = load i32, ptr %r46
  %r48 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.15

while.end.12:
  %r93 = load ptr, ptr %r38
  %r94 = load i1, ptr %r93
  br i1 %r94, label %if.then.36, label %if.else.37

match.cont.13:
  %r52 = phi i32 [ %r51, %match.test.15 ]
  %r53 = icmp sge i32 %r47, %r52
  br i1 %r53, label %if.then.16, label %if.else.17

match.fail.14:
  call void @gs_match_fail()
  unreachable

match.test.15:
  %r49 = extractvalue { ptr, i32, ptr } %r48, 1
  store i32 %r49, ptr %r50
  %r51 = load i32, ptr %r50
  br label %match.cont.13

if.then.16:
  %r54 = load ptr, ptr %r40
  store ptr @.str.52, ptr %r54
  %r55 = load ptr, ptr %r36
  store i1 true, ptr %r55
  br label %if.cont.18

if.else.17:
  %r56 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.21

if.cont.18:
  %r92 = phi i8 [ 0, %if.then.16 ], [ %r91, %if.cont.26 ]
  br label %while.cond.10

match.cont.19:
  %r60 = phi ptr [ %r59, %match.test.21 ]
  %r61 = load i32, ptr %r46
  %r62 = icmp slt i32 %r61, 0
  br i1 %r62, label %str.oob_trap.22, label %str.ok.23

match.fail.20:
  call void @gs_match_fail()
  unreachable

match.test.21:
  %r57 = extractvalue { ptr, i32, ptr } %r56, 0
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  br label %match.cont.19

str.oob_trap.22:
  call void @gs_bounds_fail(i32 %r61, i32 0)
  unreachable

str.ok.23:
  %r63 = sext i32 %r61 to i64
  %r64 = getelementptr i8, ptr %r60, i64 %r63
  %r65 = load i8, ptr %r64
  %r66 = zext i8 %r65 to i32
  store i32 %r66, ptr %r67
  %r68 = load i32, ptr %r67
  %r69 = icmp eq i32 %r68, 34
  br i1 %r69, label %if.then.24, label %if.else.25

if.then.24:
  %r70 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.29

if.else.25:
  %r79 = load i32, ptr %r67
  %r80 = icmp eq i32 %r79, 92
  br i1 %r80, label %if.then.30, label %if.else.31

if.cont.26:
  %r91 = phi i8 [ 0, %match.cont.27 ], [ %r90, %if.cont.32 ]
  br label %if.cont.18

match.cont.27:
  %r74 = phi ptr [ %r73, %match.test.29 ]
  %r75 = load i32, ptr %r46
  %r76 = add i32 %r75, 1
  store i32 %r76, ptr %r74
  %r77 = load ptr, ptr %r38
  store i1 true, ptr %r77
  %r78 = load ptr, ptr %r36
  store i1 true, ptr %r78
  br label %if.cont.26

match.fail.28:
  call void @gs_match_fail()
  unreachable

match.test.29:
  %r71 = extractvalue { ptr, i32, ptr } %r70, 2
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r72
  br label %match.cont.27

if.then.30:
  %r81 = load ptr, ptr %r36
  store i1 true, ptr %r81
  br label %if.cont.32

if.else.31:
  %r82 = load i32, ptr %r67
  %r83 = icmp slt i32 %r82, 32
  br i1 %r83, label %if.then.33, label %if.else.34

if.cont.32:
  %r90 = phi i8 [ 0, %if.then.30 ], [ %r89, %if.cont.35 ]
  br label %if.cont.26

if.then.33:
  %r84 = load ptr, ptr %r40
  store ptr @.str.53, ptr %r84
  %r85 = load ptr, ptr %r36
  store i1 true, ptr %r85
  br label %if.cont.35

if.else.34:
  %r86 = load ptr, ptr %r34
  %r87 = load i32, ptr %r46
  %r88 = add i32 %r87, 1
  store i32 %r88, ptr %r86
  br label %if.cont.35

if.cont.35:
  %r89 = phi i8 [ 0, %if.then.33 ], [ 0, %if.else.34 ]
  br label %if.cont.32

if.then.36:
  %r95 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.41

if.else.37:
  %r115 = load ptr, ptr %r40
  %r116 = load ptr, ptr %r115
  %r117 = call i64 @gs_strlen(ptr %r116)
  %r118 = trunc i64 %r117 to i32
  %r119 = icmp sgt i32 %r118, 0
  br i1 %r119, label %if.then.42, label %if.else.43

if.cont.38:
  %r321 = phi ptr [ %r111, %match.cont.39 ], [ %r320, %if.cont.44 ]
  br label %if.cont.3

match.cont.39:
  %r99 = phi ptr [ %r98, %match.test.41 ]
  %r100 = load i32, ptr %r31
  %r101 = load ptr, ptr %r34
  %r102 = load i32, ptr %r101
  %r103 = load i32, ptr %r31
  %r104 = sub i32 %r102, %r103
  %r105 = sext i32 %r100 to i64
  %r106 = sext i32 %r104 to i64
  %r107 = add i64 %r106, 1
  %r108 = call ptr @gc_alloc_atomic_uninit(i64 %r107)
  %r109 = getelementptr i8, ptr %r99, i64 %r105
  call void @llvm.memcpy.p0.p0.i64(ptr %r108, ptr %r109, i64 %r106, i1 false)
  %r110 = getelementptr i8, ptr %r108, i64 %r106
  store i8 0, ptr %r110
  %r111 = call ptr @gc_alloc(i64 8)
  %r112 = getelementptr inbounds { i32, [1 x i32] }, ptr %r111, i32 0, i32 0
  store i32 0, ptr %r112
  %r113 = getelementptr inbounds { i32, [1 x i32] }, ptr %r111, i32 0, i32 1
  %r114 = getelementptr inbounds { ptr }, ptr %r113, i32 0, i32 0
  store ptr %r108, ptr %r114
  br label %if.cont.38

match.fail.40:
  call void @gs_match_fail()
  unreachable

match.test.41:
  %r96 = extractvalue { ptr, i32, ptr } %r95, 0
  store ptr %r96, ptr %r97
  %r98 = load ptr, ptr %r97
  br label %match.cont.39

if.then.42:
  %r120 = load ptr, ptr %r40
  %r121 = load ptr, ptr %r120
  %r122 = call ptr @gc_alloc(i64 8)
  %r123 = getelementptr inbounds { i32, [1 x i32] }, ptr %r122, i32 0, i32 0
  store i32 1, ptr %r123
  %r124 = getelementptr inbounds { i32, [1 x i32] }, ptr %r122, i32 0, i32 1
  %r125 = getelementptr inbounds { ptr }, ptr %r124, i32 0, i32 0
  store ptr %r121, ptr %r125
  br label %if.cont.44

if.else.43:
  %r126 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r126, ptr %r127
  %r128 = load ptr, ptr %r34
  %r129 = load i32, ptr %r128
  %r130 = load i32, ptr %r31
  %r131 = sub i32 %r129, %r130
  store i32 %r131, ptr %r132
  %r133 = load i32, ptr %r132
  %r134 = icmp sgt i32 %r133, 0
  br i1 %r134, label %if.then.45, label %if.else.46

if.cont.44:
  %r320 = phi ptr [ %r122, %if.then.42 ], [ %r319, %if.cont.123 ]
  br label %if.cont.38

if.then.45:
  %r135 = load { ptr, ptr, ptr }, ptr %r127
  %r136 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.50

if.else.46:
  br label %if.cont.47

if.cont.47:
  %r149 = phi i8 [ 0, %match.cont.48 ], [ 0, %if.else.46 ]
  %r150 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.53

match.cont.48:
  %r140 = phi ptr [ %r139, %match.test.50 ]
  %r141 = load i32, ptr %r31
  %r142 = load i32, ptr %r132
  %r143 = sext i32 %r141 to i64
  %r144 = sext i32 %r142 to i64
  %r145 = add i64 %r144, 1
  %r146 = call ptr @gc_alloc_atomic_uninit(i64 %r145)
  %r147 = getelementptr i8, ptr %r140, i64 %r143
  call void @llvm.memcpy.p0.p0.i64(ptr %r146, ptr %r147, i64 %r144, i1 false)
  %r148 = getelementptr i8, ptr %r146, i64 %r144
  store i8 0, ptr %r148
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r135, ptr %r146, ptr null)
  br label %if.cont.47

match.fail.49:
  call void @gs_match_fail()
  unreachable

match.test.50:
  %r137 = extractvalue { ptr, i32, ptr } %r136, 0
  store ptr %r137, ptr %r138
  %r139 = load ptr, ptr %r138
  br label %match.cont.48

match.cont.51:
  %r154 = phi ptr [ %r153, %match.test.53 ]
  %r155 = load ptr, ptr %r34
  %r156 = load i32, ptr %r155
  store i32 %r156, ptr %r154
  store i1 false, ptr %r157
  store ptr %r157, ptr %r158
  store i1 false, ptr %r159
  store ptr %r159, ptr %r160
  %r161 = call ptr @gc_alloc(i64 8)
  store ptr @.str.46, ptr %r161
  store ptr %r161, ptr %r162
  br label %while.cond.54

match.fail.52:
  call void @gs_match_fail()
  unreachable

match.test.53:
  %r151 = extractvalue { ptr, i32, ptr } %r150, 2
  store ptr %r151, ptr %r152
  %r153 = load ptr, ptr %r152
  br label %match.cont.51

while.cond.54:
  %r163 = load ptr, ptr %r158
  %r164 = load i1, ptr %r163
  %r165 = xor i1 %r164, true
  br i1 %r165, label %and.rhs.57, label %and.end.58

while.body.55:
  %r170 = load { ptr, i32, ptr }, ptr %r1
  %r171 = call i32 @std.json.bump({ ptr, i32, ptr } %r170, ptr null)
  store i32 %r171, ptr %r172
  %r173 = load i32, ptr %r172
  %r174 = icmp slt i32 %r173, 0
  br i1 %r174, label %if.then.59, label %if.else.60

while.end.56:
  %r305 = load ptr, ptr %r160
  %r306 = load i1, ptr %r305
  br i1 %r306, label %if.then.121, label %if.else.122

and.rhs.57:
  %r166 = load ptr, ptr %r160
  %r167 = load i1, ptr %r166
  %r168 = xor i1 %r167, true
  br label %and.end.58

and.end.58:
  %r169 = phi i1 [ false, %while.cond.54 ], [ %r168, %and.rhs.57 ]
  br i1 %r169, label %while.body.55, label %while.end.56

if.then.59:
  %r175 = load ptr, ptr %r162
  store ptr @.str.52, ptr %r175
  %r176 = load ptr, ptr %r160
  store i1 true, ptr %r176
  br label %if.cont.61

if.else.60:
  %r177 = load i32, ptr %r172
  %r178 = icmp eq i32 %r177, 34
  br i1 %r178, label %if.then.62, label %if.else.63

if.cont.61:
  %r304 = phi i8 [ 0, %if.then.59 ], [ %r303, %if.cont.64 ]
  br label %while.cond.54

if.then.62:
  %r179 = load ptr, ptr %r158
  store i1 true, ptr %r179
  br label %if.cont.64

if.else.63:
  %r180 = load i32, ptr %r172
  %r181 = icmp eq i32 %r180, 92
  br i1 %r181, label %if.then.65, label %if.else.66

if.cont.64:
  %r303 = phi i8 [ 0, %if.then.62 ], [ %r302, %if.cont.67 ]
  br label %if.cont.61

if.then.65:
  %r182 = load { ptr, i32, ptr }, ptr %r1
  %r183 = call i32 @std.json.bump({ ptr, i32, ptr } %r182, ptr null)
  store i32 %r183, ptr %r184
  %r185 = load i32, ptr %r184
  %r186 = icmp eq i32 %r185, 34
  br i1 %r186, label %if.then.68, label %if.else.69

if.else.66:
  %r295 = load i32, ptr %r172
  %r296 = icmp slt i32 %r295, 32
  br i1 %r296, label %if.then.118, label %if.else.119

if.cont.67:
  %r302 = phi i8 [ %r294, %if.cont.70 ], [ %r301, %if.cont.120 ]
  br label %if.cont.64

if.then.68:
  %r187 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r187, i32 34, ptr null)
  br label %if.cont.70

if.else.69:
  %r188 = load i32, ptr %r184
  %r189 = icmp eq i32 %r188, 92
  br i1 %r189, label %if.then.71, label %if.else.72

if.cont.70:
  %r294 = phi i8 [ 0, %if.then.68 ], [ %r293, %if.cont.73 ]
  br label %if.cont.67

if.then.71:
  %r190 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r190, i32 92, ptr null)
  br label %if.cont.73

if.else.72:
  %r191 = load i32, ptr %r184
  %r192 = icmp eq i32 %r191, 47
  br i1 %r192, label %if.then.74, label %if.else.75

if.cont.73:
  %r293 = phi i8 [ 0, %if.then.71 ], [ %r292, %if.cont.76 ]
  br label %if.cont.70

if.then.74:
  %r193 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r193, i32 47, ptr null)
  br label %if.cont.76

if.else.75:
  %r194 = load i32, ptr %r184
  %r195 = icmp eq i32 %r194, 98
  br i1 %r195, label %if.then.77, label %if.else.78

if.cont.76:
  %r292 = phi i8 [ 0, %if.then.74 ], [ %r291, %if.cont.79 ]
  br label %if.cont.73

if.then.77:
  %r196 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r196, i32 8, ptr null)
  br label %if.cont.79

if.else.78:
  %r197 = load i32, ptr %r184
  %r198 = icmp eq i32 %r197, 102
  br i1 %r198, label %if.then.80, label %if.else.81

if.cont.79:
  %r291 = phi i8 [ 0, %if.then.77 ], [ %r290, %if.cont.82 ]
  br label %if.cont.76

if.then.80:
  %r199 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r199, i32 12, ptr null)
  br label %if.cont.82

if.else.81:
  %r200 = load i32, ptr %r184
  %r201 = icmp eq i32 %r200, 110
  br i1 %r201, label %if.then.83, label %if.else.84

if.cont.82:
  %r290 = phi i8 [ 0, %if.then.80 ], [ %r289, %if.cont.85 ]
  br label %if.cont.79

if.then.83:
  %r202 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r202, i32 10, ptr null)
  br label %if.cont.85

if.else.84:
  %r203 = load i32, ptr %r184
  %r204 = icmp eq i32 %r203, 114
  br i1 %r204, label %if.then.86, label %if.else.87

if.cont.85:
  %r289 = phi i8 [ 0, %if.then.83 ], [ %r288, %if.cont.88 ]
  br label %if.cont.82

if.then.86:
  %r205 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r205, i32 13, ptr null)
  br label %if.cont.88

if.else.87:
  %r206 = load i32, ptr %r184
  %r207 = icmp eq i32 %r206, 116
  br i1 %r207, label %if.then.89, label %if.else.90

if.cont.88:
  %r288 = phi i8 [ 0, %if.then.86 ], [ %r287, %if.cont.91 ]
  br label %if.cont.85

if.then.89:
  %r208 = load { ptr, ptr, ptr }, ptr %r127
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r208, i32 9, ptr null)
  br label %if.cont.91

if.else.90:
  %r209 = load i32, ptr %r184
  %r210 = icmp eq i32 %r209, 117
  br i1 %r210, label %if.then.92, label %if.else.93

if.cont.91:
  %r287 = phi i8 [ 0, %if.then.89 ], [ %r286, %if.cont.94 ]
  br label %if.cont.88

if.then.92:
  %r211 = load { ptr, i32, ptr }, ptr %r1
  %r212 = call ptr @std.json.readHex4({ ptr, i32, ptr } %r211, ptr null)
  %r213 = getelementptr inbounds { i32, [1 x i32] }, ptr %r212, i32 0, i32 0
  %r214 = load i32, ptr %r213
  switch i32 %r214, label %sw.fail.98 [ i32 1, label %sw.arm.96 i32 0, label %sw.arm.97 ]

if.else.93:
  %r284 = load ptr, ptr %r162
  store ptr @.str.56, ptr %r284
  %r285 = load ptr, ptr %r160
  store i1 true, ptr %r285
  br label %if.cont.94

if.cont.94:
  %r286 = phi i8 [ %r283, %sw.cont.95 ], [ 0, %if.else.93 ]
  br label %if.cont.91

sw.cont.95:
  %r283 = phi i8 [ 0, %sw.arm.96 ], [ %r282, %if.cont.103 ]
  br label %if.cont.94

sw.arm.96:
  %r215 = getelementptr inbounds { i32, [1 x i32] }, ptr %r212, i32 0, i32 1
  %r216 = getelementptr inbounds { ptr }, ptr %r215, i32 0, i32 0
  %r217 = load ptr, ptr %r216
  store ptr %r217, ptr %r218
  %r219 = load ptr, ptr %r162
  %r220 = load ptr, ptr %r218
  store ptr %r220, ptr %r219
  %r221 = load ptr, ptr %r160
  store i1 true, ptr %r221
  br label %sw.cont.95

sw.arm.97:
  %r222 = getelementptr inbounds { i32, [1 x i32] }, ptr %r212, i32 0, i32 1
  %r223 = getelementptr inbounds { i32 }, ptr %r222, i32 0, i32 0
  %r224 = load i32, ptr %r223
  store i32 %r224, ptr %r225
  %r226 = load i32, ptr %r225
  %r227 = icmp sge i32 %r226, 55296
  br i1 %r227, label %and.rhs.99, label %and.end.100

sw.fail.98:
  call void @gs_match_fail()
  unreachable

and.rhs.99:
  %r228 = load i32, ptr %r225
  %r229 = icmp sle i32 %r228, 56319
  br label %and.end.100

and.end.100:
  %r230 = phi i1 [ false, %sw.arm.97 ], [ %r229, %and.rhs.99 ]
  br i1 %r230, label %if.then.101, label %if.else.102

if.then.101:
  %r231 = load { ptr, i32, ptr }, ptr %r1
  %r232 = call i32 @std.json.bump({ ptr, i32, ptr } %r231, ptr null)
  store i32 %r232, ptr %r233
  %r234 = load { ptr, i32, ptr }, ptr %r1
  %r235 = call i32 @std.json.bump({ ptr, i32, ptr } %r234, ptr null)
  store i32 %r235, ptr %r236
  %r237 = load i32, ptr %r233
  %r238 = icmp ne i32 %r237, 92
  br i1 %r238, label %or.end.105, label %or.rhs.104

if.else.102:
  %r280 = load { ptr, ptr, ptr }, ptr %r127
  %r281 = load i32, ptr %r225
  call void @std.json.pushUtf8({ ptr, ptr, ptr } %r280, i32 %r281, ptr null)
  br label %if.cont.103

if.cont.103:
  %r282 = phi i8 [ %r279, %if.cont.108 ], [ 0, %if.else.102 ]
  br label %sw.cont.95

or.rhs.104:
  %r239 = load i32, ptr %r236
  %r240 = icmp ne i32 %r239, 117
  br label %or.end.105

or.end.105:
  %r241 = phi i1 [ true, %if.then.101 ], [ %r240, %or.rhs.104 ]
  br i1 %r241, label %if.then.106, label %if.else.107

if.then.106:
  %r242 = load ptr, ptr %r162
  store ptr @.str.54, ptr %r242
  %r243 = load ptr, ptr %r160
  store i1 true, ptr %r243
  br label %if.cont.108

if.else.107:
  %r244 = load { ptr, i32, ptr }, ptr %r1
  %r245 = call ptr @std.json.readHex4({ ptr, i32, ptr } %r244, ptr null)
  %r246 = getelementptr inbounds { i32, [1 x i32] }, ptr %r245, i32 0, i32 0
  %r247 = load i32, ptr %r246
  switch i32 %r247, label %sw.fail.112 [ i32 1, label %sw.arm.110 i32 0, label %sw.arm.111 ]

if.cont.108:
  %r279 = phi i8 [ 0, %if.then.106 ], [ %r278, %sw.cont.109 ]
  br label %if.cont.103

sw.cont.109:
  %r278 = phi i8 [ 0, %sw.arm.110 ], [ %r277, %if.cont.117 ]
  br label %if.cont.108

sw.arm.110:
  %r248 = getelementptr inbounds { i32, [1 x i32] }, ptr %r245, i32 0, i32 1
  %r249 = getelementptr inbounds { ptr }, ptr %r248, i32 0, i32 0
  %r250 = load ptr, ptr %r249
  store ptr %r250, ptr %r251
  %r252 = load ptr, ptr %r162
  %r253 = load ptr, ptr %r251
  store ptr %r253, ptr %r252
  %r254 = load ptr, ptr %r160
  store i1 true, ptr %r254
  br label %sw.cont.109

sw.arm.111:
  %r255 = getelementptr inbounds { i32, [1 x i32] }, ptr %r245, i32 0, i32 1
  %r256 = getelementptr inbounds { i32 }, ptr %r255, i32 0, i32 0
  %r257 = load i32, ptr %r256
  store i32 %r257, ptr %r258
  %r259 = load i32, ptr %r258
  %r260 = icmp sge i32 %r259, 56320
  br i1 %r260, label %and.rhs.113, label %and.end.114

sw.fail.112:
  call void @gs_match_fail()
  unreachable

and.rhs.113:
  %r261 = load i32, ptr %r258
  %r262 = icmp sle i32 %r261, 57343
  br label %and.end.114

and.end.114:
  %r263 = phi i1 [ false, %sw.arm.111 ], [ %r262, %and.rhs.113 ]
  br i1 %r263, label %if.then.115, label %if.else.116

if.then.115:
  %r264 = load i32, ptr %r225
  %r265 = sub i32 %r264, 55296
  %r266 = and i32 10, 31
  %r267 = shl i32 %r265, %r266
  %r268 = add i32 65536, %r267
  %r269 = load i32, ptr %r258
  %r270 = sub i32 %r269, 56320
  %r271 = add i32 %r268, %r270
  store i32 %r271, ptr %r272
  %r273 = load { ptr, ptr, ptr }, ptr %r127
  %r274 = load i32, ptr %r272
  call void @std.json.pushUtf8({ ptr, ptr, ptr } %r273, i32 %r274, ptr null)
  br label %if.cont.117

if.else.116:
  %r275 = load ptr, ptr %r162
  store ptr @.str.55, ptr %r275
  %r276 = load ptr, ptr %r160
  store i1 true, ptr %r276
  br label %if.cont.117

if.cont.117:
  %r277 = phi i8 [ 0, %if.then.115 ], [ 0, %if.else.116 ]
  br label %sw.cont.109

if.then.118:
  %r297 = load ptr, ptr %r162
  store ptr @.str.53, ptr %r297
  %r298 = load ptr, ptr %r160
  store i1 true, ptr %r298
  br label %if.cont.120

if.else.119:
  %r299 = load { ptr, ptr, ptr }, ptr %r127
  %r300 = load i32, ptr %r172
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r299, i32 %r300, ptr null)
  br label %if.cont.120

if.cont.120:
  %r301 = phi i8 [ 0, %if.then.118 ], [ 0, %if.else.119 ]
  br label %if.cont.67

if.then.121:
  %r307 = load ptr, ptr %r162
  %r308 = load ptr, ptr %r307
  %r309 = call ptr @gc_alloc(i64 8)
  %r310 = getelementptr inbounds { i32, [1 x i32] }, ptr %r309, i32 0, i32 0
  store i32 1, ptr %r310
  %r311 = getelementptr inbounds { i32, [1 x i32] }, ptr %r309, i32 0, i32 1
  %r312 = getelementptr inbounds { ptr }, ptr %r311, i32 0, i32 0
  store ptr %r308, ptr %r312
  br label %if.cont.123

if.else.122:
  %r313 = load { ptr, ptr, ptr }, ptr %r127
  %r314 = call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r313, ptr null)
  %r315 = call ptr @gc_alloc(i64 8)
  %r316 = getelementptr inbounds { i32, [1 x i32] }, ptr %r315, i32 0, i32 0
  store i32 0, ptr %r316
  %r317 = getelementptr inbounds { i32, [1 x i32] }, ptr %r315, i32 0, i32 1
  %r318 = getelementptr inbounds { ptr }, ptr %r317, i32 0, i32 0
  store ptr %r314, ptr %r318
  br label %if.cont.123

if.cont.123:
  %r319 = phi ptr [ %r309, %if.then.121 ], [ %r315, %if.else.122 ]
  br label %if.cont.44
}

define internal ptr @std.json.parseValue({ ptr, i32, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r2 = alloca i32
  %r12 = alloca i32
  %r28 = alloca ptr
  %r37 = alloca i8
  %r39 = alloca i8
  %r54 = alloca ptr
  %r63 = alloca i8
  %r65 = alloca i8
  %r84 = alloca ptr
  %r93 = alloca i8
  %r95 = alloca i8
  %r114 = alloca ptr
  %r123 = alloca ptr
  %r125 = alloca ptr
  %r160 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load i32, ptr %r2
  %r4 = icmp sgt i32 %r3, 128
  br i1 %r4, label %if.then.1, label %if.else.2

if.then.1:
  %r5 = call ptr @gc_alloc(i64 8)
  %r6 = getelementptr inbounds { i32, [1 x i32] }, ptr %r5, i32 0, i32 0
  store i32 1, ptr %r6
  %r7 = getelementptr inbounds { i32, [1 x i32] }, ptr %r5, i32 0, i32 1
  %r8 = getelementptr inbounds { ptr }, ptr %r7, i32 0, i32 0
  store ptr @.str.57, ptr %r8
  br label %if.cont.3

if.else.2:
  %r9 = load { ptr, i32, ptr }, ptr %r1
  call void @std.json.skipWs({ ptr, i32, ptr } %r9, ptr null)
  %r10 = load { ptr, i32, ptr }, ptr %r1
  %r11 = call i32 @std.json.peek({ ptr, i32, ptr } %r10, ptr null)
  store i32 %r11, ptr %r12
  %r13 = load i32, ptr %r12
  %r14 = icmp slt i32 %r13, 0
  br i1 %r14, label %if.then.4, label %if.else.5

if.cont.3:
  %r184 = phi ptr [ %r5, %if.then.1 ], [ %r183, %if.cont.6 ]
  ret ptr %r184

if.then.4:
  %r15 = call ptr @gc_alloc(i64 8)
  %r16 = getelementptr inbounds { i32, [1 x i32] }, ptr %r15, i32 0, i32 0
  store i32 1, ptr %r16
  %r17 = getelementptr inbounds { i32, [1 x i32] }, ptr %r15, i32 0, i32 1
  %r18 = getelementptr inbounds { ptr }, ptr %r17, i32 0, i32 0
  store ptr @.str.58, ptr %r18
  br label %if.cont.6

if.else.5:
  %r19 = load i32, ptr %r12
  %r20 = icmp eq i32 %r19, 110
  br i1 %r20, label %if.then.7, label %if.else.8

if.cont.6:
  %r183 = phi ptr [ %r15, %if.then.4 ], [ %r182, %if.cont.9 ]
  br label %if.cont.3

if.then.7:
  %r21 = load { ptr, i32, ptr }, ptr %r1
  %r22 = call ptr @std.json.expectLiteral({ ptr, i32, ptr } %r21, ptr @.str.22, ptr null)
  %r23 = getelementptr inbounds { i32, [1 x i32] }, ptr %r22, i32 0, i32 0
  %r24 = load i32, ptr %r23
  switch i32 %r24, label %sw.fail.13 [ i32 1, label %sw.arm.11 i32 0, label %sw.arm.12 ]

if.else.8:
  %r45 = load i32, ptr %r12
  %r46 = icmp eq i32 %r45, 116
  br i1 %r46, label %if.then.14, label %if.else.15

if.cont.9:
  %r182 = phi ptr [ %r44, %sw.cont.10 ], [ %r181, %if.cont.16 ]
  br label %if.cont.6

sw.cont.10:
  %r44 = phi ptr [ %r30, %sw.arm.11 ], [ %r40, %sw.arm.12 ]
  br label %if.cont.9

sw.arm.11:
  %r25 = getelementptr inbounds { i32, [1 x i32] }, ptr %r22, i32 0, i32 1
  %r26 = getelementptr inbounds { ptr }, ptr %r25, i32 0, i32 0
  %r27 = load ptr, ptr %r26
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r28
  %r30 = call ptr @gc_alloc(i64 8)
  %r31 = getelementptr inbounds { i32, [1 x i32] }, ptr %r30, i32 0, i32 0
  store i32 1, ptr %r31
  %r32 = getelementptr inbounds { i32, [1 x i32] }, ptr %r30, i32 0, i32 1
  %r33 = getelementptr inbounds { ptr }, ptr %r32, i32 0, i32 0
  store ptr %r29, ptr %r33
  br label %sw.cont.10

sw.arm.12:
  %r34 = getelementptr inbounds { i32, [1 x i32] }, ptr %r22, i32 0, i32 1
  %r35 = getelementptr inbounds { i8 }, ptr %r34, i32 0, i32 0
  %r36 = load i8, ptr %r35
  store i8 %r36, ptr %r37
  %r38 = load i8, ptr %r37
  store i8 %r38, ptr %r39
  %r40 = call ptr @gc_alloc(i64 8)
  %r41 = getelementptr inbounds { i32, [1 x i32] }, ptr %r40, i32 0, i32 0
  store i32 0, ptr %r41
  %r42 = getelementptr inbounds { i32, [1 x i32] }, ptr %r40, i32 0, i32 1
  %r43 = getelementptr inbounds { ptr }, ptr %r42, i32 0, i32 0
  store ptr @.adt.tag.0, ptr %r43
  br label %sw.cont.10

sw.fail.13:
  call void @gs_match_fail()
  unreachable

if.then.14:
  %r47 = load { ptr, i32, ptr }, ptr %r1
  %r48 = call ptr @std.json.expectLiteral({ ptr, i32, ptr } %r47, ptr @.str.37, ptr null)
  %r49 = getelementptr inbounds { i32, [1 x i32] }, ptr %r48, i32 0, i32 0
  %r50 = load i32, ptr %r49
  switch i32 %r50, label %sw.fail.20 [ i32 1, label %sw.arm.18 i32 0, label %sw.arm.19 ]

if.else.15:
  %r75 = load i32, ptr %r12
  %r76 = icmp eq i32 %r75, 102
  br i1 %r76, label %if.then.21, label %if.else.22

if.cont.16:
  %r181 = phi ptr [ %r74, %sw.cont.17 ], [ %r180, %if.cont.23 ]
  br label %if.cont.9

sw.cont.17:
  %r74 = phi ptr [ %r56, %sw.arm.18 ], [ %r70, %sw.arm.19 ]
  br label %if.cont.16

sw.arm.18:
  %r51 = getelementptr inbounds { i32, [1 x i32] }, ptr %r48, i32 0, i32 1
  %r52 = getelementptr inbounds { ptr }, ptr %r51, i32 0, i32 0
  %r53 = load ptr, ptr %r52
  store ptr %r53, ptr %r54
  %r55 = load ptr, ptr %r54
  %r56 = call ptr @gc_alloc(i64 8)
  %r57 = getelementptr inbounds { i32, [1 x i32] }, ptr %r56, i32 0, i32 0
  store i32 1, ptr %r57
  %r58 = getelementptr inbounds { i32, [1 x i32] }, ptr %r56, i32 0, i32 1
  %r59 = getelementptr inbounds { ptr }, ptr %r58, i32 0, i32 0
  store ptr %r55, ptr %r59
  br label %sw.cont.17

sw.arm.19:
  %r60 = getelementptr inbounds { i32, [1 x i32] }, ptr %r48, i32 0, i32 1
  %r61 = getelementptr inbounds { i8 }, ptr %r60, i32 0, i32 0
  %r62 = load i8, ptr %r61
  store i8 %r62, ptr %r63
  %r64 = load i8, ptr %r63
  store i8 %r64, ptr %r65
  %r66 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r67 = getelementptr inbounds { i32, [1 x i64] }, ptr %r66, i32 0, i32 0
  store i32 1, ptr %r67
  %r68 = getelementptr inbounds { i32, [1 x i64] }, ptr %r66, i32 0, i32 1
  %r69 = getelementptr inbounds { i1 }, ptr %r68, i32 0, i32 0
  store i1 true, ptr %r69
  %r70 = call ptr @gc_alloc(i64 8)
  %r71 = getelementptr inbounds { i32, [1 x i32] }, ptr %r70, i32 0, i32 0
  store i32 0, ptr %r71
  %r72 = getelementptr inbounds { i32, [1 x i32] }, ptr %r70, i32 0, i32 1
  %r73 = getelementptr inbounds { ptr }, ptr %r72, i32 0, i32 0
  store ptr %r66, ptr %r73
  br label %sw.cont.17

sw.fail.20:
  call void @gs_match_fail()
  unreachable

if.then.21:
  %r77 = load { ptr, i32, ptr }, ptr %r1
  %r78 = call ptr @std.json.expectLiteral({ ptr, i32, ptr } %r77, ptr @.str.38, ptr null)
  %r79 = getelementptr inbounds { i32, [1 x i32] }, ptr %r78, i32 0, i32 0
  %r80 = load i32, ptr %r79
  switch i32 %r80, label %sw.fail.27 [ i32 1, label %sw.arm.25 i32 0, label %sw.arm.26 ]

if.else.22:
  %r105 = load i32, ptr %r12
  %r106 = icmp eq i32 %r105, 34
  br i1 %r106, label %if.then.28, label %if.else.29

if.cont.23:
  %r180 = phi ptr [ %r104, %sw.cont.24 ], [ %r179, %if.cont.30 ]
  br label %if.cont.16

sw.cont.24:
  %r104 = phi ptr [ %r86, %sw.arm.25 ], [ %r100, %sw.arm.26 ]
  br label %if.cont.23

sw.arm.25:
  %r81 = getelementptr inbounds { i32, [1 x i32] }, ptr %r78, i32 0, i32 1
  %r82 = getelementptr inbounds { ptr }, ptr %r81, i32 0, i32 0
  %r83 = load ptr, ptr %r82
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r84
  %r86 = call ptr @gc_alloc(i64 8)
  %r87 = getelementptr inbounds { i32, [1 x i32] }, ptr %r86, i32 0, i32 0
  store i32 1, ptr %r87
  %r88 = getelementptr inbounds { i32, [1 x i32] }, ptr %r86, i32 0, i32 1
  %r89 = getelementptr inbounds { ptr }, ptr %r88, i32 0, i32 0
  store ptr %r85, ptr %r89
  br label %sw.cont.24

sw.arm.26:
  %r90 = getelementptr inbounds { i32, [1 x i32] }, ptr %r78, i32 0, i32 1
  %r91 = getelementptr inbounds { i8 }, ptr %r90, i32 0, i32 0
  %r92 = load i8, ptr %r91
  store i8 %r92, ptr %r93
  %r94 = load i8, ptr %r93
  store i8 %r94, ptr %r95
  %r96 = call ptr @gc_alloc_atomic_uninit(i64 16)
  %r97 = getelementptr inbounds { i32, [1 x i64] }, ptr %r96, i32 0, i32 0
  store i32 1, ptr %r97
  %r98 = getelementptr inbounds { i32, [1 x i64] }, ptr %r96, i32 0, i32 1
  %r99 = getelementptr inbounds { i1 }, ptr %r98, i32 0, i32 0
  store i1 false, ptr %r99
  %r100 = call ptr @gc_alloc(i64 8)
  %r101 = getelementptr inbounds { i32, [1 x i32] }, ptr %r100, i32 0, i32 0
  store i32 0, ptr %r101
  %r102 = getelementptr inbounds { i32, [1 x i32] }, ptr %r100, i32 0, i32 1
  %r103 = getelementptr inbounds { ptr }, ptr %r102, i32 0, i32 0
  store ptr %r96, ptr %r103
  br label %sw.cont.24

sw.fail.27:
  call void @gs_match_fail()
  unreachable

if.then.28:
  %r107 = load { ptr, i32, ptr }, ptr %r1
  %r108 = call ptr @std.json.parseStringRaw({ ptr, i32, ptr } %r107, ptr null)
  %r109 = getelementptr inbounds { i32, [1 x i32] }, ptr %r108, i32 0, i32 0
  %r110 = load i32, ptr %r109
  switch i32 %r110, label %sw.fail.34 [ i32 1, label %sw.arm.32 i32 0, label %sw.arm.33 ]

if.else.29:
  %r136 = load i32, ptr %r12
  %r137 = icmp eq i32 %r136, 91
  br i1 %r137, label %if.then.35, label %if.else.36

if.cont.30:
  %r179 = phi ptr [ %r135, %sw.cont.31 ], [ %r178, %if.cont.37 ]
  br label %if.cont.23

sw.cont.31:
  %r135 = phi ptr [ %r116, %sw.arm.32 ], [ %r131, %sw.arm.33 ]
  br label %if.cont.30

sw.arm.32:
  %r111 = getelementptr inbounds { i32, [1 x i32] }, ptr %r108, i32 0, i32 1
  %r112 = getelementptr inbounds { ptr }, ptr %r111, i32 0, i32 0
  %r113 = load ptr, ptr %r112
  store ptr %r113, ptr %r114
  %r115 = load ptr, ptr %r114
  %r116 = call ptr @gc_alloc(i64 8)
  %r117 = getelementptr inbounds { i32, [1 x i32] }, ptr %r116, i32 0, i32 0
  store i32 1, ptr %r117
  %r118 = getelementptr inbounds { i32, [1 x i32] }, ptr %r116, i32 0, i32 1
  %r119 = getelementptr inbounds { ptr }, ptr %r118, i32 0, i32 0
  store ptr %r115, ptr %r119
  br label %sw.cont.31

sw.arm.33:
  %r120 = getelementptr inbounds { i32, [1 x i32] }, ptr %r108, i32 0, i32 1
  %r121 = getelementptr inbounds { ptr }, ptr %r120, i32 0, i32 0
  %r122 = load ptr, ptr %r121
  store ptr %r122, ptr %r123
  %r124 = load ptr, ptr %r123
  store ptr %r124, ptr %r125
  %r126 = load ptr, ptr %r125
  %r127 = call ptr @gc_alloc(i64 16)
  %r128 = getelementptr inbounds { i32, [1 x i64] }, ptr %r127, i32 0, i32 0
  store i32 4, ptr %r128
  %r129 = getelementptr inbounds { i32, [1 x i64] }, ptr %r127, i32 0, i32 1
  %r130 = getelementptr inbounds { ptr }, ptr %r129, i32 0, i32 0
  store ptr %r126, ptr %r130
  %r131 = call ptr @gc_alloc(i64 8)
  %r132 = getelementptr inbounds { i32, [1 x i32] }, ptr %r131, i32 0, i32 0
  store i32 0, ptr %r132
  %r133 = getelementptr inbounds { i32, [1 x i32] }, ptr %r131, i32 0, i32 1
  %r134 = getelementptr inbounds { ptr }, ptr %r133, i32 0, i32 0
  store ptr %r127, ptr %r134
  br label %sw.cont.31

sw.fail.34:
  call void @gs_match_fail()
  unreachable

if.then.35:
  %r138 = load { ptr, i32, ptr }, ptr %r1
  %r139 = load i32, ptr %r2
  %r140 = add i32 %r139, 1
  %r141 = tail call ptr @std.json.parseArray({ ptr, i32, ptr } %r138, i32 %r140, ptr null)
  br label %if.cont.37

if.else.36:
  %r142 = load i32, ptr %r12
  %r143 = icmp eq i32 %r142, 123
  br i1 %r143, label %if.then.38, label %if.else.39

if.cont.37:
  %r178 = phi ptr [ %r141, %if.then.35 ], [ %r177, %if.cont.40 ]
  br label %if.cont.30

if.then.38:
  %r144 = load { ptr, i32, ptr }, ptr %r1
  %r145 = load i32, ptr %r2
  %r146 = add i32 %r145, 1
  %r147 = tail call ptr @std.json.parseObject({ ptr, i32, ptr } %r144, i32 %r146, ptr null)
  br label %if.cont.40

if.else.39:
  %r148 = load i32, ptr %r12
  %r149 = icmp eq i32 %r148, 45
  br i1 %r149, label %or.end.42, label %or.rhs.41

if.cont.40:
  %r177 = phi ptr [ %r147, %if.then.38 ], [ %r176, %if.cont.47 ]
  br label %if.cont.37

or.rhs.41:
  %r150 = load i32, ptr %r12
  %r151 = icmp sge i32 %r150, 48
  br i1 %r151, label %and.rhs.43, label %and.end.44

or.end.42:
  %r155 = phi i1 [ true, %if.else.39 ], [ %r154, %and.end.44 ]
  br i1 %r155, label %if.then.45, label %if.else.46

and.rhs.43:
  %r152 = load i32, ptr %r12
  %r153 = icmp sle i32 %r152, 57
  br label %and.end.44

and.end.44:
  %r154 = phi i1 [ false, %or.rhs.41 ], [ %r153, %and.rhs.43 ]
  br label %or.end.42

if.then.45:
  %r156 = load { ptr, i32, ptr }, ptr %r1
  %r157 = tail call ptr @std.json.parseNumber({ ptr, i32, ptr } %r156, ptr null)
  br label %if.cont.47

if.else.46:
  %r158 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.50

if.cont.47:
  %r176 = phi ptr [ %r157, %if.then.45 ], [ %r172, %match.cont.48 ]
  br label %if.cont.40

match.cont.48:
  %r162 = phi ptr [ %r161, %match.test.50 ]
  %r163 = load i32, ptr %r162
  %r164 = call ptr @std.str.intToStr(i32 %r163, ptr null)
  %r165 = call i64 @gs_strlen(ptr @.str.59)
  %r166 = call i64 @gs_strlen(ptr %r164)
  %r167 = add i64 %r165, %r166
  %r168 = add i64 %r167, 1
  %r169 = call ptr @gc_alloc_atomic_uninit(i64 %r168)
  call void @llvm.memcpy.p0.p0.i64(ptr %r169, ptr @.str.59, i64 %r165, i1 false)
  %r170 = getelementptr i8, ptr %r169, i64 %r165
  call void @llvm.memcpy.p0.p0.i64(ptr %r170, ptr %r164, i64 %r166, i1 false)
  %r171 = getelementptr i8, ptr %r169, i64 %r167
  store i8 0, ptr %r171
  %r172 = call ptr @gc_alloc(i64 8)
  %r173 = getelementptr inbounds { i32, [1 x i32] }, ptr %r172, i32 0, i32 0
  store i32 1, ptr %r173
  %r174 = getelementptr inbounds { i32, [1 x i32] }, ptr %r172, i32 0, i32 1
  %r175 = getelementptr inbounds { ptr }, ptr %r174, i32 0, i32 0
  store ptr %r169, ptr %r175
  br label %if.cont.47

match.fail.49:
  call void @gs_match_fail()
  unreachable

match.test.50:
  %r159 = extractvalue { ptr, i32, ptr } %r158, 2
  store ptr %r159, ptr %r160
  %r161 = load ptr, ptr %r160
  br label %match.cont.48
}

define internal i32 @std.json.peek({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r4 = alloca ptr
  %r8 = alloca i32
  %r12 = alloca i32
  %r18 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  %r2 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi ptr [ %r5, %match.test.3 ]
  %r7 = load i32, ptr %r6
  store i32 %r7, ptr %r8
  %r9 = load i32, ptr %r8
  %r10 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.6

match.fail.2:
  call void @gs_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, i32, ptr } %r2, 2
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  br label %match.cont.1

match.cont.4:
  %r14 = phi i32 [ %r13, %match.test.6 ]
  %r15 = icmp sge i32 %r9, %r14
  br i1 %r15, label %if.then.7, label %if.else.8

match.fail.5:
  call void @gs_match_fail()
  unreachable

match.test.6:
  %r11 = extractvalue { ptr, i32, ptr } %r10, 1
  store i32 %r11, ptr %r12
  %r13 = load i32, ptr %r12
  br label %match.cont.4

if.then.7:
  br label %if.cont.9

if.else.8:
  %r16 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.12

if.cont.9:
  %r27 = phi i32 [ -1, %if.then.7 ], [ %r26, %str.ok.14 ]
  ret i32 %r27

match.cont.10:
  %r20 = phi ptr [ %r19, %match.test.12 ]
  %r21 = load i32, ptr %r8
  %r22 = icmp slt i32 %r21, 0
  br i1 %r22, label %str.oob_trap.13, label %str.ok.14

match.fail.11:
  call void @gs_match_fail()
  unreachable

match.test.12:
  %r17 = extractvalue { ptr, i32, ptr } %r16, 0
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  br label %match.cont.10

str.oob_trap.13:
  call void @gs_bounds_fail(i32 %r21, i32 0)
  unreachable

str.ok.14:
  %r23 = sext i32 %r21 to i64
  %r24 = getelementptr i8, ptr %r20, i64 %r23
  %r25 = load i8, ptr %r24
  %r26 = zext i8 %r25 to i32
  br label %if.cont.9
}

define internal void @std.json.pushUtf8({ ptr, ptr, ptr } %arg0, i32 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i32
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i32 %arg1, ptr %r2
  %r3 = load i32, ptr %r2
  %r4 = icmp slt i32 %r3, 128
  br i1 %r4, label %if.then.1, label %if.else.2

if.then.1:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  %r6 = load i32, ptr %r2
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r5, i32 %r6, ptr null)
  br label %if.cont.3

if.else.2:
  %r7 = load i32, ptr %r2
  %r8 = icmp slt i32 %r7, 2048
  br i1 %r8, label %if.then.4, label %if.else.5

if.cont.3:
  %r58 = phi i8 [ 0, %if.then.1 ], [ %r57, %if.cont.6 ]
  ret void

if.then.4:
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  %r10 = load i32, ptr %r2
  %r11 = and i32 6, 31
  %r12 = lshr i32 %r10, %r11
  %r13 = or i32 192, %r12
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r9, i32 %r13, ptr null)
  %r14 = load { ptr, ptr, ptr }, ptr %r1
  %r15 = load i32, ptr %r2
  %r16 = and i32 %r15, 63
  %r17 = or i32 128, %r16
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r14, i32 %r17, ptr null)
  br label %if.cont.6

if.else.5:
  %r18 = load i32, ptr %r2
  %r19 = icmp slt i32 %r18, 65536
  br i1 %r19, label %if.then.7, label %if.else.8

if.cont.6:
  %r57 = phi i8 [ 0, %if.then.4 ], [ %r56, %if.cont.9 ]
  br label %if.cont.3

if.then.7:
  %r20 = load { ptr, ptr, ptr }, ptr %r1
  %r21 = load i32, ptr %r2
  %r22 = and i32 12, 31
  %r23 = lshr i32 %r21, %r22
  %r24 = or i32 224, %r23
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r20, i32 %r24, ptr null)
  %r25 = load { ptr, ptr, ptr }, ptr %r1
  %r26 = load i32, ptr %r2
  %r27 = and i32 6, 31
  %r28 = lshr i32 %r26, %r27
  %r29 = and i32 %r28, 63
  %r30 = or i32 128, %r29
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r25, i32 %r30, ptr null)
  %r31 = load { ptr, ptr, ptr }, ptr %r1
  %r32 = load i32, ptr %r2
  %r33 = and i32 %r32, 63
  %r34 = or i32 128, %r33
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r31, i32 %r34, ptr null)
  br label %if.cont.9

if.else.8:
  %r35 = load { ptr, ptr, ptr }, ptr %r1
  %r36 = load i32, ptr %r2
  %r37 = and i32 18, 31
  %r38 = lshr i32 %r36, %r37
  %r39 = or i32 240, %r38
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r35, i32 %r39, ptr null)
  %r40 = load { ptr, ptr, ptr }, ptr %r1
  %r41 = load i32, ptr %r2
  %r42 = and i32 12, 31
  %r43 = lshr i32 %r41, %r42
  %r44 = and i32 %r43, 63
  %r45 = or i32 128, %r44
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r40, i32 %r45, ptr null)
  %r46 = load { ptr, ptr, ptr }, ptr %r1
  %r47 = load i32, ptr %r2
  %r48 = and i32 6, 31
  %r49 = lshr i32 %r47, %r48
  %r50 = and i32 %r49, 63
  %r51 = or i32 128, %r50
  call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r46, i32 %r51, ptr null)
  %r52 = load { ptr, ptr, ptr }, ptr %r1
  %r53 = load i32, ptr %r2
  %r54 = and i32 %r53, 63
  %r55 = or i32 128, %r54
  tail call void @std.buf.bufPushByte({ ptr, ptr, ptr } %r52, i32 %r55, ptr null)
  br label %if.cont.9

if.cont.9:
  %r56 = phi i8 [ 0, %if.then.7 ], [ 0, %if.else.8 ]
  br label %if.cont.6
}

define internal ptr @std.json.readHex4({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r5 = alloca i32
  %r9 = alloca i32
  %r13 = alloca i32
  %r17 = alloca i32
  %r31 = alloca ptr
  store { ptr, i32, ptr } %arg0, ptr %r1
  %r2 = load { ptr, i32, ptr }, ptr %r1
  %r3 = call i32 @std.json.bump({ ptr, i32, ptr } %r2, ptr null)
  %r4 = call i32 @std.json.hexVal(i32 %r3, ptr null)
  store i32 %r4, ptr %r5
  %r6 = load { ptr, i32, ptr }, ptr %r1
  %r7 = call i32 @std.json.bump({ ptr, i32, ptr } %r6, ptr null)
  %r8 = call i32 @std.json.hexVal(i32 %r7, ptr null)
  store i32 %r8, ptr %r9
  %r10 = load { ptr, i32, ptr }, ptr %r1
  %r11 = call i32 @std.json.bump({ ptr, i32, ptr } %r10, ptr null)
  %r12 = call i32 @std.json.hexVal(i32 %r11, ptr null)
  store i32 %r12, ptr %r13
  %r14 = load { ptr, i32, ptr }, ptr %r1
  %r15 = call i32 @std.json.bump({ ptr, i32, ptr } %r14, ptr null)
  %r16 = call i32 @std.json.hexVal(i32 %r15, ptr null)
  store i32 %r16, ptr %r17
  %r18 = load i32, ptr %r5
  %r19 = icmp slt i32 %r18, 0
  br i1 %r19, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r20 = load i32, ptr %r9
  %r21 = icmp slt i32 %r20, 0
  br label %or.end.2

or.end.2:
  %r22 = phi i1 [ true, %entry ], [ %r21, %or.rhs.1 ]
  br i1 %r22, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r23 = load i32, ptr %r13
  %r24 = icmp slt i32 %r23, 0
  br label %or.end.4

or.end.4:
  %r25 = phi i1 [ true, %or.end.2 ], [ %r24, %or.rhs.3 ]
  br i1 %r25, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r26 = load i32, ptr %r17
  %r27 = icmp slt i32 %r26, 0
  br label %or.end.6

or.end.6:
  %r28 = phi i1 [ true, %or.end.4 ], [ %r27, %or.rhs.5 ]
  br i1 %r28, label %if.then.7, label %if.else.8

if.then.7:
  %r29 = load { ptr, i32, ptr }, ptr %r1
  br label %match.test.12

if.else.8:
  %r47 = load i32, ptr %r5
  %r48 = and i32 12, 31
  %r49 = shl i32 %r47, %r48
  %r50 = load i32, ptr %r9
  %r51 = and i32 8, 31
  %r52 = shl i32 %r50, %r51
  %r53 = or i32 %r49, %r52
  %r54 = load i32, ptr %r13
  %r55 = and i32 4, 31
  %r56 = shl i32 %r54, %r55
  %r57 = or i32 %r53, %r56
  %r58 = load i32, ptr %r17
  %r59 = or i32 %r57, %r58
  %r60 = call ptr @gc_alloc_atomic_uninit(i64 8)
  %r61 = getelementptr inbounds { i32, [1 x i32] }, ptr %r60, i32 0, i32 0
  store i32 0, ptr %r61
  %r62 = getelementptr inbounds { i32, [1 x i32] }, ptr %r60, i32 0, i32 1
  %r63 = getelementptr inbounds { i32 }, ptr %r62, i32 0, i32 0
  store i32 %r59, ptr %r63
  br label %if.cont.9

if.cont.9:
  %r64 = phi ptr [ %r43, %match.cont.10 ], [ %r60, %if.else.8 ]
  ret ptr %r64

match.cont.10:
  %r33 = phi ptr [ %r32, %match.test.12 ]
  %r34 = load i32, ptr %r33
  %r35 = call ptr @std.str.intToStr(i32 %r34, ptr null)
  %r36 = call i64 @gs_strlen(ptr @.str.60)
  %r37 = call i64 @gs_strlen(ptr %r35)
  %r38 = add i64 %r36, %r37
  %r39 = add i64 %r38, 1
  %r40 = call ptr @gc_alloc_atomic_uninit(i64 %r39)
  call void @llvm.memcpy.p0.p0.i64(ptr %r40, ptr @.str.60, i64 %r36, i1 false)
  %r41 = getelementptr i8, ptr %r40, i64 %r36
  call void @llvm.memcpy.p0.p0.i64(ptr %r41, ptr %r35, i64 %r37, i1 false)
  %r42 = getelementptr i8, ptr %r40, i64 %r38
  store i8 0, ptr %r42
  %r43 = call ptr @gc_alloc(i64 8)
  %r44 = getelementptr inbounds { i32, [1 x i32] }, ptr %r43, i32 0, i32 0
  store i32 1, ptr %r44
  %r45 = getelementptr inbounds { i32, [1 x i32] }, ptr %r43, i32 0, i32 1
  %r46 = getelementptr inbounds { ptr }, ptr %r45, i32 0, i32 0
  store ptr %r40, ptr %r46
  br label %if.cont.9

match.fail.11:
  call void @gs_match_fail()
  unreachable

match.test.12:
  %r30 = extractvalue { ptr, i32, ptr } %r29, 2
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  br label %match.cont.10
}

define internal void @std.json.skipWs({ ptr, i32, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i32, ptr }
  %r2 = alloca i1
  %r3 = alloca ptr
  %r8 = alloca i32
  %r22 = alloca i32
  store { ptr, i32, ptr } %arg0, ptr %r1
  store i1 true, ptr %r2
  store ptr %r2, ptr %r3
  br label %while.cond.1

while.cond.1:
  %r4 = load ptr, ptr %r3
  %r5 = load i1, ptr %r4
  br i1 %r5, label %while.body.2, label %while.end.3

while.body.2:
  %r6 = load { ptr, i32, ptr }, ptr %r1
  %r7 = call i32 @std.json.peek({ ptr, i32, ptr } %r6, ptr null)
  store i32 %r7, ptr %r8
  %r9 = load i32, ptr %r8
  %r10 = icmp eq i32 %r9, 32
  br i1 %r10, label %or.end.5, label %or.rhs.4

while.end.3:
  ret void

or.rhs.4:
  %r11 = load i32, ptr %r8
  %r12 = icmp eq i32 %r11, 9
  br label %or.end.5

or.end.5:
  %r13 = phi i1 [ true, %while.body.2 ], [ %r12, %or.rhs.4 ]
  br i1 %r13, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r14 = load i32, ptr %r8
  %r15 = icmp eq i32 %r14, 10
  br label %or.end.7

or.end.7:
  %r16 = phi i1 [ true, %or.end.5 ], [ %r15, %or.rhs.6 ]
  br i1 %r16, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r17 = load i32, ptr %r8
  %r18 = icmp eq i32 %r17, 13
  br label %or.end.9

or.end.9:
  %r19 = phi i1 [ true, %or.end.7 ], [ %r18, %or.rhs.8 ]
  br i1 %r19, label %if.then.10, label %if.else.11

if.then.10:
  %r20 = load { ptr, i32, ptr }, ptr %r1
  %r21 = call i32 @std.json.bump({ ptr, i32, ptr } %r20, ptr null)
  store i32 %r21, ptr %r22
  br label %if.cont.12

if.else.11:
  %r23 = load ptr, ptr %r3
  store i1 false, ptr %r23
  br label %if.cont.12

if.cont.12:
  %r24 = phi i8 [ 0, %if.then.10 ], [ 0, %if.else.11 ]
  br label %while.cond.1
}

define internal ptr @std.json.stringify(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r3 = alloca { ptr, ptr, ptr }
  store ptr %arg0, ptr %r1
  %r2 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r2, ptr %r3
  %r4 = load { ptr, ptr, ptr }, ptr %r3
  %r5 = load ptr, ptr %r1
  call void @std.json.emitValue({ ptr, ptr, ptr } %r4, ptr %r5, i1 false, i32 0, ptr null)
  %r6 = load { ptr, ptr, ptr }, ptr %r3
  %r7 = tail call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r6, ptr null)
  ret ptr %r7
}

define internal ptr @std.json.stringifyPretty(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r3 = alloca { ptr, ptr, ptr }
  store ptr %arg0, ptr %r1
  %r2 = call { ptr, ptr, ptr } @std.buf.bufNew(ptr null)
  store { ptr, ptr, ptr } %r2, ptr %r3
  %r4 = load { ptr, ptr, ptr }, ptr %r3
  %r5 = load ptr, ptr %r1
  call void @std.json.emitValue({ ptr, ptr, ptr } %r4, ptr %r5, i1 true, i32 0, ptr null)
  %r6 = load { ptr, ptr, ptr }, ptr %r3
  %r7 = tail call ptr @std.buf.bufToString({ ptr, ptr, ptr } %r6, ptr null)
  ret ptr %r7
}

define internal ptr @std.list.listRev_String(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = tail call ptr @std.list.revLoop_String(ptr %r2, ptr @.adt.tag.0, ptr null)
  ret ptr %r3
}

define internal ptr @"std.list.listRev_TupStringAndstd$codec$Value"(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = tail call ptr @"std.list.revLoop_TupStringAndstd$codec$Value"(ptr %r2, ptr @.adt.tag.0, ptr null)
  ret ptr %r3
}

define internal ptr @"std.list.listRev_std$codec$Value"(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = tail call ptr @"std.list.revLoop_std$codec$Value"(ptr %r2, ptr @.adt.tag.0, ptr null)
  ret ptr %r3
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

define internal ptr @"std.list.revLoop_TupStringAndstd$codec$Value"(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca { ptr, ptr }
  %r13 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds { i32, [3 x i32] }, ptr %r3, i32 0, i32 0
  %r5 = load i32, ptr %r4
  switch i32 %r5, label %sw.fail.4 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 ]

sw.cont.1:
  %r23 = phi ptr [ %r6, %sw.arm.2 ], [ %r22, %sw.arm.3 ]
  ret ptr %r23

sw.arm.2:
  %r6 = load ptr, ptr %r2
  br label %sw.cont.1

sw.arm.3:
  %r7 = getelementptr inbounds { i32, [3 x i32] }, ptr %r3, i32 0, i32 1
  %r8 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r7, i32 0, i32 0
  %r9 = load { ptr, ptr }, ptr %r8
  store { ptr, ptr } %r9, ptr %r10
  %r11 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r7, i32 0, i32 1
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = load { ptr, ptr }, ptr %r10
  %r16 = load ptr, ptr %r2
  %r17 = call ptr @gc_alloc(i64 16)
  %r18 = getelementptr inbounds { i32, [3 x i32] }, ptr %r17, i32 0, i32 0
  store i32 1, ptr %r18
  %r19 = getelementptr inbounds { i32, [3 x i32] }, ptr %r17, i32 0, i32 1
  %r20 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r19, i32 0, i32 0
  store { ptr, ptr } %r15, ptr %r20
  %r21 = getelementptr inbounds { { ptr, ptr }, ptr }, ptr %r19, i32 0, i32 1
  store ptr %r16, ptr %r21
  %r22 = tail call ptr @"std.list.revLoop_TupStringAndstd$codec$Value"(ptr %r14, ptr %r17, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
}

define internal ptr @"std.list.revLoop_std$codec$Value"(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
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
  %r22 = tail call ptr @"std.list.revLoop_std$codec$Value"(ptr %r14, ptr %r17, ptr null)
  br label %sw.cont.1

sw.fail.4:
  call void @gs_match_fail()
  unreachable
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
  %r3 = phi ptr [ @.str.37, %if.then.1 ], [ @.str.38, %if.else.2 ]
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
  %r31 = phi ptr [ @.str.61, %if.then.4 ], [ %r30, %if.cont.9 ]
  br label %if.cont.3

if.then.7:
  br label %if.cont.9

if.else.8:
  br label %if.cont.9

if.cont.9:
  %r30 = phi ptr [ @.str.62, %if.then.7 ], [ @.str.63, %if.else.8 ]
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
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r4, ptr @.str.64, ptr null)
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
  %r110 = phi ptr [ @.str.65, %if.then.1 ], [ %r109, %if.cont.6 ]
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
  %r109 = phi ptr [ @.str.66, %if.then.4 ], [ %r108, %while.end.32 ]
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
  %r158 = phi ptr [ @.str.65, %if.then.1 ], [ %r157, %if.cont.6 ]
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
  %r157 = phi ptr [ @.str.13, %if.then.4 ], [ %r146, %sfb.done.54 ]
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
  store ptr @.str.67, ptr %r14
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
  %r221 = call i64 @gs_strlen(ptr @.str.68)
  %r222 = call i64 @gs_strlen(ptr %r220)
  %r223 = add i64 %r221, %r222
  %r224 = add i64 %r223, 1
  %r225 = call ptr @gc_alloc_atomic_uninit(i64 %r224)
  call void @llvm.memcpy.p0.p0.i64(ptr %r225, ptr @.str.68, i64 %r221, i1 false)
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
  %r32 = call i64 @gs_strlen(ptr @.str.69)
  %r33 = call i64 @gs_strlen(ptr %r31)
  %r34 = add i64 %r32, %r33
  %r35 = add i64 %r34, 1
  %r36 = call ptr @gc_alloc_atomic_uninit(i64 %r35)
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr @.str.69, i64 %r32, i1 false)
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
  store ptr @.str.70, ptr %r14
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
  %r36 = call i64 @gs_strlen(ptr @.str.71)
  %r37 = call i64 @gs_strlen(ptr %r35)
  %r38 = add i64 %r36, %r37
  %r39 = add i64 %r38, 1
  %r40 = call ptr @gc_alloc_atomic_uninit(i64 %r39)
  call void @llvm.memcpy.p0.p0.i64(ptr %r40, ptr @.str.71, i64 %r36, i1 false)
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
  %r112 = call i64 @gs_strlen(ptr @.str.71)
  %r113 = call i64 @gs_strlen(ptr %r111)
  %r114 = add i64 %r112, %r113
  %r115 = add i64 %r114, 1
  %r116 = call ptr @gc_alloc_atomic_uninit(i64 %r115)
  call void @llvm.memcpy.p0.p0.i64(ptr %r116, ptr @.str.71, i64 %r112, i1 false)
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


