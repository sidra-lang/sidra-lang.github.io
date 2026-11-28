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

declare void @gs_canvas_circle(double, double, double, i32, i32, i32, double)
declare void @gs_canvas_clear(i32, i32, i32)
declare void @gs_canvas_line(double, double, double, double, double, i32, i32, i32, double)
declare void @gs_canvas_ring(double, double, double, double, i32, i32, i32, double)

@.str.0 = private unnamed_addr constant [67 x i8] c"Canvas Wasm module ready \E2\80\94 rendering 60fps via gs_frame(t, w, h)\00", align 1

define void @__geisha_init() nounwind "wasm-export-name"="__geisha_init" {
entry:
  call void @printLn(ptr @.str.0, ptr null)
  ret void
}

define internal void @__gs_fn_gs_frame(double %arg0, double %arg1, double %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca double
  %r3 = alloca double
  %r6 = alloca double
  %r9 = alloca double
  %r16 = alloca double
  %r19 = alloca double
  %r21 = alloca ptr
  %r28 = alloca double
  %r37 = alloca double
  %r46 = alloca double
  %r57 = alloca i32
  %r63 = alloca double
  %r64 = alloca i32
  %r65 = alloca ptr
  %r72 = alloca i32
  %r75 = alloca double
  %r82 = alloca double
  %r91 = alloca double
  %r100 = alloca double
  %r109 = alloca double
  %r117 = alloca double
  %r126 = alloca double
  %r136 = alloca double
  %r146 = alloca double
  %r155 = alloca i1
  store double %arg0, ptr %r1
  store double %arg1, ptr %r2
  store double %arg2, ptr %r3
  call void @gs_canvas_clear(i32 250, i32 249, i32 246)
  %r4 = load double, ptr %r2
  %r5 = fmul double %r4, 0x3FE0000000000000
  store double %r5, ptr %r6
  %r7 = load double, ptr %r3
  %r8 = fmul double %r7, 0x3FE0000000000000
  store double %r8, ptr %r9
  %r10 = load double, ptr %r2
  %r11 = load double, ptr %r3
  %r12 = fcmp olt double %r10, %r11
  br i1 %r12, label %if.then.1, label %if.else.2

if.then.1:
  %r13 = load double, ptr %r2
  br label %if.cont.3

if.else.2:
  %r14 = load double, ptr %r3
  br label %if.cont.3

if.cont.3:
  %r15 = phi double [ %r13, %if.then.1 ], [ %r14, %if.else.2 ]
  store double %r15, ptr %r16
  %r17 = load double, ptr %r16
  %r18 = fmul double %r17, 0x3FD3D70A3D70A3D7
  store double %r18, ptr %r19
  %r20 = call ptr @gc_alloc_atomic_uninit(i64 8)
  store i32 0, ptr %r20
  store ptr %r20, ptr %r21
  br label %while.cond.4

while.cond.4:
  %r22 = load ptr, ptr %r21
  %r23 = load i32, ptr %r22
  %r24 = icmp slt i32 %r23, 5
  br i1 %r24, label %while.body.5, label %while.end.6

while.body.5:
  %r25 = load ptr, ptr %r21
  %r26 = load i32, ptr %r25
  %r27 = sitofp i32 %r26 to double
  store double %r27, ptr %r28
  %r29 = load double, ptr %r1
  %r30 = fmul double %r29, 0x3FF199999999999A
  %r31 = load double, ptr %r28
  %r32 = fmul double %r31, 0x3FE6666666666666
  %r33 = fsub double %r30, %r32
  %r34 = call double @std.math.sin(double %r33, ptr null)
  %r35 = fmul double 0x3FE0000000000000, %r34
  %r36 = fadd double 0x3FE0000000000000, %r35
  store double %r36, ptr %r37
  %r38 = load double, ptr %r19
  %r39 = load double, ptr %r28
  %r40 = fmul double %r39, 0x3FCC28F5C28F5C29
  %r41 = fadd double 0x3FDAE147AE147AE1, %r40
  %r42 = fmul double %r38, %r41
  %r43 = load double, ptr %r37
  %r44 = fmul double %r43, 0x4014000000000000
  %r45 = fadd double %r42, %r44
  store double %r45, ptr %r46
  %r47 = load double, ptr %r6
  %r48 = load double, ptr %r9
  %r49 = load double, ptr %r46
  %r50 = load double, ptr %r37
  %r51 = fmul double %r50, 0x3FA999999999999A
  %r52 = fadd double 0x3FB47AE147AE147B, %r51
  call void @gs_canvas_ring(double %r47, double %r48, double %r49, double 0x3FF0000000000000, i32 23, i32 22, i32 21, double %r52)
  %r53 = load ptr, ptr %r21
  %r54 = load ptr, ptr %r21
  %r55 = load i32, ptr %r54
  %r56 = add i32 %r55, 1
  store i32 %r56, ptr %r53
  br label %while.cond.4

while.end.6:
  store i32 28, ptr %r57
  %r58 = call double @std.math.pi(ptr null)
  %r59 = fmul double 0x4000000000000000, %r58
  %r60 = load i32, ptr %r57
  %r61 = sitofp i32 %r60 to double
  %r62 = fdiv double %r59, %r61
  store double %r62, ptr %r63
  store i32 0, ptr %r64
  store ptr %r64, ptr %r65
  br label %while.cond.7

while.cond.7:
  %r66 = load ptr, ptr %r65
  %r67 = load i32, ptr %r66
  %r68 = load i32, ptr %r57
  %r69 = icmp slt i32 %r67, %r68
  br i1 %r69, label %while.body.8, label %while.end.9

while.body.8:
  %r70 = load ptr, ptr %r65
  %r71 = load i32, ptr %r70
  store i32 %r71, ptr %r72
  %r73 = load i32, ptr %r72
  %r74 = sitofp i32 %r73 to double
  store double %r74, ptr %r75
  %r76 = load double, ptr %r75
  %r77 = load double, ptr %r63
  %r78 = fmul double %r76, %r77
  %r79 = load double, ptr %r1
  %r80 = fmul double %r79, 0x3FDCCCCCCCCCCCCD
  %r81 = fadd double %r78, %r80
  store double %r81, ptr %r82
  %r83 = load double, ptr %r75
  %r84 = fmul double %r83, 0x4008000000000000
  %r85 = load double, ptr %r1
  %r86 = fmul double %r85, 0x3FFCCCCCCCCCCCCD
  %r87 = fsub double %r84, %r86
  %r88 = call double @std.math.sin(double %r87, ptr null)
  %r89 = fmul double 0x3FC999999999999A, %r88
  %r90 = fadd double 0x3FF0000000000000, %r89
  store double %r90, ptr %r91
  %r92 = load double, ptr %r6
  %r93 = load double, ptr %r82
  %r94 = call double @std.math.cos(double %r93, ptr null)
  %r95 = load double, ptr %r19
  %r96 = fmul double %r94, %r95
  %r97 = load double, ptr %r91
  %r98 = fmul double %r96, %r97
  %r99 = fadd double %r92, %r98
  store double %r99, ptr %r100
  %r101 = load double, ptr %r9
  %r102 = load double, ptr %r82
  %r103 = call double @std.math.sin(double %r102, ptr null)
  %r104 = load double, ptr %r19
  %r105 = fmul double %r103, %r104
  %r106 = load double, ptr %r91
  %r107 = fmul double %r105, %r106
  %r108 = fadd double %r101, %r107
  store double %r108, ptr %r109
  %r110 = load double, ptr %r75
  %r111 = fadd double %r110, 0x401C000000000000
  %r112 = load double, ptr %r63
  %r113 = fmul double %r111, %r112
  %r114 = load double, ptr %r1
  %r115 = fmul double %r114, 0x3FD6666666666666
  %r116 = fsub double %r113, %r115
  store double %r116, ptr %r117
  %r118 = load double, ptr %r75
  %r119 = fmul double %r118, 0x4000000000000000
  %r120 = load double, ptr %r1
  %r121 = fmul double %r120, 0x3FF6666666666666
  %r122 = fadd double %r119, %r121
  %r123 = call double @std.math.cos(double %r122, ptr null)
  %r124 = fmul double 0x3FC47AE147AE147B, %r123
  %r125 = fadd double 0x3FF0000000000000, %r124
  store double %r125, ptr %r126
  %r127 = load double, ptr %r6
  %r128 = load double, ptr %r117
  %r129 = call double @std.math.cos(double %r128, ptr null)
  %r130 = load double, ptr %r19
  %r131 = fmul double %r129, %r130
  %r132 = fmul double %r131, 0x3FE70A3D70A3D70A
  %r133 = load double, ptr %r126
  %r134 = fmul double %r132, %r133
  %r135 = fadd double %r127, %r134
  store double %r135, ptr %r136
  %r137 = load double, ptr %r9
  %r138 = load double, ptr %r117
  %r139 = call double @std.math.sin(double %r138, ptr null)
  %r140 = load double, ptr %r19
  %r141 = fmul double %r139, %r140
  %r142 = fmul double %r141, 0x3FE70A3D70A3D70A
  %r143 = load double, ptr %r126
  %r144 = fmul double %r142, %r143
  %r145 = fadd double %r137, %r144
  store double %r145, ptr %r146
  %r147 = load i32, ptr %r72
  %r148 = icmp eq i32 4, 0
  br i1 %r148, label %rem.zero.10, label %rem.nonzero.11

while.end.9:
  %r180 = load double, ptr %r6
  %r181 = load double, ptr %r9
  %r182 = load double, ptr %r1
  %r183 = fmul double %r182, 0x4000000000000000
  %r184 = call double @std.math.sin(double %r183, ptr null)
  %r185 = fmul double 0x4000000000000000, %r184
  %r186 = fadd double 0x401E000000000000, %r185
  call void @gs_canvas_circle(double %r180, double %r181, double %r186, i32 201, i32 61, i32 38, double 0x3FED70A3D70A3D71)
  %r187 = load double, ptr %r6
  %r188 = load double, ptr %r9
  %r189 = load double, ptr %r1
  %r190 = fmul double %r189, 0x3FF999999999999A
  %r191 = call double @std.math.cos(double %r190, ptr null)
  %r192 = fmul double 0x400C000000000000, %r191
  %r193 = fadd double 0x4031000000000000, %r192
  call void @gs_canvas_ring(double %r187, double %r188, double %r193, double 0x3FF3333333333333, i32 23, i32 22, i32 21, double 0x3FD3333333333333)
  ret void

rem.zero.10:
  call void @gs_div_zero_fail()
  unreachable

rem.nonzero.11:
  %r149 = icmp eq i32 %r147, -2147483648
  %r150 = icmp eq i32 4, -1
  %r151 = and i1 %r149, %r150
  br i1 %r151, label %rem.ov.12, label %rem.normal.13

rem.ov.12:
  br label %rem.done.14

rem.normal.13:
  %r152 = srem i32 %r147, 4
  br label %rem.done.14

rem.done.14:
  %r153 = phi i32 [ 0, %rem.ov.12 ], [ %r152, %rem.normal.13 ]
  %r154 = icmp eq i32 %r153, 0
  store i1 %r154, ptr %r155
  %r156 = load i1, ptr %r155
  br i1 %r156, label %if.then.15, label %if.else.16

if.then.15:
  %r157 = load double, ptr %r100
  %r158 = load double, ptr %r109
  %r159 = load double, ptr %r136
  %r160 = load double, ptr %r146
  call void @gs_canvas_line(double %r157, double %r158, double %r159, double %r160, double 0x3FF4CCCCCCCCCCCD, i32 201, i32 61, i32 38, double 0x3FE199999999999A)
  %r161 = load double, ptr %r100
  %r162 = load double, ptr %r109
  %r163 = load double, ptr %r1
  %r164 = fmul double %r163, 0x4004000000000000
  %r165 = load double, ptr %r75
  %r166 = fadd double %r164, %r165
  %r167 = call double @std.math.sin(double %r166, ptr null)
  %r168 = fmul double 0x3FF999999999999A, %r167
  %r169 = fadd double 0x4012666666666666, %r168
  call void @gs_canvas_circle(double %r161, double %r162, double %r169, i32 201, i32 61, i32 38, double 0x3FED70A3D70A3D71)
  br label %if.cont.17

if.else.16:
  %r170 = load double, ptr %r100
  %r171 = load double, ptr %r109
  %r172 = load double, ptr %r136
  %r173 = load double, ptr %r146
  call void @gs_canvas_line(double %r170, double %r171, double %r172, double %r173, double 0x3FEB333333333333, i32 23, i32 22, i32 21, double 0x3FC47AE147AE147B)
  %r174 = load double, ptr %r100
  %r175 = load double, ptr %r109
  call void @gs_canvas_circle(double %r174, double %r175, double 0x4004000000000000, i32 23, i32 22, i32 21, double 0x3FE6666666666666)
  br label %if.cont.17

if.cont.17:
  %r176 = phi i8 [ 0, %if.then.15 ], [ 0, %if.else.16 ]
  %r177 = load ptr, ptr %r65
  %r178 = load i32, ptr %r72
  %r179 = add i32 %r178, 1
  store i32 %r179, ptr %r177
  br label %while.cond.7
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

define void @gs_frame(double %carg0, double %carg1, double %carg2) nounwind "wasm-export-name"="gs_frame" {
entry:
  call void @__gs_fn_gs_frame(double %carg0, double %carg1, double %carg2, ptr null)
  ret void
}


