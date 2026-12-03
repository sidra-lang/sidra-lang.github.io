; ModuleID = 'sidra_module'
source_filename = "sidra_module"

@__sdr_argc = internal global i32 0
@__sdr_argv = internal global ptr null
@__sdr_gc_stw_requested = external global i32
@__sdr_tls_thread = external thread_local global ptr
declare i64 @llvm.cttz.i64(i64, i1 immarg) nounwind willreturn memory(none)
define internal noalias nonnull ptr @__sdr_tlab_alloc_atomic(i64 %totalBytes, i64 %hdrConst, i64 %byteSz) nounwind {
entry:
  %sres = tail call ptr @gc_alloc_atomic_uninit(i64 %byteSz)
  ret ptr %sres
}
define internal noalias nonnull ptr @__sdr_tlab_alloc_masked(i64 %totalBytes, i64 %hdrConst, i64 %byteSz, i64 %ptrMask) nounwind {
entry:
  %self = load ptr, ptr @__sdr_tls_thread, align 8
  %has_thr = icmp ne ptr %self, null
  br i1 %has_thr, label %thr, label %slow
thr:
  %nurs = load ptr, ptr %self, align 8
  %has_nurs = icmp ne ptr %nurs, null
  br i1 %has_nurs, label %nurs_ok, label %slow
nurs_ok:
  %cur = load ptr, ptr %nurs, align 8
  %end_p = getelementptr inbounds i8, ptr %nurs, i64 8
  %end = load ptr, ptr %end_p, align 8
  %next = getelementptr inbounds i8, ptr %cur, i64 %totalBytes
  %fits = icmp ule ptr %next, %end
  br i1 %fits, label %fast, label %slow
fast:
  store ptr %next, ptr %nurs, align 8
  %cur_i = ptrtoint ptr %cur to i64
  %off = and i64 %cur_i, 262143
  %slot = lshr i64 %off, 3
  %widx = lshr i64 %slot, 6
  %bpos = and i64 %slot, 63
  %bit = shl i64 1, %bpos
  %bmap_base = getelementptr inbounds i8, ptr %nurs, i64 24
  %bmap_p = getelementptr inbounds i64, ptr %bmap_base, i64 %widx
  %old_w = load i64, ptr %bmap_p, align 8
  %new_w = or i64 %old_w, %bit
  store i64 %new_w, ptr %bmap_p, align 8
  store i64 %hdrConst, ptr %cur, align 8
  %res = getelementptr inbounds i8, ptr %cur, i64 8
  %m0 = icmp ne i64 %ptrMask, 0
  br i1 %m0, label %zloop, label %zdone
zloop:
  %m = phi i64 [ %ptrMask, %fast ], [ %mnext, %zloop ]
  %tz = call i64 @llvm.cttz.i64(i64 %m, i1 true)
  %zp = getelementptr inbounds i64, ptr %res, i64 %tz
  store i64 0, ptr %zp, align 8
  %m1 = sub i64 %m, 1
  %mnext = and i64 %m, %m1
  %more = icmp ne i64 %mnext, 0
  br i1 %more, label %zloop, label %zdone
zdone:
  ret ptr %res
slow:
  %sres = tail call ptr @gc_alloc_masked(i64 %byteSz, i64 %ptrMask) cold
  ret ptr %sres
}

declare void @gc_init_with_stack(i64, ptr) nounwind
declare void @gc_register_root(ptr) nounwind
declare i64 @gc_handle_new(ptr) nounwind
declare ptr @gc_handle_get(i64) nounwind
declare ptr @gc_handle_try_get(i64) nounwind
declare i32 @gc_handle_is_valid(i64) nounwind
declare void @gc_handle_free(i64) nounwind
declare void @gc_trim() nounwind
declare void @gc_set_thresholds(i64, i64) nounwind
declare i64 @gc_heap_live_bytes() nounwind
declare noalias nonnull ptr @gc_alloc(i64) nounwind
declare noalias nonnull ptr @gc_alloc_atomic(i64) nounwind
declare noalias nonnull ptr @gc_alloc_atomic_uninit(i64) nounwind
declare i32 @sdr_str_cmp(ptr, ptr) nounwind willreturn memory(argmem: read)
declare i32 @sdr_str_cmp_len(ptr, ptr) nounwind willreturn memory(argmem: read)
declare void @sdr_match_fail() cold noreturn nounwind
declare void @sdr_bounds_fail64(i64, i64) cold noreturn nounwind
declare void @sdr_div_zero_fail() cold noreturn nounwind
declare void @sdr_contract_fail(ptr) cold noreturn nounwind
declare void @sdr_contract_fail_len(ptr) cold noreturn nounwind
declare void @sdr_panic(ptr) cold noreturn nounwind
declare void @sdr_panic_len(ptr) cold noreturn nounwind
declare void @sdr_main_report_err(ptr) nounwind
declare void @sdr_main_report_err_len(ptr) nounwind
declare void @sdr_bench_black_box_mem(ptr) nounwind
declare void @sdr_bench_black_box_void() nounwind
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly, ptr noalias readonly, i64, i1 immarg) nounwind
declare void @llvm.assume(i1) nounwind
declare void @llvm.memmove.p0.p0.i64(ptr writeonly, ptr readonly, i64, i1 immarg) nounwind
declare void @llvm.memset.p0.i64(ptr writeonly, i8, i64, i1 immarg) nounwind
declare i64 @llvm.ctpop.i64(i64) nounwind willreturn memory(none)
declare ptr @llvm.stacksave.p0() nounwind
declare void @llvm.stackrestore.p0(ptr) nounwind
declare double @tanh(double) nounwind willreturn memory(none)
declare float @tanhf(float) nounwind willreturn memory(none)
declare double @acos(double) nounwind willreturn memory(none)
declare float @acosf(float) nounwind willreturn memory(none)
declare double @atan2(double, double) nounwind willreturn memory(none)
declare float @atan2f(float, float) nounwind willreturn memory(none)
declare ptr @gc_foreign_ptr_new(ptr, ptr, i64) nounwind
declare ptr @gc_foreign_ptr_alloc(i64) nounwind
declare ptr @gc_foreign_ptr_get(ptr) nounwind
declare i64 @gc_external_live_bytes() nounwind
declare noalias ptr @sdr_scoped_alloc(i64) nounwind
declare noalias ptr @sdr_scoped_ptr_alloc(i64, i64, ptr, i64) nounwind
declare void @sdr_scoped_free(ptr) nounwind
declare void @sdr_conc_par_tabulate64(ptr, i64, ptr, ptr)
declare void @printLn(ptr, ptr) nounwind
declare void @sdr_print_ln(ptr, ptr) nounwind
declare void @putNumber(i64, ptr) nounwind
declare void @putFloat(double, ptr) nounwind
declare void @putF32(float, ptr) nounwind
declare void @putChar(i8, ptr) nounwind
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
declare void @sdr_sys_normalize_args(ptr, ptr) nounwind
declare void @gc_enable_generational() nounwind
declare void @gc_run_globals_init_once(ptr, ptr) nounwind
declare i64 @gc_host_enter(ptr) nounwind
declare void @gc_host_leave(i64) nounwind
declare noalias nonnull ptr @gc_alloc_masked(i64, i64) nounwind
declare noalias nonnull ptr @gc_alloc_typed(i64, ptr) nounwind
declare noalias nonnull ptr @gc_alloc_typed_array(i64, ptr) nounwind
declare void @gc_write_barrier(ptr) cold nounwind
declare void @gc_write_barrier_slot(ptr, ptr, i64) cold nounwind
declare void @gc_safepoint_slow() cold nounwind
declare void @gc_enter_blocking_capture() nounwind
declare void @gc_leave_blocking() nounwind
declare i64 @strlen(ptr) nounwind willreturn memory(argmem: read)
declare void @sdr_scoped_ptr_free(ptr) nounwind
declare noalias nonnull ptr @sdr_region_alloc(ptr, i64) nounwind
declare void @sdr_region_release(ptr) nounwind
declare void @sdr_region_scanned_enter(ptr) nounwind
declare nonnull ptr @sdr_region_scanned_alloc(ptr, i64) nounwind
declare void @sdr_region_scanned_release(ptr) nounwind
declare ptr @sdr_atomic64_new(i64)
declare i64 @sdr_atomic64_load(ptr)
declare void @sdr_atomic64_store(ptr, i64)
declare i64 @sdr_atomic64_add(ptr, i64)
declare i32 @sdr_atomic64_cas(ptr, i64, i64)
declare ptr @sdr_mvar_new(ptr, i32)
declare ptr @sdr_mvar_take(ptr)
declare void @sdr_mvar_put(ptr, ptr)
declare ptr @sdr_mvar_read(ptr)
declare ptr @sdr_mvar_try_take(ptr)
declare ptr @sdr_chan_new64(i64)
declare i32 @sdr_chan_send(ptr, ptr)
declare ptr @sdr_chan_recv(ptr)
declare ptr @sdr_chan_try_recv(ptr)
declare void @sdr_chan_close(ptr)
declare i32 @sdr_chan_is_closed(ptr)
declare ptr @sdr_task_spawn(ptr, ptr)
declare ptr @sdr_task_await(ptr)
declare i32 @sdr_task_is_ready(ptr)
declare void @sdr_task_wait_any64(ptr, i64, i64)
declare i32 @sdr_conc_num_cpu()
declare void @sdr_conc_sleep_ms64(i64)
declare ptr @sdr_actor_spawn(ptr, ptr)
declare ptr @sdr_actor_call(ptr, ptr, ptr)
declare void @sdr_actor_send(ptr, ptr, ptr)
declare void @sdr_actor_stop(ptr)

declare void @sdr_canvas_circle(double, double, double, i64, i64, i64, double)
declare void @sdr_canvas_clear(i64, i64, i64)
declare void @sdr_canvas_line(double, double, double, double, double, i64, i64, i64, double)
declare void @sdr_canvas_ring(double, double, double, double, i64, i64, i64, double)

@.str.0 = private unnamed_addr constant { i64, [68 x i8] } { i64 67, [68 x i8] c"Canvas Wasm module ready \E2\80\94 rendering 60fps via sdr_frame(t, w, h)\00" }, align 8

define internal void @__sidra_main() noinline nounwind {
entry:
  call void @sdr_print_ln(ptr @.str.0, ptr null)
  ret void
}

define i32 @main(i32 %argc, ptr %argv) nounwind {
entry:
  store i32 %argc, ptr @__sdr_argc
  store ptr %argv, ptr @__sdr_argv
  call void @sdr_sys_normalize_args(ptr @__sdr_argc, ptr @__sdr_argv)
  %anchor = alloca i64, align 8
  store i64 0, ptr %anchor, align 8
  call void @gc_init_with_stack(i64 131072, ptr %anchor)
  call void @gc_enable_generational()
  call void @__sidra_main()
  ret i32 0
}

define internal void @__sdr_fn_sdr_frame(double %arg0, double %arg1, double %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca double
  %r3 = alloca double
  %r8 = alloca double
  %r11 = alloca double
  %r18 = alloca double
  %r21 = alloca double
  %r23 = alloca ptr
  %r32 = alloca double
  %r38 = alloca double
  %r43 = alloca double
  %r52 = alloca double
  %r63 = alloca i64
  %r68 = alloca double
  %r69 = alloca i64
  %r70 = alloca ptr
  %r79 = alloca i64
  %r82 = alloca double
  %r89 = alloca double
  %r95 = alloca double
  %r100 = alloca double
  %r109 = alloca double
  %r118 = alloca double
  %r126 = alloca double
  %r132 = alloca double
  %r137 = alloca double
  %r147 = alloca double
  %r157 = alloca double
  %r166 = alloca i1
  %r178 = alloca double
  %r197 = alloca double
  %r206 = alloca double
  store double %arg0, ptr %r1
  store double %arg1, ptr %r2
  store double %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_clear(i64 250, i64 249, i64 246)
  call void @gc_leave_blocking()
  %r6 = load double, ptr %r2
  %r7 = fmul double %r6, 0x3FE0000000000000
  store double %r7, ptr %r8
  %r9 = load double, ptr %r3
  %r10 = fmul double %r9, 0x3FE0000000000000
  store double %r10, ptr %r11
  %r12 = load double, ptr %r2
  %r13 = load double, ptr %r3
  %r14 = fcmp olt double %r12, %r13
  br i1 %r14, label %if.then.3, label %if.else.4

if.then.3:
  %r15 = load double, ptr %r2
  br label %if.cont.5

if.else.4:
  %r16 = load double, ptr %r3
  br label %if.cont.5

if.cont.5:
  %r17 = phi double [ %r15, %if.then.3 ], [ %r16, %if.else.4 ]
  store double %r17, ptr %r18
  %r19 = load double, ptr %r18
  %r20 = fmul double %r19, 0x3FD3D70A3D70A3D7
  store double %r20, ptr %r21
  %r22 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r22
  store ptr %r22, ptr %r23
  br label %while.cond.6

while.cond.6:
  %r24 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r25 = icmp ne i32 %r24, 0
  br i1 %r25, label %gc.sp.slow.9, label %gc.sp.cont.10

while.body.7:
  %r29 = load ptr, ptr %r23
  %r30 = load i64, ptr %r29
  %r31 = sitofp i64 %r30 to double
  store double %r31, ptr %r32
  %r33 = load double, ptr %r1
  %r34 = fmul double %r33, 0x3FF199999999999A
  %r35 = load double, ptr %r32
  %r36 = fmul double %r35, 0x3FE6666666666666
  %r37 = fsub double %r34, %r36
  store double %r37, ptr %r38
  %r39 = load double, ptr %r38
  %r40 = call double @llvm.sin.f64(double %r39)
  %r41 = fmul double 0x3FE0000000000000, %r40
  %r42 = fadd double 0x3FE0000000000000, %r41
  store double %r42, ptr %r43
  %r44 = load double, ptr %r21
  %r45 = load double, ptr %r32
  %r46 = fmul double %r45, 0x3FCC28F5C28F5C29
  %r47 = fadd double 0x3FDAE147AE147AE1, %r46
  %r48 = fmul double %r44, %r47
  %r49 = load double, ptr %r43
  %r50 = fmul double %r49, 0x4014000000000000
  %r51 = fadd double %r48, %r50
  store double %r51, ptr %r52
  %r53 = load double, ptr %r8
  %r54 = load double, ptr %r11
  %r55 = load double, ptr %r52
  %r56 = load double, ptr %r43
  %r57 = fmul double %r56, 0x3FA999999999999A
  %r58 = fadd double 0x3FB47AE147AE147B, %r57
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_ring(double %r53, double %r54, double %r55, double 0x3FF0000000000000, i64 23, i64 22, i64 21, double %r58)
  call void @gc_leave_blocking()
  %r59 = load ptr, ptr %r23
  %r60 = load ptr, ptr %r23
  %r61 = load i64, ptr %r60
  %r62 = add i64 %r61, 1
  store i64 %r62, ptr %r59
  br label %while.cond.6

while.end.8:
  store i64 28, ptr %r63
  %r64 = fmul double 0x4000000000000000, 0x400921FB54442D18
  %r65 = load i64, ptr %r63
  %r66 = sitofp i64 %r65 to double
  %r67 = fdiv double %r64, %r66
  store double %r67, ptr %r68
  store i64 0, ptr %r69
  store ptr %r69, ptr %r70
  br label %while.cond.11

gc.sp.slow.9:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.10

gc.sp.cont.10:
  %r26 = load ptr, ptr %r23
  %r27 = load i64, ptr %r26
  %r28 = icmp slt i64 %r27, 5
  br i1 %r28, label %while.body.7, label %while.end.8

while.cond.11:
  %r71 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r72 = icmp ne i32 %r71, 0
  br i1 %r72, label %gc.sp.slow.14, label %gc.sp.cont.15

while.body.12:
  %r77 = load ptr, ptr %r70
  %r78 = load i64, ptr %r77
  store i64 %r78, ptr %r79
  %r80 = load i64, ptr %r79
  %r81 = sitofp i64 %r80 to double
  store double %r81, ptr %r82
  %r83 = load double, ptr %r82
  %r84 = load double, ptr %r68
  %r85 = fmul double %r83, %r84
  %r86 = load double, ptr %r1
  %r87 = fmul double %r86, 0x3FDCCCCCCCCCCCCD
  %r88 = fadd double %r85, %r87
  store double %r88, ptr %r89
  %r90 = load double, ptr %r82
  %r91 = fmul double %r90, 0x4008000000000000
  %r92 = load double, ptr %r1
  %r93 = fmul double %r92, 0x3FFCCCCCCCCCCCCD
  %r94 = fsub double %r91, %r93
  store double %r94, ptr %r95
  %r96 = load double, ptr %r95
  %r97 = call double @llvm.sin.f64(double %r96)
  %r98 = fmul double 0x3FC999999999999A, %r97
  %r99 = fadd double 0x3FF0000000000000, %r98
  store double %r99, ptr %r100
  %r101 = load double, ptr %r8
  %r102 = load double, ptr %r89
  %r103 = call double @llvm.cos.f64(double %r102)
  %r104 = load double, ptr %r21
  %r105 = fmul double %r103, %r104
  %r106 = load double, ptr %r100
  %r107 = fmul double %r105, %r106
  %r108 = fadd double %r101, %r107
  store double %r108, ptr %r109
  %r110 = load double, ptr %r11
  %r111 = load double, ptr %r89
  %r112 = call double @llvm.sin.f64(double %r111)
  %r113 = load double, ptr %r21
  %r114 = fmul double %r112, %r113
  %r115 = load double, ptr %r100
  %r116 = fmul double %r114, %r115
  %r117 = fadd double %r110, %r116
  store double %r117, ptr %r118
  %r119 = load double, ptr %r82
  %r120 = fadd double %r119, 0x401C000000000000
  %r121 = load double, ptr %r68
  %r122 = fmul double %r120, %r121
  %r123 = load double, ptr %r1
  %r124 = fmul double %r123, 0x3FD6666666666666
  %r125 = fsub double %r122, %r124
  store double %r125, ptr %r126
  %r127 = load double, ptr %r82
  %r128 = fmul double %r127, 0x4000000000000000
  %r129 = load double, ptr %r1
  %r130 = fmul double %r129, 0x3FF6666666666666
  %r131 = fadd double %r128, %r130
  store double %r131, ptr %r132
  %r133 = load double, ptr %r132
  %r134 = call double @llvm.cos.f64(double %r133)
  %r135 = fmul double 0x3FC47AE147AE147B, %r134
  %r136 = fadd double 0x3FF0000000000000, %r135
  store double %r136, ptr %r137
  %r138 = load double, ptr %r8
  %r139 = load double, ptr %r126
  %r140 = call double @llvm.cos.f64(double %r139)
  %r141 = load double, ptr %r21
  %r142 = fmul double %r140, %r141
  %r143 = fmul double %r142, 0x3FE70A3D70A3D70A
  %r144 = load double, ptr %r137
  %r145 = fmul double %r143, %r144
  %r146 = fadd double %r138, %r145
  store double %r146, ptr %r147
  %r148 = load double, ptr %r11
  %r149 = load double, ptr %r126
  %r150 = call double @llvm.sin.f64(double %r149)
  %r151 = load double, ptr %r21
  %r152 = fmul double %r150, %r151
  %r153 = fmul double %r152, 0x3FE70A3D70A3D70A
  %r154 = load double, ptr %r137
  %r155 = fmul double %r153, %r154
  %r156 = fadd double %r148, %r155
  store double %r156, ptr %r157
  %r158 = load i64, ptr %r79
  %r159 = icmp eq i64 4, 0
  br i1 %r159, label %rem.zero.16, label %rem.nonzero.17

while.end.13:
  %r193 = load double, ptr %r8
  %r194 = load double, ptr %r11
  %r195 = load double, ptr %r1
  %r196 = fmul double %r195, 0x4000000000000000
  store double %r196, ptr %r197
  %r198 = load double, ptr %r197
  %r199 = call double @llvm.sin.f64(double %r198)
  %r200 = fmul double 0x4000000000000000, %r199
  %r201 = fadd double 0x401E000000000000, %r200
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r193, double %r194, double %r201, i64 201, i64 61, i64 38, double 0x3FED70A3D70A3D71)
  call void @gc_leave_blocking()
  %r202 = load double, ptr %r8
  %r203 = load double, ptr %r11
  %r204 = load double, ptr %r1
  %r205 = fmul double %r204, 0x3FF999999999999A
  store double %r205, ptr %r206
  %r207 = load double, ptr %r206
  %r208 = call double @llvm.cos.f64(double %r207)
  %r209 = fmul double 0x400C000000000000, %r208
  %r210 = fadd double 0x4031000000000000, %r209
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_ring(double %r202, double %r203, double %r210, double 0x3FF3333333333333, i64 23, i64 22, i64 21, double 0x3FD3333333333333)
  call void @gc_leave_blocking()
  ret void

gc.sp.slow.14:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.15

gc.sp.cont.15:
  %r73 = load ptr, ptr %r70
  %r74 = load i64, ptr %r73
  %r75 = load i64, ptr %r63
  %r76 = icmp slt i64 %r74, %r75
  br i1 %r76, label %while.body.12, label %while.end.13

rem.zero.16:
  call void @sdr_div_zero_fail()
  unreachable

rem.nonzero.17:
  %r160 = icmp eq i64 %r158, -9223372036854775808
  %r161 = icmp eq i64 4, -1
  %r162 = and i1 %r160, %r161
  br i1 %r162, label %rem.ov.18, label %rem.normal.19

rem.ov.18:
  br label %rem.done.20

rem.normal.19:
  %r163 = srem i64 %r158, 4
  br label %rem.done.20

rem.done.20:
  %r164 = phi i64 [ 0, %rem.ov.18 ], [ %r163, %rem.normal.19 ]
  %r165 = icmp eq i64 %r164, 0
  store i1 %r165, ptr %r166
  %r167 = load i1, ptr %r166
  br i1 %r167, label %if.then.21, label %if.else.22

if.then.21:
  %r168 = load double, ptr %r109
  %r169 = load double, ptr %r118
  %r170 = load double, ptr %r147
  %r171 = load double, ptr %r157
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_line(double %r168, double %r169, double %r170, double %r171, double 0x3FF4CCCCCCCCCCCD, i64 201, i64 61, i64 38, double 0x3FE199999999999A)
  call void @gc_leave_blocking()
  %r172 = load double, ptr %r109
  %r173 = load double, ptr %r118
  %r174 = load double, ptr %r1
  %r175 = fmul double %r174, 0x4004000000000000
  %r176 = load double, ptr %r82
  %r177 = fadd double %r175, %r176
  store double %r177, ptr %r178
  %r179 = load double, ptr %r178
  %r180 = call double @llvm.sin.f64(double %r179)
  %r181 = fmul double 0x3FF999999999999A, %r180
  %r182 = fadd double 0x4012666666666666, %r181
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r172, double %r173, double %r182, i64 201, i64 61, i64 38, double 0x3FED70A3D70A3D71)
  call void @gc_leave_blocking()
  br label %if.cont.23

if.else.22:
  %r183 = load double, ptr %r109
  %r184 = load double, ptr %r118
  %r185 = load double, ptr %r147
  %r186 = load double, ptr %r157
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_line(double %r183, double %r184, double %r185, double %r186, double 0x3FEB333333333333, i64 23, i64 22, i64 21, double 0x3FC47AE147AE147B)
  call void @gc_leave_blocking()
  %r187 = load double, ptr %r109
  %r188 = load double, ptr %r118
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r187, double %r188, double 0x4004000000000000, i64 23, i64 22, i64 21, double 0x3FE6666666666666)
  call void @gc_leave_blocking()
  br label %if.cont.23

if.cont.23:
  %r189 = phi i8 [ 0, %if.then.21 ], [ 0, %if.else.22 ]
  %r190 = load ptr, ptr %r70
  %r191 = load i64, ptr %r79
  %r192 = add i64 %r191, 1
  store i64 %r192, ptr %r190
  br label %while.cond.11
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

define internal double @std.math.acos(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load double, ptr %r1
  %r3 = call double @acos(double %r2)
  ret double %r3
}

define internal float @std.math.acosF32(float %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  store float %arg0, ptr %r1
  %r2 = load float, ptr %r1
  %r3 = call float @acosf(float %r2)
  ret float %r3
}

define internal double @std.math.atan2(double %arg0, double %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca double
  store double %arg0, ptr %r1
  store double %arg1, ptr %r2
  %r3 = load double, ptr %r1
  %r4 = load double, ptr %r2
  %r5 = call double @atan2(double %r3, double %r4)
  ret double %r5
}

define internal float @std.math.atan2F32(float %arg0, float %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca float
  %r2 = alloca float
  store float %arg0, ptr %r1
  store float %arg1, ptr %r2
  %r3 = load float, ptr %r1
  %r4 = load float, ptr %r2
  %r5 = call float @atan2f(float %r3, float %r4)
  ret float %r5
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

define void @sdr_frame(double %carg0, double %carg1, double %carg2) nounwind {
entry:
  %r1 = alloca i64
  store i64 0, ptr %r1, align 8
  %r2 = call i64 @gc_host_enter(ptr %r1)
  call void @__sdr_fn_sdr_frame(double %carg0, double %carg1, double %carg2, ptr null) noinline
  call void @gc_host_leave(i64 %r2)
  ret void
}


