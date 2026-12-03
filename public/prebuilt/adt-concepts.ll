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

declare i32 @sdr_fmt_f64(double, ptr, i32)
declare double @strtod(ptr, ptr)

@.adt.tag.0 = private unnamed_addr constant { i32 } { i32 0 }, align 4
@.str.0 = private unnamed_addr constant { i64, [42 x i8] } { i64 41, [42 x i8] c"-----------------------------------------\00" }, align 8
@.str.1 = private unnamed_addr constant { i64, [29 x i8] } { i64 28, [29 x i8] c"Total area across 3 shapes: \00" }, align 8
@.str.2 = private unnamed_addr constant { i64, [10 x i8] } { i64 9, [10 x i8] c"Circle(r=\00" }, align 8
@.str.3 = private unnamed_addr constant { i64, [2 x i8] } { i64 1, [2 x i8] c")\00" }, align 8
@.str.4 = private unnamed_addr constant { i64, [6 x i8] } { i64 5, [6 x i8] c"Rect(\00" }, align 8
@.str.5 = private unnamed_addr constant { i64, [4 x i8] } { i64 3, [4 x i8] c" x \00" }, align 8
@.str.6 = private unnamed_addr constant { i64, [12 x i8] } { i64 11, [12 x i8] c"Triangle(b=\00" }, align 8
@.str.7 = private unnamed_addr constant { i64, [5 x i8] } { i64 4, [5 x i8] c", h=\00" }, align 8
@.str.8 = private unnamed_addr constant { i64, [3 x i8] } { i64 2, [3 x i8] c"  \00" }, align 8
@.str.9 = private unnamed_addr constant { i64, [14 x i8] } { i64 13, [14 x i8] c"  ->  area = \00" }, align 8
@.str.10 = private unnamed_addr constant { i64, [30 x i8] } { i64 29, [30 x i8] c"StringBuf index out of bounds\00" }, align 8
@.str.11 = private unnamed_addr constant { i64, [36 x i8] } { i64 35, [36 x i8] c"StringBuf bytes slice out of bounds\00" }, align 8
@.str.12 = private unnamed_addr constant { i64, [21 x i8] } { i64 20, [21 x i8] c"-9223372036854775808\00" }, align 8
@.str.13 = private unnamed_addr constant { i64, [28 x i8] } { i64 27, [28 x i8] c"StringBuf capacity overflow\00" }, align 8
@.str.14 = private unnamed_addr constant { i64, [25 x i8] } { i64 24, [25 x i8] c"Bytes copy out of bounds\00" }, align 8
@.str.15 = private unnamed_addr constant { i64, [26 x i8] } { i64 25, [26 x i8] c"Bytes index out of bounds\00" }, align 8
@.str.16 = private unnamed_addr constant { i64, [22 x i8] } { i64 21, [22 x i8] c"Bytes negative length\00" }, align 8
@.str.17 = private unnamed_addr constant { i64, [26 x i8] } { i64 25, [26 x i8] c"Bytes slice out of bounds\00" }, align 8
@.str.18 = private unnamed_addr constant { i64, [1 x i8] } { i64 0, [1 x i8] c"\00" }, align 8
@.str.19 = private unnamed_addr constant { i64, [5 x i8] } { i64 4, [5 x i8] c"true\00" }, align 8
@.str.20 = private unnamed_addr constant { i64, [6 x i8] } { i64 5, [6 x i8] c"false\00" }, align 8
@.str.21 = private unnamed_addr constant { i64, [2 x i8] } { i64 1, [2 x i8] c"0\00" }, align 8
@.str.22 = private unnamed_addr constant { i64, [3 x i8] } { i64 2, [3 x i8] c"0x\00" }, align 8
@.str.23 = private unnamed_addr constant { i64, [19 x i8] } { i64 18, [19 x i8] c"empty float string\00" }, align 8
@.str.24 = private unnamed_addr constant { i64, [16 x i8] } { i64 15, [16 x i8] c"invalid float: \00" }, align 8
@.str.25 = private unnamed_addr constant { i64, [21 x i8] } { i64 20, [21 x i8] c"empty integer string\00" }, align 8
@.str.26 = private unnamed_addr constant { i64, [18 x i8] } { i64 17, [18 x i8] c"invalid integer: \00" }, align 8
@.str.27 = private unnamed_addr constant { i64, [19 x i8] } { i64 18, [19 x i8] c"integer overflow: \00" }, align 8

define internal void @__sidra_main() noinline nounwind {
entry:
  %r5 = alloca ptr
  %r11 = alloca ptr
  %r17 = alloca ptr
  %r18 = alloca ptr
  %r26 = alloca ptr
  %r34 = alloca ptr
  %r42 = alloca ptr
  %r43 = alloca ptr
  %r47 = alloca ptr
  %r50 = alloca double
  %r1 = call ptr @__sdr_tlab_alloc_atomic(i64 32, i64 25, i64 24)
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %r1, i32 0, i32 0
  store i32 0, ptr %r2
  %r3 = getelementptr inbounds { i32, [2 x i64] }, ptr %r1, i32 0, i32 1
  %r4 = getelementptr inbounds { double }, ptr %r3, i32 0, i32 0
  store double 0x4008000000000000, ptr %r4
  store ptr %r1, ptr %r5
  %r6 = call ptr @__sdr_tlab_alloc_atomic(i64 32, i64 25, i64 24)
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 0
  store i32 1, ptr %r7
  %r8 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 1
  %r9 = getelementptr inbounds { double, double }, ptr %r8, i32 0, i32 0
  store double 0x4012000000000000, ptr %r9
  %r10 = getelementptr inbounds { double, double }, ptr %r8, i32 0, i32 1
  store double 0x4000000000000000, ptr %r10
  store ptr %r6, ptr %r11
  %r12 = call ptr @__sdr_tlab_alloc_atomic(i64 32, i64 25, i64 24)
  %r13 = getelementptr inbounds { i32, [2 x i64] }, ptr %r12, i32 0, i32 0
  store i32 2, ptr %r13
  %r14 = getelementptr inbounds { i32, [2 x i64] }, ptr %r12, i32 0, i32 1
  %r15 = getelementptr inbounds { double, double }, ptr %r14, i32 0, i32 0
  store double 0x4018000000000000, ptr %r15
  %r16 = getelementptr inbounds { double, double }, ptr %r14, i32 0, i32 1
  store double 0x400C000000000000, ptr %r16
  store ptr %r12, ptr %r17
  store ptr @.adt.tag.0, ptr %r18
  %r19 = load ptr, ptr %r17
  %r20 = load ptr, ptr %r18
  %r21 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r22 = getelementptr inbounds { i32, [2 x i64] }, ptr %r21, i32 0, i32 0
  store i32 1, ptr %r22
  %r23 = getelementptr inbounds { i32, [2 x i64] }, ptr %r21, i32 0, i32 1
  %r24 = getelementptr inbounds { ptr, ptr }, ptr %r23, i32 0, i32 0
  store ptr %r19, ptr %r24
  %r25 = getelementptr inbounds { ptr, ptr }, ptr %r23, i32 0, i32 1
  store ptr %r20, ptr %r25
  store ptr %r21, ptr %r26
  %r27 = load ptr, ptr %r11
  %r28 = load ptr, ptr %r26
  %r29 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r30 = getelementptr inbounds { i32, [2 x i64] }, ptr %r29, i32 0, i32 0
  store i32 1, ptr %r30
  %r31 = getelementptr inbounds { i32, [2 x i64] }, ptr %r29, i32 0, i32 1
  %r32 = getelementptr inbounds { ptr, ptr }, ptr %r31, i32 0, i32 0
  store ptr %r27, ptr %r32
  %r33 = getelementptr inbounds { ptr, ptr }, ptr %r31, i32 0, i32 1
  store ptr %r28, ptr %r33
  store ptr %r29, ptr %r34
  %r35 = load ptr, ptr %r5
  %r36 = load ptr, ptr %r34
  %r37 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r38 = getelementptr inbounds { i32, [2 x i64] }, ptr %r37, i32 0, i32 0
  store i32 1, ptr %r38
  %r39 = getelementptr inbounds { i32, [2 x i64] }, ptr %r37, i32 0, i32 1
  %r40 = getelementptr inbounds { ptr, ptr }, ptr %r39, i32 0, i32 0
  store ptr %r35, ptr %r40
  %r41 = getelementptr inbounds { ptr, ptr }, ptr %r39, i32 0, i32 1
  store ptr %r36, ptr %r41
  store ptr %r37, ptr %r42
  store ptr @.adt.tag.0, ptr %r43
  %r44 = load ptr, ptr %r42
  %r45 = load ptr, ptr %r43
  %r46 = call ptr @"std.list.mapLoop_Shape_Int$spec$21"(ptr %r44, ptr %r45, ptr null)
  store ptr %r46, ptr %r47
  %r48 = load ptr, ptr %r42
  %r49 = call double @"std.list.listFold_Shape_Float$spec$36"(ptr %r48, double 0x0000000000000000, ptr null)
  store double %r49, ptr %r50
  call void @sdr_print_ln(ptr @.str.0, ptr null)
  %r51 = load double, ptr %r50
  %r52 = call ptr @std.str.floatToStr(double %r51, ptr null)
  %r53 = load i64, ptr @.str.1
  %r54 = load i64, ptr %r52
  %r55 = add i64 %r53, %r54
  %r56 = add i64 %r55, 9
  %r57 = call ptr @gc_alloc_atomic_uninit(i64 %r56)
  store i64 %r55, ptr %r57
  %r58 = getelementptr i8, ptr %r57, i64 8
  %r59 = getelementptr i8, ptr @.str.1, i64 8
  %r60 = getelementptr i8, ptr %r52, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r58, ptr %r59, i64 %r53, i1 false)
  %r61 = getelementptr i8, ptr %r58, i64 %r53
  call void @llvm.memcpy.p0.p0.i64(ptr %r61, ptr %r60, i64 %r54, i1 false)
  %r62 = getelementptr i8, ptr %r58, i64 %r55
  store i8 0, ptr %r62
  call void @sdr_print_ln(ptr %r57, ptr null)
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

define internal ptr @__inst_Describe_Shape_describe(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r10 = alloca double
  %r36 = alloca double
  %r39 = alloca double
  %r87 = alloca double
  %r90 = alloca double
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 0
  %r6 = load i32, ptr %r5
  switch i32 %r6, label %sw.fail.7 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 i32 2, label %sw.arm.6 ]

sw.cont.3:
  %r135 = phi ptr [ %r27, %sw.arm.4 ], [ %r78, %sw.arm.5 ], [ %r129, %sw.arm.6 ]
  ret ptr %r135

sw.arm.4:
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r8 = getelementptr inbounds { double }, ptr %r7, i32 0, i32 0
  %r9 = load double, ptr %r8
  store double %r9, ptr %r10
  %r11 = load double, ptr %r10
  %r12 = call ptr @std.str.floatToStr(double %r11, ptr null)
  %r13 = load i64, ptr @.str.2
  %r14 = load i64, ptr %r12
  %r15 = add i64 %r13, %r14
  %r16 = add i64 %r15, 9
  %r17 = call ptr @gc_alloc_atomic_uninit(i64 %r16)
  store i64 %r15, ptr %r17
  %r18 = getelementptr i8, ptr %r17, i64 8
  %r19 = getelementptr i8, ptr @.str.2, i64 8
  %r20 = getelementptr i8, ptr %r12, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r18, ptr %r19, i64 %r13, i1 false)
  %r21 = getelementptr i8, ptr %r18, i64 %r13
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr %r20, i64 %r14, i1 false)
  %r22 = getelementptr i8, ptr %r18, i64 %r15
  store i8 0, ptr %r22
  %r23 = load i64, ptr %r17
  %r24 = load i64, ptr @.str.3
  %r25 = add i64 %r23, %r24
  %r26 = add i64 %r25, 9
  %r27 = call ptr @gc_alloc_atomic_uninit(i64 %r26)
  store i64 %r25, ptr %r27
  %r28 = getelementptr i8, ptr %r27, i64 8
  %r29 = getelementptr i8, ptr %r17, i64 8
  %r30 = getelementptr i8, ptr @.str.3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r28, ptr %r29, i64 %r23, i1 false)
  %r31 = getelementptr i8, ptr %r28, i64 %r23
  call void @llvm.memcpy.p0.p0.i64(ptr %r31, ptr %r30, i64 %r24, i1 false)
  %r32 = getelementptr i8, ptr %r28, i64 %r25
  store i8 0, ptr %r32
  br label %sw.cont.3

sw.arm.5:
  %r33 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r34 = getelementptr inbounds { double, double }, ptr %r33, i32 0, i32 0
  %r35 = load double, ptr %r34
  store double %r35, ptr %r36
  %r37 = getelementptr inbounds { double, double }, ptr %r33, i32 0, i32 1
  %r38 = load double, ptr %r37
  store double %r38, ptr %r39
  %r40 = load double, ptr %r36
  %r41 = call ptr @std.str.floatToStr(double %r40, ptr null)
  %r42 = load i64, ptr @.str.4
  %r43 = load i64, ptr %r41
  %r44 = add i64 %r42, %r43
  %r45 = add i64 %r44, 9
  %r46 = call ptr @gc_alloc_atomic_uninit(i64 %r45)
  store i64 %r44, ptr %r46
  %r47 = getelementptr i8, ptr %r46, i64 8
  %r48 = getelementptr i8, ptr @.str.4, i64 8
  %r49 = getelementptr i8, ptr %r41, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r47, ptr %r48, i64 %r42, i1 false)
  %r50 = getelementptr i8, ptr %r47, i64 %r42
  call void @llvm.memcpy.p0.p0.i64(ptr %r50, ptr %r49, i64 %r43, i1 false)
  %r51 = getelementptr i8, ptr %r47, i64 %r44
  store i8 0, ptr %r51
  %r52 = load i64, ptr %r46
  %r53 = load i64, ptr @.str.5
  %r54 = add i64 %r52, %r53
  %r55 = add i64 %r54, 9
  %r56 = call ptr @gc_alloc_atomic_uninit(i64 %r55)
  store i64 %r54, ptr %r56
  %r57 = getelementptr i8, ptr %r56, i64 8
  %r58 = getelementptr i8, ptr %r46, i64 8
  %r59 = getelementptr i8, ptr @.str.5, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r57, ptr %r58, i64 %r52, i1 false)
  %r60 = getelementptr i8, ptr %r57, i64 %r52
  call void @llvm.memcpy.p0.p0.i64(ptr %r60, ptr %r59, i64 %r53, i1 false)
  %r61 = getelementptr i8, ptr %r57, i64 %r54
  store i8 0, ptr %r61
  %r62 = load double, ptr %r39
  %r63 = call ptr @std.str.floatToStr(double %r62, ptr null)
  %r64 = load i64, ptr %r56
  %r65 = load i64, ptr %r63
  %r66 = add i64 %r64, %r65
  %r67 = add i64 %r66, 9
  %r68 = call ptr @gc_alloc_atomic_uninit(i64 %r67)
  store i64 %r66, ptr %r68
  %r69 = getelementptr i8, ptr %r68, i64 8
  %r70 = getelementptr i8, ptr %r56, i64 8
  %r71 = getelementptr i8, ptr %r63, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r69, ptr %r70, i64 %r64, i1 false)
  %r72 = getelementptr i8, ptr %r69, i64 %r64
  call void @llvm.memcpy.p0.p0.i64(ptr %r72, ptr %r71, i64 %r65, i1 false)
  %r73 = getelementptr i8, ptr %r69, i64 %r66
  store i8 0, ptr %r73
  %r74 = load i64, ptr %r68
  %r75 = load i64, ptr @.str.3
  %r76 = add i64 %r74, %r75
  %r77 = add i64 %r76, 9
  %r78 = call ptr @gc_alloc_atomic_uninit(i64 %r77)
  store i64 %r76, ptr %r78
  %r79 = getelementptr i8, ptr %r78, i64 8
  %r80 = getelementptr i8, ptr %r68, i64 8
  %r81 = getelementptr i8, ptr @.str.3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r79, ptr %r80, i64 %r74, i1 false)
  %r82 = getelementptr i8, ptr %r79, i64 %r74
  call void @llvm.memcpy.p0.p0.i64(ptr %r82, ptr %r81, i64 %r75, i1 false)
  %r83 = getelementptr i8, ptr %r79, i64 %r76
  store i8 0, ptr %r83
  br label %sw.cont.3

sw.arm.6:
  %r84 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r85 = getelementptr inbounds { double, double }, ptr %r84, i32 0, i32 0
  %r86 = load double, ptr %r85
  store double %r86, ptr %r87
  %r88 = getelementptr inbounds { double, double }, ptr %r84, i32 0, i32 1
  %r89 = load double, ptr %r88
  store double %r89, ptr %r90
  %r91 = load double, ptr %r87
  %r92 = call ptr @std.str.floatToStr(double %r91, ptr null)
  %r93 = load i64, ptr @.str.6
  %r94 = load i64, ptr %r92
  %r95 = add i64 %r93, %r94
  %r96 = add i64 %r95, 9
  %r97 = call ptr @gc_alloc_atomic_uninit(i64 %r96)
  store i64 %r95, ptr %r97
  %r98 = getelementptr i8, ptr %r97, i64 8
  %r99 = getelementptr i8, ptr @.str.6, i64 8
  %r100 = getelementptr i8, ptr %r92, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r98, ptr %r99, i64 %r93, i1 false)
  %r101 = getelementptr i8, ptr %r98, i64 %r93
  call void @llvm.memcpy.p0.p0.i64(ptr %r101, ptr %r100, i64 %r94, i1 false)
  %r102 = getelementptr i8, ptr %r98, i64 %r95
  store i8 0, ptr %r102
  %r103 = load i64, ptr %r97
  %r104 = load i64, ptr @.str.7
  %r105 = add i64 %r103, %r104
  %r106 = add i64 %r105, 9
  %r107 = call ptr @gc_alloc_atomic_uninit(i64 %r106)
  store i64 %r105, ptr %r107
  %r108 = getelementptr i8, ptr %r107, i64 8
  %r109 = getelementptr i8, ptr %r97, i64 8
  %r110 = getelementptr i8, ptr @.str.7, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r108, ptr %r109, i64 %r103, i1 false)
  %r111 = getelementptr i8, ptr %r108, i64 %r103
  call void @llvm.memcpy.p0.p0.i64(ptr %r111, ptr %r110, i64 %r104, i1 false)
  %r112 = getelementptr i8, ptr %r108, i64 %r105
  store i8 0, ptr %r112
  %r113 = load double, ptr %r90
  %r114 = call ptr @std.str.floatToStr(double %r113, ptr null)
  %r115 = load i64, ptr %r107
  %r116 = load i64, ptr %r114
  %r117 = add i64 %r115, %r116
  %r118 = add i64 %r117, 9
  %r119 = call ptr @gc_alloc_atomic_uninit(i64 %r118)
  store i64 %r117, ptr %r119
  %r120 = getelementptr i8, ptr %r119, i64 8
  %r121 = getelementptr i8, ptr %r107, i64 8
  %r122 = getelementptr i8, ptr %r114, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r120, ptr %r121, i64 %r115, i1 false)
  %r123 = getelementptr i8, ptr %r120, i64 %r115
  call void @llvm.memcpy.p0.p0.i64(ptr %r123, ptr %r122, i64 %r116, i1 false)
  %r124 = getelementptr i8, ptr %r120, i64 %r117
  store i8 0, ptr %r124
  %r125 = load i64, ptr %r119
  %r126 = load i64, ptr @.str.3
  %r127 = add i64 %r125, %r126
  %r128 = add i64 %r127, 9
  %r129 = call ptr @gc_alloc_atomic_uninit(i64 %r128)
  store i64 %r127, ptr %r129
  %r130 = getelementptr i8, ptr %r129, i64 8
  %r131 = getelementptr i8, ptr %r119, i64 8
  %r132 = getelementptr i8, ptr @.str.3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r130, ptr %r131, i64 %r125, i1 false)
  %r133 = getelementptr i8, ptr %r130, i64 %r125
  call void @llvm.memcpy.p0.p0.i64(ptr %r133, ptr %r132, i64 %r126, i1 false)
  %r134 = getelementptr i8, ptr %r130, i64 %r127
  store i8 0, ptr %r134
  br label %sw.cont.3

sw.fail.7:
  call void @sdr_match_fail()
  unreachable
}

define internal double @area(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r8 = alloca double
  %r16 = alloca double
  %r19 = alloca double
  %r26 = alloca double
  %r29 = alloca double
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 0
  %r4 = load i32, ptr %r3
  switch i32 %r4, label %sw.fail.5 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 i32 2, label %sw.arm.4 ]

sw.cont.1:
  %r34 = phi double [ %r12, %sw.arm.2 ], [ %r22, %sw.arm.3 ], [ %r33, %sw.arm.4 ]
  ret double %r34

sw.arm.2:
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r6 = getelementptr inbounds { double }, ptr %r5, i32 0, i32 0
  %r7 = load double, ptr %r6
  store double %r7, ptr %r8
  %r9 = load double, ptr %r8
  %r10 = fmul double 0x400921FB54442D18, %r9
  %r11 = load double, ptr %r8
  %r12 = fmul double %r10, %r11
  br label %sw.cont.1

sw.arm.3:
  %r13 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r14 = getelementptr inbounds { double, double }, ptr %r13, i32 0, i32 0
  %r15 = load double, ptr %r14
  store double %r15, ptr %r16
  %r17 = getelementptr inbounds { double, double }, ptr %r13, i32 0, i32 1
  %r18 = load double, ptr %r17
  store double %r18, ptr %r19
  %r20 = load double, ptr %r16
  %r21 = load double, ptr %r19
  %r22 = fmul double %r20, %r21
  br label %sw.cont.1

sw.arm.4:
  %r23 = getelementptr inbounds { i32, [2 x i64] }, ptr %r2, i32 0, i32 1
  %r24 = getelementptr inbounds { double, double }, ptr %r23, i32 0, i32 0
  %r25 = load double, ptr %r24
  store double %r25, ptr %r26
  %r27 = getelementptr inbounds { double, double }, ptr %r23, i32 0, i32 1
  %r28 = load double, ptr %r27
  store double %r28, ptr %r29
  %r30 = load double, ptr %r26
  %r31 = fmul double 0x3FE0000000000000, %r30
  %r32 = load double, ptr %r29
  %r33 = fmul double %r31, %r32
  br label %sw.cont.1

sw.fail.5:
  call void @sdr_match_fail()
  unreachable
}

define internal i64 @main.inner.closure..tmp12(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r32 = alloca double
  %r40 = alloca double
  %r43 = alloca double
  %r50 = alloca double
  %r53 = alloca double
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @__inst_Describe_Shape_describe(ptr %r4, ptr null)
  %r6 = load i64, ptr @.str.8
  %r7 = load i64, ptr %r5
  %r8 = add i64 %r6, %r7
  %r9 = add i64 %r8, 9
  %r10 = call ptr @gc_alloc_atomic_uninit(i64 %r9)
  store i64 %r8, ptr %r10
  %r11 = getelementptr i8, ptr %r10, i64 8
  %r12 = getelementptr i8, ptr @.str.8, i64 8
  %r13 = getelementptr i8, ptr %r5, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r11, ptr %r12, i64 %r6, i1 false)
  %r14 = getelementptr i8, ptr %r11, i64 %r6
  call void @llvm.memcpy.p0.p0.i64(ptr %r14, ptr %r13, i64 %r7, i1 false)
  %r15 = getelementptr i8, ptr %r11, i64 %r8
  store i8 0, ptr %r15
  %r16 = load i64, ptr %r10
  %r17 = load i64, ptr @.str.9
  %r18 = add i64 %r16, %r17
  %r19 = add i64 %r18, 9
  %r20 = call ptr @gc_alloc_atomic_uninit(i64 %r19)
  store i64 %r18, ptr %r20
  %r21 = getelementptr i8, ptr %r20, i64 8
  %r22 = getelementptr i8, ptr %r10, i64 8
  %r23 = getelementptr i8, ptr @.str.9, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr %r22, i64 %r16, i1 false)
  %r24 = getelementptr i8, ptr %r21, i64 %r16
  call void @llvm.memcpy.p0.p0.i64(ptr %r24, ptr %r23, i64 %r17, i1 false)
  %r25 = getelementptr i8, ptr %r21, i64 %r18
  store i8 0, ptr %r25
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds { i32, [2 x i64] }, ptr %r26, i32 0, i32 0
  %r28 = load i32, ptr %r27
  switch i32 %r28, label %sw.fail.7 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 i32 2, label %sw.arm.6 ]

sw.cont.3:
  %r58 = phi double [ %r36, %sw.arm.4 ], [ %r46, %sw.arm.5 ], [ %r57, %sw.arm.6 ]
  %r59 = call ptr @std.str.floatToStr(double %r58, ptr null)
  %r60 = load i64, ptr %r20
  %r61 = load i64, ptr %r59
  %r62 = add i64 %r60, %r61
  %r63 = add i64 %r62, 9
  %r64 = call ptr @gc_alloc_atomic_uninit(i64 %r63)
  store i64 %r62, ptr %r64
  %r65 = getelementptr i8, ptr %r64, i64 8
  %r66 = getelementptr i8, ptr %r20, i64 8
  %r67 = getelementptr i8, ptr %r59, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r65, ptr %r66, i64 %r60, i1 false)
  %r68 = getelementptr i8, ptr %r65, i64 %r60
  call void @llvm.memcpy.p0.p0.i64(ptr %r68, ptr %r67, i64 %r61, i1 false)
  %r69 = getelementptr i8, ptr %r65, i64 %r62
  store i8 0, ptr %r69
  call void @sdr_print_ln(ptr %r64, ptr null)
  ret i64 0

sw.arm.4:
  %r29 = getelementptr inbounds { i32, [2 x i64] }, ptr %r26, i32 0, i32 1
  %r30 = getelementptr inbounds { double }, ptr %r29, i32 0, i32 0
  %r31 = load double, ptr %r30
  store double %r31, ptr %r32
  %r33 = load double, ptr %r32
  %r34 = fmul double 0x400921FB54442D18, %r33
  %r35 = load double, ptr %r32
  %r36 = fmul double %r34, %r35
  br label %sw.cont.3

sw.arm.5:
  %r37 = getelementptr inbounds { i32, [2 x i64] }, ptr %r26, i32 0, i32 1
  %r38 = getelementptr inbounds { double, double }, ptr %r37, i32 0, i32 0
  %r39 = load double, ptr %r38
  store double %r39, ptr %r40
  %r41 = getelementptr inbounds { double, double }, ptr %r37, i32 0, i32 1
  %r42 = load double, ptr %r41
  store double %r42, ptr %r43
  %r44 = load double, ptr %r40
  %r45 = load double, ptr %r43
  %r46 = fmul double %r44, %r45
  br label %sw.cont.3

sw.arm.6:
  %r47 = getelementptr inbounds { i32, [2 x i64] }, ptr %r26, i32 0, i32 1
  %r48 = getelementptr inbounds { double, double }, ptr %r47, i32 0, i32 0
  %r49 = load double, ptr %r48
  store double %r49, ptr %r50
  %r51 = getelementptr inbounds { double, double }, ptr %r47, i32 0, i32 1
  %r52 = load double, ptr %r51
  store double %r52, ptr %r53
  %r54 = load double, ptr %r50
  %r55 = fmul double 0x3FE0000000000000, %r54
  %r56 = load double, ptr %r53
  %r57 = fmul double %r55, %r56
  br label %sw.cont.3

sw.fail.7:
  call void @sdr_match_fail()
  unreachable
}

define internal double @main.inner.closure..tmp45(double %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r2 = alloca ptr
  %r10 = alloca double
  %r18 = alloca double
  %r21 = alloca double
  %r28 = alloca double
  %r31 = alloca double
  store double %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load double, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 0
  %r6 = load i32, ptr %r5
  switch i32 %r6, label %sw.fail.5 [ i32 0, label %sw.arm.2 i32 1, label %sw.arm.3 i32 2, label %sw.arm.4 ]

sw.cont.1:
  %r36 = phi double [ %r14, %sw.arm.2 ], [ %r24, %sw.arm.3 ], [ %r35, %sw.arm.4 ]
  %r37 = fadd double %r3, %r36
  ret double %r37

sw.arm.2:
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r8 = getelementptr inbounds { double }, ptr %r7, i32 0, i32 0
  %r9 = load double, ptr %r8
  store double %r9, ptr %r10
  %r11 = load double, ptr %r10
  %r12 = fmul double 0x400921FB54442D18, %r11
  %r13 = load double, ptr %r10
  %r14 = fmul double %r12, %r13
  br label %sw.cont.1

sw.arm.3:
  %r15 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r16 = getelementptr inbounds { double, double }, ptr %r15, i32 0, i32 0
  %r17 = load double, ptr %r16
  store double %r17, ptr %r18
  %r19 = getelementptr inbounds { double, double }, ptr %r15, i32 0, i32 1
  %r20 = load double, ptr %r19
  store double %r20, ptr %r21
  %r22 = load double, ptr %r18
  %r23 = load double, ptr %r21
  %r24 = fmul double %r22, %r23
  br label %sw.cont.1

sw.arm.4:
  %r25 = getelementptr inbounds { i32, [2 x i64] }, ptr %r4, i32 0, i32 1
  %r26 = getelementptr inbounds { double, double }, ptr %r25, i32 0, i32 0
  %r27 = load double, ptr %r26
  store double %r27, ptr %r28
  %r29 = getelementptr inbounds { double, double }, ptr %r25, i32 0, i32 1
  %r30 = load double, ptr %r29
  store double %r30, ptr %r31
  %r32 = load double, ptr %r28
  %r33 = fmul double 0x3FE0000000000000, %r32
  %r34 = load double, ptr %r31
  %r35 = fmul double %r33, %r34
  br label %sw.cont.1

sw.fail.5:
  call void @sdr_match_fail()
  unreachable
}

define internal i64 @std.buf.bufByteAt({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r12 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r27 = phi i64 [ %r26, %if.cont.10 ]
  ret i64 %r27

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, ptr, ptr } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, ptr, ptr } %r5, 1
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r2
  %r14 = icmp slt i64 %r13, 0
  br i1 %r14, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r15 = load i64, ptr %r2
  %r16 = load i64, ptr %r12
  %r17 = icmp sge i64 %r15, %r16
  br label %or.end.7

or.end.7:
  %r18 = phi i1 [ true, %match.test.5 ], [ %r17, %or.rhs.6 ]
  br i1 %r18, label %if.then.8, label %if.else.9

if.then.8:
  call void @sdr_panic_len(ptr @.str.10)
  unreachable

if.else.9:
  %r19 = load ptr, ptr %r7
  %r20 = load ptr, ptr %r19
  %r21 = load i64, ptr %r2
  %r22 = getelementptr i8, ptr %r20, i64 %r21
  %r23 = load i8, ptr %r22
  %r24 = zext i8 %r23 to i64
  %r25 = and i64 %r24, 255
  br label %if.cont.10

if.cont.10:
  %r26 = phi i64 [ 0, %panic.after.11 ], [ %r25, %if.else.9 ]
  br label %match.cont.3

panic.after.11:
  br label %if.cont.10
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
  call void @sdr_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  store i64 0, ptr %r5
  br label %match.cont.1
}

define internal i64 @std.buf.bufLen({ ptr, ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r4 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  %r2 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r7 = phi i64 [ %r6, %match.test.3 ]
  ret i64 %r7

match.fail.2:
  call void @sdr_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = load i64, ptr %r5
  br label %match.cont.1
}

define internal { ptr, ptr, ptr } @std.buf.bufNew(ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r6 = alloca i64
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca ptr
  store i64 32, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 32
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r4 = load i64, ptr %r1
  br label %if.cont.3

if.cont.3:
  %r5 = phi i64 [ 32, %if.then.1 ], [ %r4, %if.else.2 ]
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 %r7)
  %r9 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r8, ptr %r9
  store ptr %r9, ptr %r10
  %r11 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r11
  store ptr %r11, ptr %r12
  %r13 = load i64, ptr %r6
  %r14 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r13, ptr %r14
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r10
  %r17 = load ptr, ptr %r12
  %r18 = load ptr, ptr %r15
  %r19 = insertvalue { ptr, ptr, ptr } undef, ptr %r16, 0
  %r20 = insertvalue { ptr, ptr, ptr } %r19, ptr %r17, 1
  %r21 = insertvalue { ptr, ptr, ptr } %r20, ptr %r18, 2
  ret { ptr, ptr, ptr } %r21
}

define internal void @std.buf.bufPushBuf({ ptr, ptr, ptr } %arg0, { ptr, ptr, ptr } %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca { ptr, ptr, ptr }
  %r7 = alloca ptr
  %r9 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store { ptr, ptr, ptr } %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r2
  br label %match.test.5

match.cont.3:
  %r15 = phi i8 [ 0, %match.test.5 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, ptr, ptr } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, ptr, ptr } %r5, 1
  store ptr %r8, ptr %r9
  %r10 = load { ptr, ptr, ptr }, ptr %r1
  %r11 = load ptr, ptr %r7
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r9
  %r14 = load i64, ptr %r13
  tail call void @std.buf.bufPushPtr({ ptr, ptr, ptr } %r10, ptr %r12, i64 %r14, ptr null)
  br label %match.cont.3
}

define internal void @std.buf.bufPushByte({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  %r8 = alloca ptr
  %r10 = alloca ptr
  %r13 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r5, i64 1, ptr null)
  %r6 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r23 = phi i8 [ 0, %match.test.5 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r7 = extractvalue { ptr, ptr, ptr } %r6, 0
  store ptr %r7, ptr %r8
  %r9 = extractvalue { ptr, ptr, ptr } %r6, 1
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = load i64, ptr %r11
  store i64 %r12, ptr %r13
  %r14 = load ptr, ptr %r8
  %r15 = load ptr, ptr %r14
  %r16 = load i64, ptr %r13
  %r17 = load i64, ptr %r2
  %r18 = trunc i64 %r17 to i8
  %r19 = getelementptr i8, ptr %r15, i64 %r16
  store i8 %r18, ptr %r19
  %r20 = load ptr, ptr %r10
  %r21 = load i64, ptr %r13
  %r22 = add i64 %r21, 1
  store i64 %r22, ptr %r20
  br label %match.cont.3
}

define internal void @std.buf.bufPushBytes({ ptr, ptr, ptr } %arg0, { ptr, i64 } %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca { ptr, i64 }
  %r9 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store { ptr, i64 } %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  %r6 = load { ptr, i64 }, ptr %r2
  %r7 = load { ptr, i64 }, ptr %r2
  br label %match.test.5

match.cont.3:
  %r11 = phi i64 [ %r10, %match.test.5 ]
  tail call void @std.buf.bufPushBytesSlice({ ptr, ptr, ptr } %r5, { ptr, i64 } %r6, i64 0, i64 %r11, ptr null)
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r8 = extractvalue { ptr, i64 } %r7, 1
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  br label %match.cont.3
}

define internal void @std.buf.bufPushBytesSlice({ ptr, ptr, ptr } %arg0, { ptr, i64 } %arg1, i64 %arg2, i64 %arg3, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca { ptr, i64 }
  %r3 = alloca i64
  %r4 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r35 = alloca i64
  %r38 = alloca ptr
  %r39 = alloca ptr
  %r40 = alloca { ptr, { i64, ptr, i64, i64 } }
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store { ptr, i64 } %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  store i64 %arg3, ptr %r4
  %r5 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r6 = icmp ne i32 %r5, 0
  br i1 %r6, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r7 = load { ptr, i64 }, ptr %r2
  br label %match.test.5

match.cont.3:
  %r11 = phi i64 [ %r10, %match.test.5 ]
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r3
  %r14 = icmp slt i64 %r13, 0
  br i1 %r14, label %or.end.7, label %or.rhs.6

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r8 = extractvalue { ptr, i64 } %r7, 1
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  br label %match.cont.3

or.rhs.6:
  %r15 = load i64, ptr %r4
  %r16 = icmp slt i64 %r15, 0
  br label %or.end.7

or.end.7:
  %r17 = phi i1 [ true, %match.cont.3 ], [ %r16, %or.rhs.6 ]
  br i1 %r17, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r18 = load i64, ptr %r3
  %r19 = load i64, ptr %r12
  %r20 = load i64, ptr %r4
  %r21 = sub i64 %r19, %r20
  %r22 = icmp sgt i64 %r18, %r21
  br label %or.end.9

or.end.9:
  %r23 = phi i1 [ true, %or.end.7 ], [ %r22, %or.rhs.8 ]
  br i1 %r23, label %if.then.10, label %if.else.11

if.then.10:
  call void @sdr_panic_len(ptr @.str.11)
  unreachable

if.else.11:
  %r24 = load i64, ptr %r4
  %r25 = icmp sgt i64 %r24, 0
  br i1 %r25, label %if.then.14, label %if.else.15

if.cont.12:
  %r59 = phi i8 [ 0, %panic.after.13 ], [ %r58, %if.cont.16 ]
  ret void

panic.after.13:
  br label %if.cont.12

if.then.14:
  %r26 = load { ptr, ptr, ptr }, ptr %r1
  %r27 = load i64, ptr %r4
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r26, i64 %r27, ptr null)
  %r28 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.19

if.else.15:
  br label %if.cont.16

if.cont.16:
  %r58 = phi i8 [ %r57, %match.cont.17 ], [ 0, %if.else.15 ]
  br label %if.cont.12

match.cont.17:
  %r57 = phi i8 [ 0, %match.test.19 ]
  br label %if.cont.16

match.fail.18:
  call void @sdr_match_fail()
  unreachable

match.test.19:
  %r29 = extractvalue { ptr, ptr, ptr } %r28, 0
  store ptr %r29, ptr %r30
  %r31 = extractvalue { ptr, ptr, ptr } %r28, 1
  store ptr %r31, ptr %r32
  %r33 = load ptr, ptr %r32
  %r34 = load i64, ptr %r33
  store i64 %r34, ptr %r35
  %r36 = load ptr, ptr %r30
  %r37 = load ptr, ptr %r36
  store ptr %r37, ptr %r38
  store ptr %r40, ptr %r39
  %r41 = getelementptr inbounds { ptr, { i64, ptr, i64, i64 } }, ptr %r40, i32 0, i32 0
  store ptr @std.buf.bufPushBytesSlice.inner.closure..tmp12, ptr %r41
  %r42 = getelementptr inbounds { ptr, { i64, ptr, i64, i64 } }, ptr %r40, i32 0, i32 1
  %r43 = load i64, ptr %r35
  %r44 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %r42, i32 0, i32 0
  store i64 %r43, ptr %r44
  %r45 = load ptr, ptr %r38
  %r46 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %r42, i32 0, i32 1
  store ptr %r45, ptr %r46
  %r47 = load i64, ptr %r4
  %r48 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %r42, i32 0, i32 2
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r3
  %r50 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %r42, i32 0, i32 3
  store i64 %r49, ptr %r50
  %r51 = load { ptr, i64 }, ptr %r2
  %r52 = load ptr, ptr %r39
  call void @"std.bytes.bytesWithPtr_$V$"({ ptr, i64 } %r51, ptr %r52, ptr null)
  %r53 = load ptr, ptr %r32
  %r54 = load i64, ptr %r35
  %r55 = load i64, ptr %r4
  %r56 = add i64 %r54, %r55
  store i64 %r56, ptr %r53
  br label %match.cont.17
}

define internal void @std.buf.bufPushBytesSlice.inner.closure..tmp12(ptr %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca i64
  store ptr %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r4 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %fvs, i32 0, i32 0
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r3
  %r7 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %fvs, i32 0, i32 1
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r6
  %r10 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %fvs, i32 0, i32 2
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r9
  %r13 = getelementptr inbounds { i64, ptr, i64, i64 }, ptr %fvs, i32 0, i32 3
  %r14 = load i64, ptr %r13
  store i64 %r14, ptr %r12
  %r15 = load ptr, ptr %r6
  %r16 = load i64, ptr %r3
  %r17 = load ptr, ptr %r1
  %r18 = load i64, ptr %r12
  %r19 = load i64, ptr %r9
  %r20 = getelementptr i8, ptr %r15, i64 %r16
  %r21 = getelementptr i8, ptr %r17, i64 %r18
  call void @llvm.memmove.p0.p0.i64(ptr %r20, ptr %r21, i64 %r19, i1 false)
  ret void
}

define internal void @std.buf.bufPushChar({ ptr, ptr, ptr } %arg0, i8 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i8
  %r7 = alloca i64
  %r11 = alloca ptr
  %r13 = alloca ptr
  %r16 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i8 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load i8, ptr %r2
  %r6 = zext i8 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r8, i64 1, ptr null)
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r26 = phi i8 [ 0, %match.test.5 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r10 = extractvalue { ptr, ptr, ptr } %r9, 0
  store ptr %r10, ptr %r11
  %r12 = extractvalue { ptr, ptr, ptr } %r9, 1
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = load i64, ptr %r14
  store i64 %r15, ptr %r16
  %r17 = load ptr, ptr %r11
  %r18 = load ptr, ptr %r17
  %r19 = load i64, ptr %r16
  %r20 = load i64, ptr %r7
  %r21 = trunc i64 %r20 to i8
  %r22 = getelementptr i8, ptr %r18, i64 %r19
  store i8 %r21, ptr %r22
  %r23 = load ptr, ptr %r13
  %r24 = load i64, ptr %r16
  %r25 = add i64 %r24, 1
  store i64 %r25, ptr %r23
  br label %match.cont.3
}

define internal void @std.buf.bufPushI64({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  %r6 = load i64, ptr %r2
  tail call void @std.buf.bufPushInt({ ptr, ptr, ptr } %r5, i64 %r6, ptr null)
  ret void
}

define internal void @std.buf.bufPushInt({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  %r7 = alloca i64
  %r10 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca i64
  %r36 = alloca i64
  %r40 = alloca ptr
  %r42 = alloca ptr
  %r45 = alloca i64
  %r60 = alloca i64
  %r61 = alloca ptr
  %r62 = alloca [3 x i64]
  %r63 = alloca ptr
  %r64 = alloca i64
  %r65 = alloca ptr
  %r75 = alloca i64
  %r78 = alloca i64
  %r104 = alloca i64
  %r109 = alloca ptr
  %r111 = alloca ptr
  %r114 = alloca ptr
  %r118 = alloca ptr
  %r121 = alloca i64
  %r122 = alloca ptr
  %r128 = alloca i64
  %r131 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = and i64 63, 63
  %r6 = shl i64 1, %r5
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r2
  %r9 = icmp eq i64 %r8, 0
  br i1 %r9, label %if.then.3, label %if.else.4

if.then.3:
  store i64 48, ptr %r10
  %r11 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r11, i64 1, ptr null)
  %r12 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.8

if.else.4:
  %r30 = load i64, ptr %r2
  %r31 = load i64, ptr %r7
  %r32 = icmp eq i64 %r30, %r31
  br i1 %r32, label %if.then.9, label %if.else.10

if.cont.5:
  %r152 = phi i8 [ %r29, %match.cont.6 ], [ %r151, %if.cont.11 ]
  ret void

match.cont.6:
  %r29 = phi i8 [ 0, %match.test.8 ]
  br label %if.cont.5

match.fail.7:
  call void @sdr_match_fail()
  unreachable

match.test.8:
  %r13 = extractvalue { ptr, ptr, ptr } %r12, 0
  store ptr %r13, ptr %r14
  %r15 = extractvalue { ptr, ptr, ptr } %r12, 1
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = load i64, ptr %r17
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r14
  %r21 = load ptr, ptr %r20
  %r22 = load i64, ptr %r19
  %r23 = load i64, ptr %r10
  %r24 = trunc i64 %r23 to i8
  %r25 = getelementptr i8, ptr %r21, i64 %r22
  store i8 %r24, ptr %r25
  %r26 = load ptr, ptr %r16
  %r27 = load i64, ptr %r19
  %r28 = add i64 %r27, 1
  store i64 %r28, ptr %r26
  br label %match.cont.6

if.then.9:
  %r33 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r33, ptr @.str.12, ptr null)
  br label %if.cont.11

if.else.10:
  %r34 = load i64, ptr %r2
  %r35 = icmp slt i64 %r34, 0
  br i1 %r35, label %if.then.12, label %if.else.13

if.cont.11:
  %r151 = phi i8 [ 0, %if.then.9 ], [ %r150, %match.cont.33 ]
  br label %if.cont.5

if.then.12:
  store i64 45, ptr %r36
  %r37 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r37, i64 1, ptr null)
  %r38 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.17

if.else.13:
  %r58 = load i64, ptr %r2
  br label %if.cont.14

if.cont.14:
  %r59 = phi i64 [ %r57, %match.cont.15 ], [ %r58, %if.else.13 ]
  store i64 %r59, ptr %r60
  store ptr %r60, ptr %r61
  store ptr %r62, ptr %r63
  store i64 0, ptr %r64
  store ptr %r64, ptr %r65
  br label %while.cond.18

match.cont.15:
  %r55 = phi i8 [ 0, %match.test.17 ]
  %r56 = load i64, ptr %r2
  %r57 = sub i64 0, %r56
  br label %if.cont.14

match.fail.16:
  call void @sdr_match_fail()
  unreachable

match.test.17:
  %r39 = extractvalue { ptr, ptr, ptr } %r38, 0
  store ptr %r39, ptr %r40
  %r41 = extractvalue { ptr, ptr, ptr } %r38, 1
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r42
  %r44 = load i64, ptr %r43
  store i64 %r44, ptr %r45
  %r46 = load ptr, ptr %r40
  %r47 = load ptr, ptr %r46
  %r48 = load i64, ptr %r45
  %r49 = load i64, ptr %r36
  %r50 = trunc i64 %r49 to i8
  %r51 = getelementptr i8, ptr %r47, i64 %r48
  store i8 %r50, ptr %r51
  %r52 = load ptr, ptr %r42
  %r53 = load i64, ptr %r45
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r52
  br label %match.cont.15

while.cond.18:
  %r66 = load ptr, ptr %r61
  %r67 = load i64, ptr %r66
  %r68 = icmp sgt i64 %r67, 0
  br i1 %r68, label %and.rhs.21, label %and.end.22

while.body.19:
  %r73 = load ptr, ptr %r61
  %r74 = load i64, ptr %r73
  store i64 %r74, ptr %r75
  %r76 = load ptr, ptr %r65
  %r77 = load i64, ptr %r76
  store i64 %r77, ptr %r78
  %r79 = load ptr, ptr %r63
  %r80 = load i64, ptr %r78
  %r81 = load i64, ptr %r75
  %r82 = icmp eq i64 10, 0
  br i1 %r82, label %rem.zero.23, label %rem.nonzero.24

while.end.20:
  %r102 = load ptr, ptr %r65
  %r103 = load i64, ptr %r102
  store i64 %r103, ptr %r104
  %r105 = load { ptr, ptr, ptr }, ptr %r1
  %r106 = load i64, ptr %r104
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r105, i64 %r106, ptr null)
  %r107 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.35

and.rhs.21:
  %r69 = load ptr, ptr %r65
  %r70 = load i64, ptr %r69
  %r71 = icmp slt i64 %r70, 24
  br label %and.end.22

and.end.22:
  %r72 = phi i1 [ false, %while.cond.18 ], [ %r71, %and.rhs.21 ]
  br i1 %r72, label %while.body.19, label %while.end.20

rem.zero.23:
  call void @sdr_div_zero_fail()
  unreachable

rem.nonzero.24:
  %r83 = icmp eq i64 %r81, -9223372036854775808
  %r84 = icmp eq i64 10, -1
  %r85 = and i1 %r83, %r84
  br i1 %r85, label %rem.ov.25, label %rem.normal.26

rem.ov.25:
  br label %rem.done.27

rem.normal.26:
  %r86 = srem i64 %r81, 10
  br label %rem.done.27

rem.done.27:
  %r87 = phi i64 [ 0, %rem.ov.25 ], [ %r86, %rem.normal.26 ]
  %r88 = add i64 48, %r87
  %r89 = trunc i64 %r88 to i8
  %r90 = getelementptr i8, ptr %r79, i64 %r80
  store i8 %r89, ptr %r90
  %r91 = load ptr, ptr %r65
  %r92 = load i64, ptr %r78
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r91
  %r94 = load ptr, ptr %r61
  %r95 = load i64, ptr %r75
  %r96 = icmp eq i64 10, 0
  br i1 %r96, label %div.zero.28, label %div.nonzero.29

div.zero.28:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.29:
  %r97 = icmp eq i64 %r95, -9223372036854775808
  %r98 = icmp eq i64 10, -1
  %r99 = and i1 %r97, %r98
  br i1 %r99, label %div.ov.30, label %div.normal.31

div.ov.30:
  br label %div.done.32

div.normal.31:
  %r100 = sdiv i64 %r95, 10
  br label %div.done.32

div.done.32:
  %r101 = phi i64 [ -9223372036854775808, %div.ov.30 ], [ %r100, %div.normal.31 ]
  store i64 %r101, ptr %r94
  br label %while.cond.18

match.cont.33:
  %r150 = phi i8 [ 0, %while.end.38 ]
  br label %if.cont.11

match.fail.34:
  call void @sdr_match_fail()
  unreachable

match.test.35:
  %r108 = extractvalue { ptr, ptr, ptr } %r107, 0
  store ptr %r108, ptr %r109
  %r110 = extractvalue { ptr, ptr, ptr } %r107, 1
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r109
  %r113 = load ptr, ptr %r112
  store ptr %r113, ptr %r114
  %r115 = load ptr, ptr %r111
  %r116 = load i64, ptr %r115
  %r117 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r116, ptr %r117
  store ptr %r117, ptr %r118
  %r119 = load i64, ptr %r104
  %r120 = sub i64 %r119, 1
  store i64 %r120, ptr %r121
  store ptr %r121, ptr %r122
  br label %while.cond.36

while.cond.36:
  %r123 = load ptr, ptr %r122
  %r124 = load i64, ptr %r123
  %r125 = icmp sge i64 %r124, 0
  br i1 %r125, label %while.body.37, label %while.end.38

while.body.37:
  %r126 = load ptr, ptr %r122
  %r127 = load i64, ptr %r126
  store i64 %r127, ptr %r128
  %r129 = load ptr, ptr %r118
  %r130 = load i64, ptr %r129
  store i64 %r130, ptr %r131
  %r132 = load ptr, ptr %r114
  %r133 = load i64, ptr %r131
  %r134 = load ptr, ptr %r63
  %r135 = load i64, ptr %r128
  %r136 = getelementptr i8, ptr %r134, i64 %r135
  %r137 = load i8, ptr %r136
  %r138 = zext i8 %r137 to i64
  %r139 = trunc i64 %r138 to i8
  %r140 = getelementptr i8, ptr %r132, i64 %r133
  store i8 %r139, ptr %r140
  %r141 = load ptr, ptr %r118
  %r142 = load i64, ptr %r131
  %r143 = add i64 %r142, 1
  store i64 %r143, ptr %r141
  %r144 = load ptr, ptr %r122
  %r145 = load i64, ptr %r128
  %r146 = sub i64 %r145, 1
  store i64 %r146, ptr %r144
  br label %while.cond.36

while.end.38:
  %r147 = load ptr, ptr %r111
  %r148 = load ptr, ptr %r118
  %r149 = load i64, ptr %r148
  store i64 %r149, ptr %r147
  br label %match.cont.33
}

define internal void @std.buf.bufPushLine({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r7 = alloca i64
  %r11 = alloca ptr
  %r13 = alloca ptr
  %r16 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  %r6 = load ptr, ptr %r2
  call void @std.buf.bufPushStr({ ptr, ptr, ptr } %r5, ptr %r6, ptr null)
  store i64 10, ptr %r7
  %r8 = load { ptr, ptr, ptr }, ptr %r1
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r8, i64 1, ptr null)
  %r9 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r26 = phi i8 [ 0, %match.test.5 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r10 = extractvalue { ptr, ptr, ptr } %r9, 0
  store ptr %r10, ptr %r11
  %r12 = extractvalue { ptr, ptr, ptr } %r9, 1
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = load i64, ptr %r14
  store i64 %r15, ptr %r16
  %r17 = load ptr, ptr %r11
  %r18 = load ptr, ptr %r17
  %r19 = load i64, ptr %r16
  %r20 = load i64, ptr %r7
  %r21 = trunc i64 %r20 to i8
  %r22 = getelementptr i8, ptr %r18, i64 %r19
  store i8 %r21, ptr %r22
  %r23 = load ptr, ptr %r13
  %r24 = load i64, ptr %r16
  %r25 = add i64 %r24, 1
  store i64 %r25, ptr %r23
  br label %match.cont.3
}

define internal void @std.buf.bufPushPtr({ ptr, ptr, ptr } %arg0, ptr %arg1, i64 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r3 = alloca i64
  %r12 = alloca ptr
  %r14 = alloca ptr
  %r17 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load i64, ptr %r3
  %r7 = icmp sgt i64 %r6, 0
  br i1 %r7, label %if.then.3, label %if.else.4

if.then.3:
  %r8 = load { ptr, ptr, ptr }, ptr %r1
  %r9 = load i64, ptr %r3
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r8, i64 %r9, ptr null)
  %r10 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.8

if.else.4:
  br label %if.cont.5

if.cont.5:
  %r30 = phi i8 [ %r29, %match.cont.6 ], [ 0, %if.else.4 ]
  ret void

match.cont.6:
  %r29 = phi i8 [ 0, %match.test.8 ]
  br label %if.cont.5

match.fail.7:
  call void @sdr_match_fail()
  unreachable

match.test.8:
  %r11 = extractvalue { ptr, ptr, ptr } %r10, 0
  store ptr %r11, ptr %r12
  %r13 = extractvalue { ptr, ptr, ptr } %r10, 1
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r12
  %r19 = load ptr, ptr %r18
  %r20 = load i64, ptr %r17
  %r21 = load ptr, ptr %r2
  %r22 = load i64, ptr %r3
  %r23 = getelementptr i8, ptr %r19, i64 %r20
  %r24 = getelementptr i8, ptr %r21, i64 0
  call void @llvm.memmove.p0.p0.i64(ptr %r23, ptr %r24, i64 %r22, i1 false)
  %r25 = load ptr, ptr %r14
  %r26 = load i64, ptr %r17
  %r27 = load i64, ptr %r3
  %r28 = add i64 %r26, %r27
  store i64 %r28, ptr %r25
  br label %match.cont.6
}

define internal void @std.buf.bufPushStr({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r7 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r2
  %r6 = load i64, ptr %r5
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r7
  %r9 = icmp sgt i64 %r8, 0
  br i1 %r9, label %if.then.3, label %if.else.4

if.then.3:
  %r10 = load { ptr, ptr, ptr }, ptr %r1
  %r11 = load i64, ptr %r7
  call void @std.buf.ensureExtra({ ptr, ptr, ptr } %r10, i64 %r11, ptr null)
  %r12 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.8

if.else.4:
  br label %if.cont.5

if.cont.5:
  %r32 = phi i8 [ %r31, %match.cont.6 ], [ 0, %if.else.4 ]
  ret void

match.cont.6:
  %r31 = phi i8 [ 0, %match.test.8 ]
  br label %if.cont.5

match.fail.7:
  call void @sdr_match_fail()
  unreachable

match.test.8:
  %r13 = extractvalue { ptr, ptr, ptr } %r12, 0
  store ptr %r13, ptr %r14
  %r15 = extractvalue { ptr, ptr, ptr } %r12, 1
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = load i64, ptr %r17
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r14
  %r21 = load ptr, ptr %r20
  %r22 = load i64, ptr %r19
  %r23 = load ptr, ptr %r2
  %r24 = load i64, ptr %r7
  %r25 = getelementptr i8, ptr %r23, i64 8
  %r26 = getelementptr i8, ptr %r21, i64 %r22
  call void @llvm.memcpy.p0.p0.i64(ptr %r26, ptr %r25, i64 %r24, i1 false)
  %r27 = load ptr, ptr %r16
  %r28 = load i64, ptr %r19
  %r29 = load i64, ptr %r7
  %r30 = add i64 %r28, %r29
  store i64 %r30, ptr %r27
  br label %match.cont.6
}

define internal { ptr, i64 } @std.buf.bufToBytes({ ptr, ptr, ptr } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r11 = alloca i64
  %r14 = alloca { ptr, i64 }
  %r19 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca { ptr, { i64, ptr } }
  store { ptr, ptr, ptr } %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r32 = phi { ptr, i64 } [ %r31, %if.cont.8 ]
  ret { ptr, i64 } %r32

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r5 = extractvalue { ptr, ptr, ptr } %r4, 0
  store ptr %r5, ptr %r6
  %r7 = extractvalue { ptr, ptr, ptr } %r4, 1
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = load i64, ptr %r9
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = call { ptr, i64 } @std.bytes.bytesNew(i64 %r12, ptr null)
  store { ptr, i64 } %r13, ptr %r14
  %r15 = load i64, ptr %r11
  %r16 = icmp sgt i64 %r15, 0
  br i1 %r16, label %if.then.6, label %if.else.7

if.then.6:
  %r17 = load ptr, ptr %r6
  %r18 = load ptr, ptr %r17
  store ptr %r18, ptr %r19
  store ptr %r21, ptr %r20
  %r22 = getelementptr inbounds { ptr, { i64, ptr } }, ptr %r21, i32 0, i32 0
  store ptr @std.buf.bufToBytes.inner.closure..tmp12, ptr %r22
  %r23 = getelementptr inbounds { ptr, { i64, ptr } }, ptr %r21, i32 0, i32 1
  %r24 = load i64, ptr %r11
  %r25 = getelementptr inbounds { i64, ptr }, ptr %r23, i32 0, i32 0
  store i64 %r24, ptr %r25
  %r26 = load ptr, ptr %r19
  %r27 = getelementptr inbounds { i64, ptr }, ptr %r23, i32 0, i32 1
  store ptr %r26, ptr %r27
  %r28 = load { ptr, i64 }, ptr %r14
  %r29 = load ptr, ptr %r20
  call void @"std.bytes.bytesWithPtr_$V$"({ ptr, i64 } %r28, ptr %r29, ptr null)
  br label %if.cont.8

if.else.7:
  br label %if.cont.8

if.cont.8:
  %r30 = phi i8 [ 0, %if.then.6 ], [ 0, %if.else.7 ]
  %r31 = load { ptr, i64 }, ptr %r14
  br label %match.cont.3
}

define internal void @std.buf.bufToBytes.inner.closure..tmp12(ptr %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca ptr
  store ptr %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r4 = getelementptr inbounds { i64, ptr }, ptr %fvs, i32 0, i32 0
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r3
  %r7 = getelementptr inbounds { i64, ptr }, ptr %fvs, i32 0, i32 1
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r6
  %r9 = load ptr, ptr %r1
  %r10 = load ptr, ptr %r6
  %r11 = load i64, ptr %r3
  %r12 = getelementptr i8, ptr %r9, i64 0
  %r13 = getelementptr i8, ptr %r10, i64 0
  call void @llvm.memmove.p0.p0.i64(ptr %r12, ptr %r13, i64 %r11, i1 false)
  ret void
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
  %r15 = phi ptr [ %r12, %match.test.3 ]
  ret ptr %r15

match.fail.2:
  call void @sdr_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, ptr, ptr } %r2, 0
  store ptr %r3, ptr %r4
  %r5 = extractvalue { ptr, ptr, ptr } %r2, 1
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
  %r8 = load ptr, ptr %r7
  %r9 = load ptr, ptr %r6
  %r10 = load i64, ptr %r9
  %r11 = add i64 %r10, 9
  %r12 = call ptr @gc_alloc_atomic_uninit(i64 %r11)
  store i64 %r10, ptr %r12
  %r13 = getelementptr i8, ptr %r12, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r13, ptr %r8, i64 %r10, i1 false)
  %r14 = getelementptr i8, ptr %r13, i64 %r10
  store i8 0, ptr %r14
  br label %match.cont.1
}

define internal { ptr, ptr, ptr } @std.buf.bufWithCap(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r6 = alloca i64
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca ptr
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 32
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r4 = load i64, ptr %r1
  br label %if.cont.3

if.cont.3:
  %r5 = phi i64 [ 32, %if.then.1 ], [ %r4, %if.else.2 ]
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 %r7)
  %r9 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r8, ptr %r9
  store ptr %r9, ptr %r10
  %r11 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r11
  store ptr %r11, ptr %r12
  %r13 = load i64, ptr %r6
  %r14 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r13, ptr %r14
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r10
  %r17 = load ptr, ptr %r12
  %r18 = load ptr, ptr %r15
  %r19 = insertvalue { ptr, ptr, ptr } undef, ptr %r16, 0
  %r20 = insertvalue { ptr, ptr, ptr } %r19, ptr %r17, 1
  %r21 = insertvalue { ptr, ptr, ptr } %r20, ptr %r18, 2
  ret { ptr, ptr, ptr } %r21
}

define internal void @std.buf.ensureExtra({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca ptr
  %r14 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r29 = alloca i64
  %r46 = alloca i64
  %r57 = alloca i64
  %r59 = alloca i64
  %r60 = alloca ptr
  %r67 = alloca i64
  %r78 = alloca i64
  %r81 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r101 = phi i8 [ %r100, %if.cont.15 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, ptr, ptr } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, ptr, ptr } %r5, 1
  store ptr %r8, ptr %r9
  %r10 = extractvalue { ptr, ptr, ptr } %r5, 2
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r9
  %r13 = load i64, ptr %r12
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r11
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = and i64 62, 63
  %r19 = shl i64 1, %r18
  %r20 = sub i64 %r19, 1
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 2, 0
  br i1 %r23, label %div.zero.6, label %div.nonzero.7

div.zero.6:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.7:
  %r24 = icmp eq i64 %r22, -9223372036854775808
  %r25 = icmp eq i64 2, -1
  %r26 = and i1 %r24, %r25
  br i1 %r26, label %div.ov.8, label %div.normal.9

div.ov.8:
  br label %div.done.10

div.normal.9:
  %r27 = sdiv i64 %r22, 2
  br label %div.done.10

div.done.10:
  %r28 = phi i64 [ -9223372036854775808, %div.ov.8 ], [ %r27, %div.normal.9 ]
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r2
  %r31 = icmp slt i64 %r30, 0
  br i1 %r31, label %or.end.12, label %or.rhs.11

or.rhs.11:
  %r32 = load i64, ptr %r2
  %r33 = load i64, ptr %r21
  %r34 = load i64, ptr %r14
  %r35 = sub i64 %r33, %r34
  %r36 = icmp sgt i64 %r32, %r35
  br label %or.end.12

or.end.12:
  %r37 = phi i1 [ true, %div.done.10 ], [ %r36, %or.rhs.11 ]
  br i1 %r37, label %if.then.13, label %if.else.14

if.then.13:
  call void @sdr_panic_len(ptr @.str.13)
  unreachable

if.else.14:
  %r38 = load i64, ptr %r14
  %r39 = load i64, ptr %r2
  %r40 = add i64 %r38, %r39
  %r41 = load i64, ptr %r17
  %r42 = icmp sgt i64 %r40, %r41
  br i1 %r42, label %if.then.17, label %if.else.18

if.cont.15:
  %r100 = phi i8 [ 0, %panic.after.16 ], [ %r99, %if.cont.19 ]
  br label %match.cont.3

panic.after.16:
  br label %if.cont.15

if.then.17:
  %r43 = load i64, ptr %r14
  %r44 = load i64, ptr %r2
  %r45 = add i64 %r43, %r44
  store i64 %r45, ptr %r46
  %r47 = load i64, ptr %r17
  %r48 = icmp slt i64 %r47, 32
  br i1 %r48, label %if.then.20, label %if.else.21

if.else.18:
  br label %if.cont.19

if.cont.19:
  %r99 = phi i8 [ 0, %wb.done.36 ], [ 0, %if.else.18 ]
  br label %if.cont.15

if.then.20:
  br label %if.cont.22

if.else.21:
  %r49 = load i64, ptr %r17
  %r50 = load i64, ptr %r29
  %r51 = icmp sge i64 %r49, %r50
  br i1 %r51, label %if.then.23, label %if.else.24

if.cont.22:
  %r56 = phi i64 [ 32, %if.then.20 ], [ %r55, %if.cont.25 ]
  store i64 %r56, ptr %r57
  %r58 = load i64, ptr %r57
  store i64 %r58, ptr %r59
  store ptr %r59, ptr %r60
  br label %while.cond.26

if.then.23:
  %r52 = load i64, ptr %r21
  br label %if.cont.25

if.else.24:
  %r53 = load i64, ptr %r17
  %r54 = mul i64 %r53, 2
  br label %if.cont.25

if.cont.25:
  %r55 = phi i64 [ %r52, %if.then.23 ], [ %r54, %if.else.24 ]
  br label %if.cont.22

while.cond.26:
  %r61 = load ptr, ptr %r60
  %r62 = load i64, ptr %r61
  %r63 = load i64, ptr %r46
  %r64 = icmp slt i64 %r62, %r63
  br i1 %r64, label %while.body.27, label %while.end.28

while.body.27:
  %r65 = load ptr, ptr %r60
  %r66 = load i64, ptr %r65
  store i64 %r66, ptr %r67
  %r68 = load ptr, ptr %r60
  %r69 = load i64, ptr %r67
  %r70 = load i64, ptr %r29
  %r71 = icmp sge i64 %r69, %r70
  br i1 %r71, label %if.then.29, label %if.else.30

while.end.28:
  %r76 = load ptr, ptr %r60
  %r77 = load i64, ptr %r76
  store i64 %r77, ptr %r78
  %r79 = load i64, ptr %r78
  %r80 = call ptr @gc_alloc_atomic_uninit(i64 %r79)
  store ptr %r80, ptr %r81
  %r82 = load i64, ptr %r14
  %r83 = icmp sgt i64 %r82, 0
  br i1 %r83, label %if.then.32, label %if.else.33

if.then.29:
  %r72 = load i64, ptr %r21
  br label %if.cont.31

if.else.30:
  %r73 = load i64, ptr %r67
  %r74 = mul i64 %r73, 2
  br label %if.cont.31

if.cont.31:
  %r75 = phi i64 [ %r72, %if.then.29 ], [ %r74, %if.else.30 ]
  store i64 %r75, ptr %r68
  br label %while.cond.26

if.then.32:
  %r84 = load ptr, ptr %r81
  %r85 = load ptr, ptr %r7
  %r86 = load ptr, ptr %r85
  %r87 = load i64, ptr %r14
  %r88 = getelementptr i8, ptr %r84, i64 0
  %r89 = getelementptr i8, ptr %r86, i64 0
  call void @llvm.memmove.p0.p0.i64(ptr %r88, ptr %r89, i64 %r87, i1 false)
  br label %if.cont.34

if.else.33:
  br label %if.cont.34

if.cont.34:
  %r90 = phi i8 [ 0, %if.then.32 ], [ 0, %if.else.33 ]
  %r91 = load ptr, ptr %r7
  %r92 = load ptr, ptr %r81
  store ptr %r92, ptr %r91
  %r93 = getelementptr i8, ptr %r91, i64 -8
  %r94 = load atomic i64, ptr %r93 monotonic, align 8
  %r95 = and i64 %r94, 8388610
  %r96 = icmp eq i64 %r95, 8388608
  br i1 %r96, label %wb.slow.35, label %wb.done.36

wb.slow.35:
  call void @gc_write_barrier(ptr %r91)
  br label %wb.done.36

wb.done.36:
  %r97 = load ptr, ptr %r11
  %r98 = load i64, ptr %r78
  store i64 %r98, ptr %r97
  br label %if.cont.19
}

define internal void @std.bytes.bytesCopy({ ptr, i64 } %arg0, i64 %arg1, { ptr, i64 } %arg2, i64 %arg3, i64 %arg4, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca i64
  %r3 = alloca { ptr, i64 }
  %r4 = alloca i64
  %r5 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca i64
  %r19 = alloca ptr
  %r21 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  store { ptr, i64 } %arg2, ptr %r3
  store i64 %arg3, ptr %r4
  store i64 %arg4, ptr %r5
  %r6 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r7 = icmp ne i32 %r6, 0
  br i1 %r7, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r8 = load { ptr, i64 }, ptr %r1
  %r9 = insertvalue { { ptr, i64 }, { ptr, i64 } } undef, { ptr, i64 } %r8, 0
  %r10 = load { ptr, i64 }, ptr %r3
  %r11 = insertvalue { { ptr, i64 }, { ptr, i64 } } %r9, { ptr, i64 } %r10, 1
  br label %match.test.5

match.cont.3:
  %r53 = phi i8 [ %r52, %if.cont.16 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r12 = extractvalue { { ptr, i64 }, { ptr, i64 } } %r11, 0
  %r13 = extractvalue { ptr, i64 } %r12, 0
  store ptr %r13, ptr %r14
  %r15 = extractvalue { ptr, i64 } %r12, 1
  store i64 %r15, ptr %r16
  %r17 = extractvalue { { ptr, i64 }, { ptr, i64 } } %r11, 1
  %r18 = extractvalue { ptr, i64 } %r17, 0
  store ptr %r18, ptr %r19
  %r20 = extractvalue { ptr, i64 } %r17, 1
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r5
  %r23 = icmp slt i64 %r22, 0
  br i1 %r23, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r24 = load i64, ptr %r2
  %r25 = icmp slt i64 %r24, 0
  br label %or.end.7

or.end.7:
  %r26 = phi i1 [ true, %match.test.5 ], [ %r25, %or.rhs.6 ]
  br i1 %r26, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r27 = load i64, ptr %r4
  %r28 = icmp slt i64 %r27, 0
  br label %or.end.9

or.end.9:
  %r29 = phi i1 [ true, %or.end.7 ], [ %r28, %or.rhs.8 ]
  br i1 %r29, label %or.end.11, label %or.rhs.10

or.rhs.10:
  %r30 = load i64, ptr %r2
  %r31 = load i64, ptr %r16
  %r32 = load i64, ptr %r5
  %r33 = sub i64 %r31, %r32
  %r34 = icmp sgt i64 %r30, %r33
  br label %or.end.11

or.end.11:
  %r35 = phi i1 [ true, %or.end.9 ], [ %r34, %or.rhs.10 ]
  br i1 %r35, label %or.end.13, label %or.rhs.12

or.rhs.12:
  %r36 = load i64, ptr %r4
  %r37 = load i64, ptr %r21
  %r38 = load i64, ptr %r5
  %r39 = sub i64 %r37, %r38
  %r40 = icmp sgt i64 %r36, %r39
  br label %or.end.13

or.end.13:
  %r41 = phi i1 [ true, %or.end.11 ], [ %r40, %or.rhs.12 ]
  br i1 %r41, label %if.then.14, label %if.else.15

if.then.14:
  call void @sdr_panic_len(ptr @.str.14)
  unreachable

if.else.15:
  %r42 = load i64, ptr %r5
  %r43 = icmp sgt i64 %r42, 0
  br i1 %r43, label %if.then.18, label %if.else.19

if.cont.16:
  %r52 = phi i8 [ 0, %panic.after.17 ], [ %r51, %if.cont.20 ]
  br label %match.cont.3

panic.after.17:
  br label %if.cont.16

if.then.18:
  %r44 = load ptr, ptr %r14
  %r45 = load i64, ptr %r2
  %r46 = load ptr, ptr %r19
  %r47 = load i64, ptr %r4
  %r48 = load i64, ptr %r5
  %r49 = getelementptr i8, ptr %r44, i64 %r45
  %r50 = getelementptr i8, ptr %r46, i64 %r47
  call void @llvm.memmove.p0.p0.i64(ptr %r49, ptr %r50, i64 %r48, i1 false)
  br label %if.cont.20

if.else.19:
  br label %if.cont.20

if.cont.20:
  %r51 = phi i8 [ 0, %if.then.18 ], [ 0, %if.else.19 ]
  br label %if.cont.16
}

define internal { ptr, i64 } @std.bytes.bytesFromString(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r8 = alloca ptr
  %r14 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = load i64, ptr %r2
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp eq i64 %r5, 0
  br i1 %r6, label %if.then.1, label %if.else.2

if.then.1:
  %r7 = call ptr @gc_alloc_atomic_uninit(i64 1)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = insertvalue { ptr, i64 } undef, ptr %r9, 0
  %r11 = insertvalue { ptr, i64 } %r10, i64 0, 1
  br label %if.cont.3

if.else.2:
  %r12 = load i64, ptr %r4
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 %r12)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = load ptr, ptr %r1
  %r17 = load i64, ptr %r4
  %r18 = getelementptr i8, ptr %r16, i64 8
  %r19 = getelementptr i8, ptr %r15, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr %r19, ptr %r18, i64 %r17, i1 false)
  %r20 = load ptr, ptr %r14
  %r21 = load i64, ptr %r4
  %r22 = insertvalue { ptr, i64 } undef, ptr %r20, 0
  %r23 = insertvalue { ptr, i64 } %r22, i64 %r21, 1
  br label %if.cont.3

if.cont.3:
  %r24 = phi { ptr, i64 } [ %r11, %if.then.1 ], [ %r23, %if.else.2 ]
  ret { ptr, i64 } %r24
}

define internal i64 @std.bytes.bytesGet({ ptr, i64 } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca i64
  %r7 = alloca ptr
  %r9 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, i64 }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r23 = phi i64 [ %r22, %if.cont.10 ]
  ret i64 %r23

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, i64 } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, i64 } %r5, 1
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r2
  %r11 = icmp slt i64 %r10, 0
  br i1 %r11, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r12 = load i64, ptr %r2
  %r13 = load i64, ptr %r9
  %r14 = icmp sge i64 %r12, %r13
  br label %or.end.7

or.end.7:
  %r15 = phi i1 [ true, %match.test.5 ], [ %r14, %or.rhs.6 ]
  br i1 %r15, label %if.then.8, label %if.else.9

if.then.8:
  call void @sdr_panic_len(ptr @.str.15)
  unreachable

if.else.9:
  %r16 = load ptr, ptr %r7
  %r17 = load i64, ptr %r2
  %r18 = getelementptr i8, ptr %r16, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  %r21 = and i64 %r20, 255
  br label %if.cont.10

if.cont.10:
  %r22 = phi i64 [ 0, %panic.after.11 ], [ %r21, %if.else.9 ]
  br label %match.cont.3

panic.after.11:
  br label %if.cont.10
}

define internal i64 @std.bytes.bytesLen({ ptr, i64 } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r4 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  %r2 = load { ptr, i64 }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r6 = phi i64 [ %r5, %match.test.3 ]
  ret i64 %r6

match.fail.2:
  call void @sdr_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, i64 } %r2, 1
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  br label %match.cont.1
}

define internal { ptr, i64 } @std.bytes.bytesNew(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r9 = alloca ptr
  %r15 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca ptr
  %r24 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load i64, ptr %r1
  %r5 = icmp slt i64 %r4, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  call void @sdr_panic_len(ptr @.str.16)
  unreachable

if.else.4:
  %r6 = load i64, ptr %r1
  %r7 = icmp eq i64 %r6, 0
  br i1 %r7, label %if.then.7, label %if.else.8

if.cont.5:
  %r37 = phi { ptr, i64 } [ zeroinitializer, %panic.after.6 ], [ %r36, %if.cont.9 ]
  ret { ptr, i64 } %r37

panic.after.6:
  br label %if.cont.5

if.then.7:
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 1)
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  %r11 = insertvalue { ptr, i64 } undef, ptr %r10, 0
  %r12 = insertvalue { ptr, i64 } %r11, i64 0, 1
  br label %if.cont.9

if.else.8:
  %r13 = load i64, ptr %r1
  %r14 = call ptr @gc_alloc_atomic_uninit(i64 %r13)
  store ptr %r14, ptr %r15
  store i64 0, ptr %r16
  store ptr %r16, ptr %r17
  br label %while.cond.10

if.cont.9:
  %r36 = phi { ptr, i64 } [ %r12, %if.then.7 ], [ %r35, %while.end.12 ]
  br label %if.cont.5

while.cond.10:
  %r18 = load ptr, ptr %r17
  %r19 = load i64, ptr %r18
  %r20 = load i64, ptr %r1
  %r21 = icmp slt i64 %r19, %r20
  br i1 %r21, label %while.body.11, label %while.end.12

while.body.11:
  %r22 = load ptr, ptr %r17
  %r23 = load i64, ptr %r22
  store i64 %r23, ptr %r24
  %r25 = load ptr, ptr %r15
  %r26 = load i64, ptr %r24
  %r27 = trunc i64 0 to i8
  %r28 = getelementptr i8, ptr %r25, i64 %r26
  store i8 %r27, ptr %r28
  %r29 = load ptr, ptr %r17
  %r30 = load i64, ptr %r24
  %r31 = add i64 %r30, 1
  store i64 %r31, ptr %r29
  br label %while.cond.10

while.end.12:
  %r32 = load ptr, ptr %r15
  %r33 = load i64, ptr %r1
  %r34 = insertvalue { ptr, i64 } undef, ptr %r32, 0
  %r35 = insertvalue { ptr, i64 } %r34, i64 %r33, 1
  br label %if.cont.9
}

define internal void @std.bytes.bytesSet({ ptr, i64 } %arg0, i64 %arg1, i64 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca i64
  %r3 = alloca i64
  %r8 = alloca ptr
  %r10 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load { ptr, i64 }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r23 = phi i8 [ %r22, %if.cont.10 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r7 = extractvalue { ptr, i64 } %r6, 0
  store ptr %r7, ptr %r8
  %r9 = extractvalue { ptr, i64 } %r6, 1
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r2
  %r12 = icmp slt i64 %r11, 0
  br i1 %r12, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r13 = load i64, ptr %r2
  %r14 = load i64, ptr %r10
  %r15 = icmp sge i64 %r13, %r14
  br label %or.end.7

or.end.7:
  %r16 = phi i1 [ true, %match.test.5 ], [ %r15, %or.rhs.6 ]
  br i1 %r16, label %if.then.8, label %if.else.9

if.then.8:
  call void @sdr_panic_len(ptr @.str.15)
  unreachable

if.else.9:
  %r17 = load ptr, ptr %r8
  %r18 = load i64, ptr %r2
  %r19 = load i64, ptr %r3
  %r20 = trunc i64 %r19 to i8
  %r21 = getelementptr i8, ptr %r17, i64 %r18
  store i8 %r20, ptr %r21
  br label %if.cont.10

if.cont.10:
  %r22 = phi i8 [ 0, %panic.after.11 ], [ 0, %if.else.9 ]
  br label %match.cont.3

panic.after.11:
  br label %if.cont.10
}

define internal { ptr, i64 } @std.bytes.bytesSlice({ ptr, i64 } %arg0, i64 %arg1, i64 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca i64
  %r3 = alloca i64
  %r8 = alloca ptr
  %r10 = alloca i64
  %r24 = alloca i64
  %r28 = alloca ptr
  %r34 = alloca ptr
  store { ptr, i64 } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load { ptr, i64 }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r47 = phi { ptr, i64 } [ %r46, %if.cont.12 ]
  ret { ptr, i64 } %r47

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r7 = extractvalue { ptr, i64 } %r6, 0
  store ptr %r7, ptr %r8
  %r9 = extractvalue { ptr, i64 } %r6, 1
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r2
  %r12 = icmp slt i64 %r11, 0
  br i1 %r12, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r13 = load i64, ptr %r3
  %r14 = load i64, ptr %r2
  %r15 = icmp slt i64 %r13, %r14
  br label %or.end.7

or.end.7:
  %r16 = phi i1 [ true, %match.test.5 ], [ %r15, %or.rhs.6 ]
  br i1 %r16, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r17 = load i64, ptr %r3
  %r18 = load i64, ptr %r10
  %r19 = icmp sgt i64 %r17, %r18
  br label %or.end.9

or.end.9:
  %r20 = phi i1 [ true, %or.end.7 ], [ %r19, %or.rhs.8 ]
  br i1 %r20, label %if.then.10, label %if.else.11

if.then.10:
  call void @sdr_panic_len(ptr @.str.17)
  unreachable

if.else.11:
  %r21 = load i64, ptr %r3
  %r22 = load i64, ptr %r2
  %r23 = sub i64 %r21, %r22
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 0
  br i1 %r26, label %if.then.14, label %if.else.15

if.cont.12:
  %r46 = phi { ptr, i64 } [ zeroinitializer, %panic.after.13 ], [ %r45, %if.cont.16 ]
  br label %match.cont.3

panic.after.13:
  br label %if.cont.12

if.then.14:
  %r27 = call ptr @gc_alloc_atomic_uninit(i64 1)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r28
  %r30 = insertvalue { ptr, i64 } undef, ptr %r29, 0
  %r31 = insertvalue { ptr, i64 } %r30, i64 0, 1
  br label %if.cont.16

if.else.15:
  %r32 = load i64, ptr %r24
  %r33 = call ptr @gc_alloc_atomic_uninit(i64 %r32)
  store ptr %r33, ptr %r34
  %r35 = load ptr, ptr %r34
  %r36 = load ptr, ptr %r8
  %r37 = load i64, ptr %r2
  %r38 = load i64, ptr %r24
  %r39 = getelementptr i8, ptr %r35, i64 0
  %r40 = getelementptr i8, ptr %r36, i64 %r37
  call void @llvm.memmove.p0.p0.i64(ptr %r39, ptr %r40, i64 %r38, i1 false)
  %r41 = load ptr, ptr %r34
  %r42 = load i64, ptr %r24
  %r43 = insertvalue { ptr, i64 } undef, ptr %r41, 0
  %r44 = insertvalue { ptr, i64 } %r43, i64 %r42, 1
  br label %if.cont.16

if.cont.16:
  %r45 = phi { ptr, i64 } [ %r31, %if.then.14 ], [ %r44, %if.else.15 ]
  br label %if.cont.12
}

define internal ptr @std.bytes.bytesSliceToString({ ptr, i64 } %arg0, i64 %arg1, i64 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca i64
  %r3 = alloca i64
  %r8 = alloca ptr
  %r10 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load { ptr, i64 }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r34 = phi ptr [ %r33, %if.cont.12 ]
  ret ptr %r34

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r7 = extractvalue { ptr, i64 } %r6, 0
  store ptr %r7, ptr %r8
  %r9 = extractvalue { ptr, i64 } %r6, 1
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r2
  %r12 = icmp slt i64 %r11, 0
  br i1 %r12, label %or.end.7, label %or.rhs.6

or.rhs.6:
  %r13 = load i64, ptr %r3
  %r14 = icmp slt i64 %r13, 0
  br label %or.end.7

or.end.7:
  %r15 = phi i1 [ true, %match.test.5 ], [ %r14, %or.rhs.6 ]
  br i1 %r15, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r16 = load i64, ptr %r2
  %r17 = load i64, ptr %r10
  %r18 = load i64, ptr %r3
  %r19 = sub i64 %r17, %r18
  %r20 = icmp sgt i64 %r16, %r19
  br label %or.end.9

or.end.9:
  %r21 = phi i1 [ true, %or.end.7 ], [ %r20, %or.rhs.8 ]
  br i1 %r21, label %if.then.10, label %if.else.11

if.then.10:
  call void @sdr_panic_len(ptr @.str.17)
  unreachable

if.else.11:
  %r22 = load i64, ptr %r3
  %r23 = icmp eq i64 %r22, 0
  br i1 %r23, label %if.then.14, label %if.else.15

if.cont.12:
  %r33 = phi ptr [ null, %panic.after.13 ], [ %r32, %if.cont.16 ]
  br label %match.cont.3

panic.after.13:
  br label %if.cont.12

if.then.14:
  br label %if.cont.16

if.else.15:
  %r24 = load ptr, ptr %r8
  %r25 = load i64, ptr %r2
  %r26 = getelementptr i8, ptr %r24, i64 %r25
  %r27 = load i64, ptr %r3
  %r28 = add i64 %r27, 9
  %r29 = call ptr @gc_alloc_atomic_uninit(i64 %r28)
  store i64 %r27, ptr %r29
  %r30 = getelementptr i8, ptr %r29, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r30, ptr %r26, i64 %r27, i1 false)
  %r31 = getelementptr i8, ptr %r30, i64 %r27
  store i8 0, ptr %r31
  br label %if.cont.16

if.cont.16:
  %r32 = phi ptr [ @.str.18, %if.then.14 ], [ %r29, %if.else.15 ]
  br label %if.cont.12
}

define internal ptr @std.bytes.bytesToString({ ptr, i64 } %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r4 = alloca ptr
  %r6 = alloca i64
  store { ptr, i64 } %arg0, ptr %r1
  %r2 = load { ptr, i64 }, ptr %r1
  br label %match.test.3

match.cont.1:
  %r13 = phi ptr [ %r10, %match.test.3 ]
  ret ptr %r13

match.fail.2:
  call void @sdr_match_fail()
  unreachable

match.test.3:
  %r3 = extractvalue { ptr, i64 } %r2, 0
  store ptr %r3, ptr %r4
  %r5 = extractvalue { ptr, i64 } %r2, 1
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r4
  %r8 = load i64, ptr %r6
  %r9 = add i64 %r8, 9
  %r10 = call ptr @gc_alloc_atomic_uninit(i64 %r9)
  store i64 %r8, ptr %r10
  %r11 = getelementptr i8, ptr %r10, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r11, ptr %r7, i64 %r8, i1 false)
  %r12 = getelementptr i8, ptr %r11, i64 %r8
  store i8 0, ptr %r12
  br label %match.cont.1
}

define internal void @"std.bytes.bytesWithPtr_$V$"({ ptr, i64 } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, i64 }
  %r2 = alloca ptr
  %r7 = alloca ptr
  %r9 = alloca i64
  %r16 = alloca i8
  %r18 = alloca ptr
  %r20 = alloca ptr
  store { ptr, i64 } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, i64 }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r22 = phi i8 [ %r21, %match.test.5 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, i64 } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, i64 } %r5, 1
  store i64 %r8, ptr %r9
  %r10 = load ptr, ptr %r2
  %r11 = load ptr, ptr %r7
  %r12 = load i64, ptr %r9
  %r13 = getelementptr inbounds { ptr, ptr }, ptr %r10, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr, ptr }, ptr %r10, i32 0, i32 0
  %r15 = load ptr, ptr %r14
  call void %r15(ptr %r11, i64 %r12, ptr %r13)
  store i8 0, ptr %r16
  %r17 = load ptr, ptr %r7
  store ptr %r17, ptr %r18
  call void @sdr_bench_black_box_mem(ptr %r18)
  %r19 = load ptr, ptr %r18
  store ptr %r19, ptr %r20
  %r21 = load i8, ptr %r16
  br label %match.cont.3
}

define internal i1 @std.char.isAlpha(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  %r4 = alloca i64
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i64
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp sge i64 %r5, 65
  br i1 %r6, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r7 = load i64, ptr %r4
  %r8 = icmp sle i64 %r7, 90
  br label %and.end.2

and.end.2:
  %r9 = phi i1 [ false, %entry ], [ %r8, %and.rhs.1 ]
  br i1 %r9, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r10 = load i64, ptr %r4
  %r11 = icmp sge i64 %r10, 97
  br i1 %r11, label %and.rhs.5, label %and.end.6

or.end.4:
  %r15 = phi i1 [ true, %and.end.2 ], [ %r14, %and.end.6 ]
  ret i1 %r15

and.rhs.5:
  %r12 = load i64, ptr %r4
  %r13 = icmp sle i64 %r12, 122
  br label %and.end.6

and.end.6:
  %r14 = phi i1 [ false, %or.rhs.3 ], [ %r13, %and.rhs.5 ]
  br label %or.end.4
}

define internal i1 @std.char.isAlphaByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 90
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i64, ptr %r1
  %r8 = icmp sge i64 %r7, 97
  br i1 %r8, label %and.rhs.5, label %and.end.6

or.end.4:
  %r12 = phi i1 [ true, %and.end.2 ], [ %r11, %and.end.6 ]
  ret i1 %r12

and.rhs.5:
  %r9 = load i64, ptr %r1
  %r10 = icmp sle i64 %r9, 122
  br label %and.end.6

and.end.6:
  %r11 = phi i1 [ false, %or.rhs.3 ], [ %r10, %and.rhs.5 ]
  br label %or.end.4
}

define internal i1 @std.char.isAlphaNumByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 90
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i64, ptr %r1
  %r8 = icmp sge i64 %r7, 97
  br i1 %r8, label %and.rhs.5, label %and.end.6

or.end.4:
  %r12 = phi i1 [ true, %and.end.2 ], [ %r11, %and.end.6 ]
  br i1 %r12, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r9 = load i64, ptr %r1
  %r10 = icmp sle i64 %r9, 122
  br label %and.end.6

and.end.6:
  %r11 = phi i1 [ false, %or.rhs.3 ], [ %r10, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r13 = load i64, ptr %r1
  %r14 = icmp sge i64 %r13, 48
  br i1 %r14, label %and.rhs.9, label %and.end.10

or.end.8:
  %r18 = phi i1 [ true, %or.end.4 ], [ %r17, %and.end.10 ]
  ret i1 %r18

and.rhs.9:
  %r15 = load i64, ptr %r1
  %r16 = icmp sle i64 %r15, 57
  br label %and.end.10

and.end.10:
  %r17 = phi i1 [ false, %or.rhs.7 ], [ %r16, %and.rhs.9 ]
  br label %or.end.8
}

define internal i1 @std.char.isDigit(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  %r4 = alloca i64
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i64
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp sge i64 %r5, 48
  br i1 %r6, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r7 = load i64, ptr %r4
  %r8 = icmp sle i64 %r7, 57
  br label %and.end.2

and.end.2:
  %r9 = phi i1 [ false, %entry ], [ %r8, %and.rhs.1 ]
  ret i1 %r9
}

define internal i1 @std.char.isDigitByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 48
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 57
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isIdentContByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 90
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i64, ptr %r1
  %r8 = icmp sge i64 %r7, 97
  br i1 %r8, label %and.rhs.5, label %and.end.6

or.end.4:
  %r12 = phi i1 [ true, %and.end.2 ], [ %r11, %and.end.6 ]
  br i1 %r12, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r9 = load i64, ptr %r1
  %r10 = icmp sle i64 %r9, 122
  br label %and.end.6

and.end.6:
  %r11 = phi i1 [ false, %or.rhs.3 ], [ %r10, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r13 = load i64, ptr %r1
  %r14 = icmp sge i64 %r13, 48
  br i1 %r14, label %and.rhs.9, label %and.end.10

or.end.8:
  %r18 = phi i1 [ true, %or.end.4 ], [ %r17, %and.end.10 ]
  br i1 %r18, label %or.end.12, label %or.rhs.11

and.rhs.9:
  %r15 = load i64, ptr %r1
  %r16 = icmp sle i64 %r15, 57
  br label %and.end.10

and.end.10:
  %r17 = phi i1 [ false, %or.rhs.7 ], [ %r16, %and.rhs.9 ]
  br label %or.end.8

or.rhs.11:
  %r19 = load i64, ptr %r1
  %r20 = icmp eq i64 %r19, 95
  br label %or.end.12

or.end.12:
  %r21 = phi i1 [ true, %or.end.8 ], [ %r20, %or.rhs.11 ]
  ret i1 %r21
}

define internal i1 @std.char.isIdentStartByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 90
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i64, ptr %r1
  %r8 = icmp sge i64 %r7, 97
  br i1 %r8, label %and.rhs.5, label %and.end.6

or.end.4:
  %r12 = phi i1 [ true, %and.end.2 ], [ %r11, %and.end.6 ]
  br i1 %r12, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r9 = load i64, ptr %r1
  %r10 = icmp sle i64 %r9, 122
  br label %and.end.6

and.end.6:
  %r11 = phi i1 [ false, %or.rhs.3 ], [ %r10, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r13 = load i64, ptr %r1
  %r14 = icmp eq i64 %r13, 95
  br label %or.end.8

or.end.8:
  %r15 = phi i1 [ true, %or.end.4 ], [ %r14, %or.rhs.7 ]
  ret i1 %r15
}

define internal i1 @std.char.isLowerByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 97
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 122
  br label %and.end.2

and.end.2:
  %r6 = phi i1 [ false, %entry ], [ %r5, %and.rhs.1 ]
  ret i1 %r6
}

define internal i1 @std.char.isSpace(i8 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i8
  %r4 = alloca i64
  store i8 %arg0, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = zext i8 %r2 to i64
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp eq i64 %r5, 32
  br i1 %r6, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r7 = load i64, ptr %r4
  %r8 = icmp eq i64 %r7, 9
  br label %or.end.2

or.end.2:
  %r9 = phi i1 [ true, %entry ], [ %r8, %or.rhs.1 ]
  br i1 %r9, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r10 = load i64, ptr %r4
  %r11 = icmp eq i64 %r10, 10
  br label %or.end.4

or.end.4:
  %r12 = phi i1 [ true, %or.end.2 ], [ %r11, %or.rhs.3 ]
  br i1 %r12, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r13 = load i64, ptr %r4
  %r14 = icmp eq i64 %r13, 13
  br label %or.end.6

or.end.6:
  %r15 = phi i1 [ true, %or.end.4 ], [ %r14, %or.rhs.5 ]
  ret i1 %r15
}

define internal i1 @std.char.isSpaceByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp eq i64 %r2, 32
  br i1 %r3, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp eq i64 %r4, 9
  br label %or.end.2

or.end.2:
  %r6 = phi i1 [ true, %entry ], [ %r5, %or.rhs.1 ]
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = load i64, ptr %r1
  %r8 = icmp eq i64 %r7, 10
  br label %or.end.4

or.end.4:
  %r9 = phi i1 [ true, %or.end.2 ], [ %r8, %or.rhs.3 ]
  br i1 %r9, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r10 = load i64, ptr %r1
  %r11 = icmp eq i64 %r10, 13
  br label %or.end.6

or.end.6:
  %r12 = phi i1 [ true, %or.end.4 ], [ %r11, %or.rhs.5 ]
  ret i1 %r12
}

define internal i1 @std.char.isUpperByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sge i64 %r2, 65
  br i1 %r3, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r4 = load i64, ptr %r1
  %r5 = icmp sle i64 %r4, 90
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
  %r13 = alloca ptr
  %r16 = alloca ptr
  store ptr %arg0, ptr %r1
  store double %arg1, ptr %r2
  store ptr %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 0
  %r8 = load i32, ptr %r7
  switch i32 %r8, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r27 = phi double [ %r9, %sw.arm.4 ], [ %r26, %sw.arm.5 ]
  ret double %r27

sw.arm.4:
  %r9 = load double, ptr %r2
  br label %sw.cont.3

sw.arm.5:
  %r10 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 1
  %r11 = getelementptr inbounds { ptr, ptr }, ptr %r10, i32 0, i32 0
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = getelementptr inbounds { ptr, ptr }, ptr %r10, i32 0, i32 1
  %r15 = load ptr, ptr %r14
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = load ptr, ptr %r3
  %r19 = load double, ptr %r2
  %r20 = load ptr, ptr %r13
  %r21 = getelementptr inbounds { ptr, ptr }, ptr %r18, i32 0, i32 1
  %r22 = getelementptr inbounds { ptr, ptr }, ptr %r18, i32 0, i32 0
  %r23 = load ptr, ptr %r22
  %r24 = call double %r23(double %r19, ptr %r20, ptr %r21)
  %r25 = load ptr, ptr %r3
  %r26 = tail call double @std.list.listFold_Shape_Float(ptr %r17, double %r24, ptr %r25, ptr null)
  br label %sw.cont.3

sw.fail.6:
  call void @sdr_match_fail()
  unreachable
}

define internal ptr @std.list.listMap_Shape_Int(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  store ptr @.adt.tag.0, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = load ptr, ptr %r2
  %r8 = load ptr, ptr %r5
  %r9 = tail call ptr @std.list.mapLoop_Shape_Int(ptr %r6, ptr %r7, ptr %r8, ptr null)
  ret ptr %r9
}

define internal ptr @std.list.listRev_Int(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  store ptr @.adt.tag.0, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = load ptr, ptr %r4
  %r7 = tail call ptr @std.list.revLoop_Int(ptr %r5, ptr %r6, ptr null)
  ret ptr %r7
}

define internal ptr @std.list.listRev_String(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  store ptr @.adt.tag.0, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = load ptr, ptr %r4
  %r7 = tail call ptr @std.list.revLoop_String(ptr %r5, ptr %r6, ptr null)
  ret ptr %r7
}

define internal ptr @std.list.mapLoop_Shape_Int(ptr %arg0, ptr %arg1, ptr %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca ptr
  %r26 = alloca i64
  %r34 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  store ptr %arg2, ptr %r3
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 0
  %r8 = load i32, ptr %r7
  switch i32 %r8, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r39 = phi ptr [ %r12, %sw.arm.4 ], [ %r38, %sw.arm.5 ]
  ret ptr %r39

sw.arm.4:
  store ptr @.adt.tag.0, ptr %r9
  %r10 = load ptr, ptr %r3
  %r11 = load ptr, ptr %r9
  %r12 = tail call ptr @std.list.revLoop_Int(ptr %r10, ptr %r11, ptr null)
  br label %sw.cont.3

sw.arm.5:
  %r13 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 1
  %r14 = getelementptr inbounds { ptr, ptr }, ptr %r13, i32 0, i32 0
  %r15 = load ptr, ptr %r14
  store ptr %r15, ptr %r16
  %r17 = getelementptr inbounds { ptr, ptr }, ptr %r13, i32 0, i32 1
  %r18 = load ptr, ptr %r17
  store ptr %r18, ptr %r19
  %r20 = load ptr, ptr %r2
  %r21 = load ptr, ptr %r16
  %r22 = getelementptr inbounds { ptr, ptr }, ptr %r20, i32 0, i32 1
  %r23 = getelementptr inbounds { ptr, ptr }, ptr %r20, i32 0, i32 0
  %r24 = load ptr, ptr %r23
  %r25 = call i64 %r24(ptr %r21, ptr %r22)
  store i64 %r25, ptr %r26
  %r27 = load i64, ptr %r26
  %r28 = load ptr, ptr %r3
  %r29 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 67108892, i64 24, i64 4)
  %r30 = getelementptr inbounds { i32, [2 x i64] }, ptr %r29, i32 0, i32 0
  store i32 1, ptr %r30
  %r31 = getelementptr inbounds { i32, [2 x i64] }, ptr %r29, i32 0, i32 1
  %r32 = getelementptr inbounds { i64, ptr }, ptr %r31, i32 0, i32 0
  store i64 %r27, ptr %r32
  %r33 = getelementptr inbounds { i64, ptr }, ptr %r31, i32 0, i32 1
  store ptr %r28, ptr %r33
  store ptr %r29, ptr %r34
  %r35 = load ptr, ptr %r19
  %r36 = load ptr, ptr %r2
  %r37 = load ptr, ptr %r34
  %r38 = tail call ptr @std.list.mapLoop_Shape_Int(ptr %r35, ptr %r36, ptr %r37, ptr null)
  br label %sw.cont.3

sw.fail.6:
  call void @sdr_match_fail()
  unreachable
}

define internal ptr @std.list.revLoop_Int(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r12 = alloca i64
  %r15 = alloca ptr
  %r23 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 0
  %r7 = load i32, ptr %r6
  switch i32 %r7, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r27 = phi ptr [ %r8, %sw.arm.4 ], [ %r26, %sw.arm.5 ]
  ret ptr %r27

sw.arm.4:
  %r8 = load ptr, ptr %r2
  br label %sw.cont.3

sw.arm.5:
  %r9 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 1
  %r10 = getelementptr inbounds { i64, ptr }, ptr %r9, i32 0, i32 0
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r12
  %r13 = getelementptr inbounds { i64, ptr }, ptr %r9, i32 0, i32 1
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load i64, ptr %r12
  %r17 = load ptr, ptr %r2
  %r18 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 67108892, i64 24, i64 4)
  %r19 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 0
  store i32 1, ptr %r19
  %r20 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 1
  %r21 = getelementptr inbounds { i64, ptr }, ptr %r20, i32 0, i32 0
  store i64 %r16, ptr %r21
  %r22 = getelementptr inbounds { i64, ptr }, ptr %r20, i32 0, i32 1
  store ptr %r17, ptr %r22
  store ptr %r18, ptr %r23
  %r24 = load ptr, ptr %r15
  %r25 = load ptr, ptr %r23
  %r26 = tail call ptr @std.list.revLoop_Int(ptr %r24, ptr %r25, ptr null)
  br label %sw.cont.3

sw.fail.6:
  call void @sdr_match_fail()
  unreachable
}

define internal ptr @std.list.revLoop_String(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r12 = alloca ptr
  %r15 = alloca ptr
  %r23 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 0
  %r7 = load i32, ptr %r6
  switch i32 %r7, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r27 = phi ptr [ %r8, %sw.arm.4 ], [ %r26, %sw.arm.5 ]
  ret ptr %r27

sw.arm.4:
  %r8 = load ptr, ptr %r2
  br label %sw.cont.3

sw.arm.5:
  %r9 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 1
  %r10 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 0
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r13 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 1
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r12
  %r17 = load ptr, ptr %r2
  %r18 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r19 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 0
  store i32 1, ptr %r19
  %r20 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 1
  %r21 = getelementptr inbounds { ptr, ptr }, ptr %r20, i32 0, i32 0
  store ptr %r16, ptr %r21
  %r22 = getelementptr inbounds { ptr, ptr }, ptr %r20, i32 0, i32 1
  store ptr %r17, ptr %r22
  store ptr %r18, ptr %r23
  %r24 = load ptr, ptr %r15
  %r25 = load ptr, ptr %r23
  %r26 = tail call ptr @std.list.revLoop_String(ptr %r24, ptr %r25, ptr null)
  br label %sw.cont.3

sw.fail.6:
  call void @sdr_match_fail()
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
  %r3 = phi ptr [ @.str.19, %if.then.1 ], [ @.str.20, %if.else.2 ]
  ret ptr %r3
}

define internal ptr @std.str.floatToHex16(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  store double %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load double, ptr %r1
  %r5 = bitcast double %r4 to i64
  %r6 = tail call ptr @std.str.i64ToHex16(i64 %r5, ptr null)
  ret ptr %r6
}

define internal ptr @std.str.floatToStr(double %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca double
  %r5 = alloca ptr
  %r10 = alloca i64
  store double %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = call ptr @gc_alloc_atomic_uninit(i64 64)
  store ptr %r4, ptr %r5
  %r6 = load double, ptr %r1
  %r7 = load ptr, ptr %r5
  call void @gc_enter_blocking_capture()
  %r8 = call i32 @sdr_fmt_f64(double %r6, ptr %r7, i32 64)
  call void @gc_leave_blocking()
  %r9 = sext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r5
  %r12 = load i64, ptr %r10
  %r13 = add i64 %r12, 9
  %r14 = call ptr @gc_alloc_atomic_uninit(i64 %r13)
  store i64 %r12, ptr %r14
  %r15 = getelementptr i8, ptr %r14, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r15, ptr %r11, i64 %r12, i1 false)
  %r16 = getelementptr i8, ptr %r15, i64 %r12
  store i8 0, ptr %r16
  ret ptr %r14
}

define internal i64 @std.str.hexDigitByte(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 10
  br i1 %r3, label %if.then.1, label %if.else.2

if.then.1:
  %r4 = load i64, ptr %r1
  %r5 = add i64 48, %r4
  br label %if.cont.3

if.else.2:
  %r6 = load i64, ptr %r1
  %r7 = add i64 55, %r6
  br label %if.cont.3

if.cont.3:
  %r8 = phi i64 [ %r5, %if.then.1 ], [ %r7, %if.else.2 ]
  ret i64 %r8
}

define internal ptr @std.str.i32ToStr(i32 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i32
  %r6 = alloca i64
  %r9 = alloca i64
  %r14 = alloca i64
  %r18 = alloca ptr
  %r20 = alloca ptr
  %r23 = alloca ptr
  %r30 = alloca { ptr, ptr, ptr }
  store i32 %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load i32, ptr %r1
  %r5 = sext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp eq i64 %r7, 0
  br i1 %r8, label %if.then.3, label %if.else.4

if.then.3:
  br label %if.cont.5

if.else.4:
  store i64 32, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp slt i64 %r10, 32
  br i1 %r11, label %if.then.6, label %if.else.7

if.cont.5:
  %r41 = phi ptr [ @.str.21, %if.then.3 ], [ %r38, %if.cont.8 ]
  ret ptr %r41

if.then.6:
  br label %if.cont.8

if.else.7:
  %r12 = load i64, ptr %r9
  br label %if.cont.8

if.cont.8:
  %r13 = phi i64 [ 32, %if.then.6 ], [ %r12, %if.else.7 ]
  store i64 %r13, ptr %r14
  %r15 = load i64, ptr %r14
  %r16 = call ptr @gc_alloc_atomic_uninit(i64 %r15)
  %r17 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r16, ptr %r17
  store ptr %r17, ptr %r18
  %r19 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r19
  store ptr %r19, ptr %r20
  %r21 = load i64, ptr %r14
  %r22 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r21, ptr %r22
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r18
  %r25 = load ptr, ptr %r20
  %r26 = load ptr, ptr %r23
  %r27 = insertvalue { ptr, ptr, ptr } undef, ptr %r24, 0
  %r28 = insertvalue { ptr, ptr, ptr } %r27, ptr %r25, 1
  %r29 = insertvalue { ptr, ptr, ptr } %r28, ptr %r26, 2
  store { ptr, ptr, ptr } %r29, ptr %r30
  %r31 = load { ptr, ptr, ptr }, ptr %r30
  %r32 = load i64, ptr %r6
  call void @std.buf.bufPushInt({ ptr, ptr, ptr } %r31, i64 %r32, ptr null)
  %r33 = load ptr, ptr %r18
  %r34 = load ptr, ptr %r33
  %r35 = load ptr, ptr %r20
  %r36 = load i64, ptr %r35
  %r37 = add i64 %r36, 9
  %r38 = call ptr @gc_alloc_atomic_uninit(i64 %r37)
  store i64 %r36, ptr %r38
  %r39 = getelementptr i8, ptr %r38, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r39, ptr %r34, i64 %r36, i1 false)
  %r40 = getelementptr i8, ptr %r39, i64 %r36
  store i8 0, ptr %r40
  br label %if.cont.5
}

define internal ptr @std.str.i64ToHex16(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r4 = alloca { { i64, ptr }, { i64, i64 }, { i64, i64 } }
  %r14 = alloca i64
  %r19 = alloca i64
  %r22 = alloca ptr
  %r23 = alloca ptr
  %r25 = alloca ptr
  %r32 = alloca { ptr, ptr, ptr }
  %r34 = alloca i64
  %r35 = alloca ptr
  %r43 = alloca i64
  %r49 = alloca i64
  %r57 = alloca i64
  %r61 = alloca i64
  store i64 %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r4, i32 0, i32 0
  %r6 = getelementptr inbounds { i64, ptr }, ptr %r5, i32 0, i32 1
  %r7 = getelementptr i8, ptr %r6, i64 -8
  store i64 0, ptr %r7
  %r8 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r4, i32 0, i32 1
  %r9 = getelementptr inbounds { i64, i64 }, ptr %r8, i32 0, i32 1
  %r10 = getelementptr i8, ptr %r9, i64 -8
  store i64 0, ptr %r10
  %r11 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r4, i32 0, i32 2
  %r12 = getelementptr inbounds { i64, i64 }, ptr %r11, i32 0, i32 1
  %r13 = getelementptr i8, ptr %r12, i64 -8
  store i64 0, ptr %r13
  store i64 32, ptr %r14
  %r15 = load i64, ptr %r14
  %r16 = icmp slt i64 %r15, 32
  br i1 %r16, label %if.then.3, label %if.else.4

if.then.3:
  br label %if.cont.5

if.else.4:
  %r17 = load i64, ptr %r14
  br label %if.cont.5

if.cont.5:
  %r18 = phi i64 [ 32, %if.then.3 ], [ %r17, %if.else.4 ]
  store i64 %r18, ptr %r19
  %r20 = load i64, ptr %r19
  %r21 = call ptr @gc_alloc_atomic_uninit(i64 %r20)
  store ptr %r21, ptr %r6
  store ptr %r6, ptr %r22
  store i64 0, ptr %r9
  store ptr %r9, ptr %r23
  %r24 = load i64, ptr %r19
  store i64 %r24, ptr %r12
  store ptr %r12, ptr %r25
  %r26 = load ptr, ptr %r22
  %r27 = load ptr, ptr %r23
  %r28 = load ptr, ptr %r25
  %r29 = insertvalue { ptr, ptr, ptr } undef, ptr %r26, 0
  %r30 = insertvalue { ptr, ptr, ptr } %r29, ptr %r27, 1
  %r31 = insertvalue { ptr, ptr, ptr } %r30, ptr %r28, 2
  store { ptr, ptr, ptr } %r31, ptr %r32
  %r33 = load { ptr, ptr, ptr }, ptr %r32
  call void @"$gs$borrow$0$std.buf.bufPushStr"({ ptr, ptr, ptr } %r33, ptr @.str.22, ptr null)
  store i64 60, ptr %r34
  store ptr %r34, ptr %r35
  br label %while.cond.6

while.cond.6:
  %r36 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r37 = icmp ne i32 %r36, 0
  br i1 %r37, label %gc.sp.slow.9, label %gc.sp.cont.10

while.body.7:
  %r41 = load ptr, ptr %r35
  %r42 = load i64, ptr %r41
  store i64 %r42, ptr %r43
  %r44 = load i64, ptr %r1
  %r45 = load i64, ptr %r43
  %r46 = and i64 %r45, 63
  %r47 = lshr i64 %r44, %r46
  %r48 = and i64 %r47, 15
  store i64 %r48, ptr %r49
  %r50 = load i64, ptr %r49
  %r51 = icmp slt i64 %r50, 10
  br i1 %r51, label %if.then.11, label %if.else.12

while.end.8:
  %r74 = load ptr, ptr %r22
  %r75 = load ptr, ptr %r74
  %r76 = load ptr, ptr %r23
  %r77 = load i64, ptr %r76
  %r78 = add i64 %r77, 9
  %r79 = call ptr @gc_alloc_atomic_uninit(i64 %r78)
  store i64 %r77, ptr %r79
  %r80 = getelementptr i8, ptr %r79, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r80, ptr %r75, i64 %r77, i1 false)
  %r81 = getelementptr i8, ptr %r80, i64 %r77
  store i8 0, ptr %r81
  ret ptr %r79

gc.sp.slow.9:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.10

gc.sp.cont.10:
  %r38 = load ptr, ptr %r35
  %r39 = load i64, ptr %r38
  %r40 = icmp sge i64 %r39, 0
  br i1 %r40, label %while.body.7, label %while.end.8

if.then.11:
  %r52 = load i64, ptr %r49
  %r53 = add i64 48, %r52
  br label %if.cont.13

if.else.12:
  %r54 = load i64, ptr %r49
  %r55 = add i64 55, %r54
  br label %if.cont.13

if.cont.13:
  %r56 = phi i64 [ %r53, %if.then.11 ], [ %r55, %if.else.12 ]
  store i64 %r56, ptr %r57
  %r58 = load { ptr, ptr, ptr }, ptr %r32
  call void @"$gs$borrow$0$std.buf.ensureExtra"({ ptr, ptr, ptr } %r58, i64 1, ptr null)
  %r59 = load ptr, ptr %r23
  %r60 = load i64, ptr %r59
  store i64 %r60, ptr %r61
  %r62 = load ptr, ptr %r22
  %r63 = load ptr, ptr %r62
  %r64 = load i64, ptr %r61
  %r65 = load i64, ptr %r57
  %r66 = trunc i64 %r65 to i8
  %r67 = getelementptr i8, ptr %r63, i64 %r64
  store i8 %r66, ptr %r67
  %r68 = load ptr, ptr %r23
  %r69 = load i64, ptr %r61
  %r70 = add i64 %r69, 1
  store i64 %r70, ptr %r68
  %r71 = load ptr, ptr %r35
  %r72 = load i64, ptr %r43
  %r73 = sub i64 %r72, 4
  store i64 %r73, ptr %r71
  br label %while.cond.6
}

define internal ptr @std.str.i64ToStr(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r6 = alloca i64
  %r11 = alloca i64
  %r15 = alloca ptr
  %r17 = alloca ptr
  %r20 = alloca ptr
  %r27 = alloca { ptr, ptr, ptr }
  store i64 %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load i64, ptr %r1
  %r5 = icmp eq i64 %r4, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  br label %if.cont.5

if.else.4:
  store i64 32, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp slt i64 %r7, 32
  br i1 %r8, label %if.then.6, label %if.else.7

if.cont.5:
  %r38 = phi ptr [ @.str.21, %if.then.3 ], [ %r35, %if.cont.8 ]
  ret ptr %r38

if.then.6:
  br label %if.cont.8

if.else.7:
  %r9 = load i64, ptr %r6
  br label %if.cont.8

if.cont.8:
  %r10 = phi i64 [ 32, %if.then.6 ], [ %r9, %if.else.7 ]
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 %r12)
  %r14 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r13, ptr %r14
  store ptr %r14, ptr %r15
  %r16 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r16
  store ptr %r16, ptr %r17
  %r18 = load i64, ptr %r11
  %r19 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r18, ptr %r19
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r15
  %r22 = load ptr, ptr %r17
  %r23 = load ptr, ptr %r20
  %r24 = insertvalue { ptr, ptr, ptr } undef, ptr %r21, 0
  %r25 = insertvalue { ptr, ptr, ptr } %r24, ptr %r22, 1
  %r26 = insertvalue { ptr, ptr, ptr } %r25, ptr %r23, 2
  store { ptr, ptr, ptr } %r26, ptr %r27
  %r28 = load { ptr, ptr, ptr }, ptr %r27
  %r29 = load i64, ptr %r1
  call void @std.buf.bufPushInt({ ptr, ptr, ptr } %r28, i64 %r29, ptr null)
  %r30 = load ptr, ptr %r15
  %r31 = load ptr, ptr %r30
  %r32 = load ptr, ptr %r17
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r33, 9
  %r35 = call ptr @gc_alloc_atomic_uninit(i64 %r34)
  store i64 %r33, ptr %r35
  %r36 = getelementptr i8, ptr %r35, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr %r31, i64 %r33, i1 false)
  %r37 = getelementptr i8, ptr %r36, i64 %r33
  store i8 0, ptr %r37
  br label %if.cont.5
}

define internal ptr @std.str.intToStr(i64 %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca i64
  %r6 = alloca i64
  %r11 = alloca i64
  %r15 = alloca ptr
  %r17 = alloca ptr
  %r20 = alloca ptr
  %r27 = alloca { ptr, ptr, ptr }
  store i64 %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load i64, ptr %r1
  %r5 = icmp eq i64 %r4, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  br label %if.cont.5

if.else.4:
  store i64 32, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp slt i64 %r7, 32
  br i1 %r8, label %if.then.6, label %if.else.7

if.cont.5:
  %r38 = phi ptr [ @.str.21, %if.then.3 ], [ %r35, %if.cont.8 ]
  ret ptr %r38

if.then.6:
  br label %if.cont.8

if.else.7:
  %r9 = load i64, ptr %r6
  br label %if.cont.8

if.cont.8:
  %r10 = phi i64 [ 32, %if.then.6 ], [ %r9, %if.else.7 ]
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 %r12)
  %r14 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r13, ptr %r14
  store ptr %r14, ptr %r15
  %r16 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r16
  store ptr %r16, ptr %r17
  %r18 = load i64, ptr %r11
  %r19 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r18, ptr %r19
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r15
  %r22 = load ptr, ptr %r17
  %r23 = load ptr, ptr %r20
  %r24 = insertvalue { ptr, ptr, ptr } undef, ptr %r21, 0
  %r25 = insertvalue { ptr, ptr, ptr } %r24, ptr %r22, 1
  %r26 = insertvalue { ptr, ptr, ptr } %r25, ptr %r23, 2
  store { ptr, ptr, ptr } %r26, ptr %r27
  %r28 = load { ptr, ptr, ptr }, ptr %r27
  %r29 = load i64, ptr %r1
  call void @std.buf.bufPushInt({ ptr, ptr, ptr } %r28, i64 %r29, ptr null)
  %r30 = load ptr, ptr %r15
  %r31 = load ptr, ptr %r30
  %r32 = load ptr, ptr %r17
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r33, 9
  %r35 = call ptr @gc_alloc_atomic_uninit(i64 %r34)
  store i64 %r33, ptr %r35
  %r36 = getelementptr i8, ptr %r35, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr %r31, i64 %r33, i1 false)
  %r37 = getelementptr i8, ptr %r36, i64 %r33
  store i8 0, ptr %r37
  br label %if.cont.5
}

define internal { i32, double, ptr } @std.str.parseFloat(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r6 = alloca ptr
  %r9 = alloca i64
  %r15 = alloca ptr
  %r23 = alloca i64
  %r31 = alloca i64
  %r32 = alloca ptr
  %r48 = alloca i64
  %r63 = alloca i64
  %r64 = alloca ptr
  %r99 = alloca i64
  %r115 = alloca i1
  %r177 = alloca i64
  %r178 = alloca ptr
  %r194 = alloca i64
  %r213 = alloca i1
  %r241 = alloca i1
  %r243 = alloca ptr
  %r250 = alloca double
  %r264 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @std.str.strTrim(ptr %r4, ptr null)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r6
  %r8 = load i64, ptr %r7
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp eq i64 %r10, 0
  br i1 %r11, label %if.then.3, label %if.else.4

if.then.3:
  %r12 = insertvalue { i32, double, ptr } zeroinitializer, i32 1, 0
  %r13 = insertvalue { i32, double, ptr } %r12, ptr @.str.23, 2
  br label %if.cont.5

if.else.4:
  %r14 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r14
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r6
  %r17 = load i64, ptr %r16
  %r18 = icmp uge i64 0, %r17
  br i1 %r18, label %str.oob_trap.6, label %str.ok.7

if.cont.5:
  %r269 = phi { i32, double, ptr } [ %r13, %if.then.3 ], [ %r268, %if.cont.91 ]
  ret { i32, double, ptr } %r269

str.oob_trap.6:
  call void @sdr_bounds_fail64(i64 0, i64 %r17)
  unreachable

str.ok.7:
  %r19 = add i64 0, 8
  %r20 = getelementptr i8, ptr %r16, i64 %r19
  %r21 = load i8, ptr %r20
  %r22 = zext i8 %r21 to i64
  store i64 %r22, ptr %r23
  %r24 = load i64, ptr %r23
  %r25 = icmp eq i64 %r24, 45
  br i1 %r25, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r26 = load i64, ptr %r23
  %r27 = icmp eq i64 %r26, 43
  br label %or.end.9

or.end.9:
  %r28 = phi i1 [ true, %str.ok.7 ], [ %r27, %or.rhs.8 ]
  br i1 %r28, label %if.then.10, label %if.else.11

if.then.10:
  %r29 = load ptr, ptr %r15
  store i64 1, ptr %r29
  br label %if.cont.12

if.else.11:
  br label %if.cont.12

if.cont.12:
  %r30 = phi i8 [ 0, %if.then.10 ], [ 0, %if.else.11 ]
  store i64 0, ptr %r31
  store ptr %r31, ptr %r32
  br label %while.cond.13

while.cond.13:
  %r33 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r34 = icmp ne i32 %r33, 0
  br i1 %r34, label %gc.sp.slow.16, label %gc.sp.cont.17

while.body.14:
  %r55 = load ptr, ptr %r32
  %r56 = load ptr, ptr %r32
  %r57 = load i64, ptr %r56
  %r58 = add i64 %r57, 1
  store i64 %r58, ptr %r55
  %r59 = load ptr, ptr %r15
  %r60 = load ptr, ptr %r15
  %r61 = load i64, ptr %r60
  %r62 = add i64 %r61, 1
  store i64 %r62, ptr %r59
  br label %while.cond.13

while.end.15:
  store i64 0, ptr %r63
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r15
  %r66 = load i64, ptr %r65
  %r67 = load i64, ptr %r9
  %r68 = icmp slt i64 %r66, %r67
  br i1 %r68, label %and.rhs.24, label %and.end.25

gc.sp.slow.16:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.17

gc.sp.cont.17:
  %r35 = load ptr, ptr %r15
  %r36 = load i64, ptr %r35
  %r37 = load i64, ptr %r9
  %r38 = icmp slt i64 %r36, %r37
  br i1 %r38, label %and.rhs.18, label %and.end.19

and.rhs.18:
  %r39 = load ptr, ptr %r6
  %r40 = load ptr, ptr %r15
  %r41 = load i64, ptr %r40
  %r42 = load i64, ptr %r39
  %r43 = icmp uge i64 %r41, %r42
  br i1 %r43, label %str.oob_trap.20, label %str.ok.21

and.end.19:
  %r54 = phi i1 [ false, %gc.sp.cont.17 ], [ %r53, %and.end.23 ]
  br i1 %r54, label %while.body.14, label %while.end.15

str.oob_trap.20:
  call void @sdr_bounds_fail64(i64 %r41, i64 %r42)
  unreachable

str.ok.21:
  %r44 = add i64 %r41, 8
  %r45 = getelementptr i8, ptr %r39, i64 %r44
  %r46 = load i8, ptr %r45
  %r47 = zext i8 %r46 to i64
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r48
  %r50 = icmp sge i64 %r49, 48
  br i1 %r50, label %and.rhs.22, label %and.end.23

and.rhs.22:
  %r51 = load i64, ptr %r48
  %r52 = icmp sle i64 %r51, 57
  br label %and.end.23

and.end.23:
  %r53 = phi i1 [ false, %str.ok.21 ], [ %r52, %and.rhs.22 ]
  br label %and.end.19

and.rhs.24:
  %r69 = load ptr, ptr %r6
  %r70 = load ptr, ptr %r15
  %r71 = load i64, ptr %r70
  %r72 = load i64, ptr %r69
  %r73 = icmp uge i64 %r71, %r72
  br i1 %r73, label %str.oob_trap.26, label %str.ok.27

and.end.25:
  %r79 = phi i1 [ false, %while.end.15 ], [ %r78, %str.ok.27 ]
  br i1 %r79, label %if.then.28, label %if.else.29

str.oob_trap.26:
  call void @sdr_bounds_fail64(i64 %r71, i64 %r72)
  unreachable

str.ok.27:
  %r74 = add i64 %r71, 8
  %r75 = getelementptr i8, ptr %r69, i64 %r74
  %r76 = load i8, ptr %r75
  %r77 = zext i8 %r76 to i64
  %r78 = icmp eq i64 %r77, 46
  br label %and.end.25

if.then.28:
  %r80 = load ptr, ptr %r15
  %r81 = load ptr, ptr %r15
  %r82 = load i64, ptr %r81
  %r83 = add i64 %r82, 1
  store i64 %r83, ptr %r80
  br label %while.cond.31

if.else.29:
  br label %if.cont.30

if.cont.30:
  %r114 = phi i1 [ true, %while.end.33 ], [ false, %if.else.29 ]
  store i1 %r114, ptr %r115
  %r116 = load ptr, ptr %r15
  %r117 = load i64, ptr %r116
  %r118 = load i64, ptr %r9
  %r119 = icmp slt i64 %r117, %r118
  br i1 %r119, label %and.rhs.42, label %and.end.43

while.cond.31:
  %r84 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r85 = icmp ne i32 %r84, 0
  br i1 %r85, label %gc.sp.slow.34, label %gc.sp.cont.35

while.body.32:
  %r106 = load ptr, ptr %r64
  %r107 = load ptr, ptr %r64
  %r108 = load i64, ptr %r107
  %r109 = add i64 %r108, 1
  store i64 %r109, ptr %r106
  %r110 = load ptr, ptr %r15
  %r111 = load ptr, ptr %r15
  %r112 = load i64, ptr %r111
  %r113 = add i64 %r112, 1
  store i64 %r113, ptr %r110
  br label %while.cond.31

while.end.33:
  br label %if.cont.30

gc.sp.slow.34:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.35

gc.sp.cont.35:
  %r86 = load ptr, ptr %r15
  %r87 = load i64, ptr %r86
  %r88 = load i64, ptr %r9
  %r89 = icmp slt i64 %r87, %r88
  br i1 %r89, label %and.rhs.36, label %and.end.37

and.rhs.36:
  %r90 = load ptr, ptr %r6
  %r91 = load ptr, ptr %r15
  %r92 = load i64, ptr %r91
  %r93 = load i64, ptr %r90
  %r94 = icmp uge i64 %r92, %r93
  br i1 %r94, label %str.oob_trap.38, label %str.ok.39

and.end.37:
  %r105 = phi i1 [ false, %gc.sp.cont.35 ], [ %r104, %and.end.41 ]
  br i1 %r105, label %while.body.32, label %while.end.33

str.oob_trap.38:
  call void @sdr_bounds_fail64(i64 %r92, i64 %r93)
  unreachable

str.ok.39:
  %r95 = add i64 %r92, 8
  %r96 = getelementptr i8, ptr %r90, i64 %r95
  %r97 = load i8, ptr %r96
  %r98 = zext i8 %r97 to i64
  store i64 %r98, ptr %r99
  %r100 = load i64, ptr %r99
  %r101 = icmp sge i64 %r100, 48
  br i1 %r101, label %and.rhs.40, label %and.end.41

and.rhs.40:
  %r102 = load i64, ptr %r99
  %r103 = icmp sle i64 %r102, 57
  br label %and.end.41

and.end.41:
  %r104 = phi i1 [ false, %str.ok.39 ], [ %r103, %and.rhs.40 ]
  br label %and.end.37

and.rhs.42:
  %r120 = load ptr, ptr %r6
  %r121 = load ptr, ptr %r15
  %r122 = load i64, ptr %r121
  %r123 = load i64, ptr %r120
  %r124 = icmp uge i64 %r122, %r123
  br i1 %r124, label %str.oob_trap.44, label %str.ok.45

and.end.43:
  %r141 = phi i1 [ false, %if.cont.30 ], [ %r140, %or.end.47 ]
  br i1 %r141, label %if.then.50, label %if.else.51

str.oob_trap.44:
  call void @sdr_bounds_fail64(i64 %r122, i64 %r123)
  unreachable

str.ok.45:
  %r125 = add i64 %r122, 8
  %r126 = getelementptr i8, ptr %r120, i64 %r125
  %r127 = load i8, ptr %r126
  %r128 = zext i8 %r127 to i64
  %r129 = icmp eq i64 %r128, 101
  br i1 %r129, label %or.end.47, label %or.rhs.46

or.rhs.46:
  %r130 = load ptr, ptr %r6
  %r131 = load ptr, ptr %r15
  %r132 = load i64, ptr %r131
  %r133 = load i64, ptr %r130
  %r134 = icmp uge i64 %r132, %r133
  br i1 %r134, label %str.oob_trap.48, label %str.ok.49

or.end.47:
  %r140 = phi i1 [ true, %str.ok.45 ], [ %r139, %str.ok.49 ]
  br label %and.end.43

str.oob_trap.48:
  call void @sdr_bounds_fail64(i64 %r132, i64 %r133)
  unreachable

str.ok.49:
  %r135 = add i64 %r132, 8
  %r136 = getelementptr i8, ptr %r130, i64 %r135
  %r137 = load i8, ptr %r136
  %r138 = zext i8 %r137 to i64
  %r139 = icmp eq i64 %r138, 69
  br label %or.end.47

if.then.50:
  %r142 = load ptr, ptr %r15
  %r143 = load ptr, ptr %r15
  %r144 = load i64, ptr %r143
  %r145 = add i64 %r144, 1
  store i64 %r145, ptr %r142
  %r146 = load ptr, ptr %r15
  %r147 = load i64, ptr %r146
  %r148 = load i64, ptr %r9
  %r149 = icmp slt i64 %r147, %r148
  br i1 %r149, label %and.rhs.53, label %and.end.54

if.else.51:
  br label %if.cont.52

if.cont.52:
  %r212 = phi i1 [ %r211, %while.end.66 ], [ true, %if.else.51 ]
  store i1 %r212, ptr %r213
  %r214 = load ptr, ptr %r15
  %r215 = load i64, ptr %r214
  %r216 = load i64, ptr %r9
  %r217 = icmp eq i64 %r215, %r216
  br i1 %r217, label %and.rhs.75, label %and.end.76

and.rhs.53:
  %r150 = load ptr, ptr %r6
  %r151 = load ptr, ptr %r15
  %r152 = load i64, ptr %r151
  %r153 = load i64, ptr %r150
  %r154 = icmp uge i64 %r152, %r153
  br i1 %r154, label %str.oob_trap.55, label %str.ok.56

and.end.54:
  %r171 = phi i1 [ false, %if.then.50 ], [ %r170, %or.end.58 ]
  br i1 %r171, label %if.then.61, label %if.else.62

str.oob_trap.55:
  call void @sdr_bounds_fail64(i64 %r152, i64 %r153)
  unreachable

str.ok.56:
  %r155 = add i64 %r152, 8
  %r156 = getelementptr i8, ptr %r150, i64 %r155
  %r157 = load i8, ptr %r156
  %r158 = zext i8 %r157 to i64
  %r159 = icmp eq i64 %r158, 45
  br i1 %r159, label %or.end.58, label %or.rhs.57

or.rhs.57:
  %r160 = load ptr, ptr %r6
  %r161 = load ptr, ptr %r15
  %r162 = load i64, ptr %r161
  %r163 = load i64, ptr %r160
  %r164 = icmp uge i64 %r162, %r163
  br i1 %r164, label %str.oob_trap.59, label %str.ok.60

or.end.58:
  %r170 = phi i1 [ true, %str.ok.56 ], [ %r169, %str.ok.60 ]
  br label %and.end.54

str.oob_trap.59:
  call void @sdr_bounds_fail64(i64 %r162, i64 %r163)
  unreachable

str.ok.60:
  %r165 = add i64 %r162, 8
  %r166 = getelementptr i8, ptr %r160, i64 %r165
  %r167 = load i8, ptr %r166
  %r168 = zext i8 %r167 to i64
  %r169 = icmp eq i64 %r168, 43
  br label %or.end.58

if.then.61:
  %r172 = load ptr, ptr %r15
  %r173 = load ptr, ptr %r15
  %r174 = load i64, ptr %r173
  %r175 = add i64 %r174, 1
  store i64 %r175, ptr %r172
  br label %if.cont.63

if.else.62:
  br label %if.cont.63

if.cont.63:
  %r176 = phi i8 [ 0, %if.then.61 ], [ 0, %if.else.62 ]
  store i64 0, ptr %r177
  store ptr %r177, ptr %r178
  br label %while.cond.64

while.cond.64:
  %r179 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r180 = icmp ne i32 %r179, 0
  br i1 %r180, label %gc.sp.slow.67, label %gc.sp.cont.68

while.body.65:
  %r201 = load ptr, ptr %r178
  %r202 = load ptr, ptr %r178
  %r203 = load i64, ptr %r202
  %r204 = add i64 %r203, 1
  store i64 %r204, ptr %r201
  %r205 = load ptr, ptr %r15
  %r206 = load ptr, ptr %r15
  %r207 = load i64, ptr %r206
  %r208 = add i64 %r207, 1
  store i64 %r208, ptr %r205
  br label %while.cond.64

while.end.66:
  %r209 = load ptr, ptr %r178
  %r210 = load i64, ptr %r209
  %r211 = icmp sgt i64 %r210, 0
  br label %if.cont.52

gc.sp.slow.67:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.68

gc.sp.cont.68:
  %r181 = load ptr, ptr %r15
  %r182 = load i64, ptr %r181
  %r183 = load i64, ptr %r9
  %r184 = icmp slt i64 %r182, %r183
  br i1 %r184, label %and.rhs.69, label %and.end.70

and.rhs.69:
  %r185 = load ptr, ptr %r6
  %r186 = load ptr, ptr %r15
  %r187 = load i64, ptr %r186
  %r188 = load i64, ptr %r185
  %r189 = icmp uge i64 %r187, %r188
  br i1 %r189, label %str.oob_trap.71, label %str.ok.72

and.end.70:
  %r200 = phi i1 [ false, %gc.sp.cont.68 ], [ %r199, %and.end.74 ]
  br i1 %r200, label %while.body.65, label %while.end.66

str.oob_trap.71:
  call void @sdr_bounds_fail64(i64 %r187, i64 %r188)
  unreachable

str.ok.72:
  %r190 = add i64 %r187, 8
  %r191 = getelementptr i8, ptr %r185, i64 %r190
  %r192 = load i8, ptr %r191
  %r193 = zext i8 %r192 to i64
  store i64 %r193, ptr %r194
  %r195 = load i64, ptr %r194
  %r196 = icmp sge i64 %r195, 48
  br i1 %r196, label %and.rhs.73, label %and.end.74

and.rhs.73:
  %r197 = load i64, ptr %r194
  %r198 = icmp sle i64 %r197, 57
  br label %and.end.74

and.end.74:
  %r199 = phi i1 [ false, %str.ok.72 ], [ %r198, %and.rhs.73 ]
  br label %and.end.70

and.rhs.75:
  %r218 = load ptr, ptr %r32
  %r219 = load i64, ptr %r218
  %r220 = icmp sgt i64 %r219, 0
  br i1 %r220, label %or.end.78, label %or.rhs.77

and.end.76:
  %r227 = phi i1 [ false, %if.cont.52 ], [ %r226, %or.end.78 ]
  br i1 %r227, label %and.rhs.81, label %and.end.82

or.rhs.77:
  %r221 = load i1, ptr %r115
  br i1 %r221, label %and.rhs.79, label %and.end.80

or.end.78:
  %r226 = phi i1 [ true, %and.rhs.75 ], [ %r225, %and.end.80 ]
  br label %and.end.76

and.rhs.79:
  %r222 = load ptr, ptr %r64
  %r223 = load i64, ptr %r222
  %r224 = icmp sgt i64 %r223, 0
  br label %and.end.80

and.end.80:
  %r225 = phi i1 [ false, %or.rhs.77 ], [ %r224, %and.rhs.79 ]
  br label %or.end.78

and.rhs.81:
  %r228 = load i1, ptr %r115
  %r229 = xor i1 %r228, true
  br i1 %r229, label %or.end.84, label %or.rhs.83

and.end.82:
  %r238 = phi i1 [ false, %and.end.76 ], [ %r237, %or.end.86 ]
  br i1 %r238, label %and.rhs.87, label %and.end.88

or.rhs.83:
  %r230 = load ptr, ptr %r64
  %r231 = load i64, ptr %r230
  %r232 = icmp sgt i64 %r231, 0
  br label %or.end.84

or.end.84:
  %r233 = phi i1 [ true, %and.rhs.81 ], [ %r232, %or.rhs.83 ]
  br i1 %r233, label %or.end.86, label %or.rhs.85

or.rhs.85:
  %r234 = load ptr, ptr %r32
  %r235 = load i64, ptr %r234
  %r236 = icmp sgt i64 %r235, 0
  br label %or.end.86

or.end.86:
  %r237 = phi i1 [ true, %or.end.84 ], [ %r236, %or.rhs.85 ]
  br label %and.end.82

and.rhs.87:
  %r239 = load i1, ptr %r213
  br label %and.end.88

and.end.88:
  %r240 = phi i1 [ false, %and.end.82 ], [ %r239, %and.rhs.87 ]
  store i1 %r240, ptr %r241
  %r242 = load i1, ptr %r241
  br i1 %r242, label %if.then.89, label %if.else.90

if.then.89:
  store ptr null, ptr %r243
  %r244 = load ptr, ptr %r6
  %r245 = icmp eq ptr %r244, null
  %r246 = getelementptr i8, ptr %r244, i64 8
  %r247 = select i1 %r245, ptr null, ptr %r246
  %r248 = load ptr, ptr %r243
  call void @gc_enter_blocking_capture()
  %r249 = call double @strtod(ptr %r247, ptr %r248)
  call void @gc_leave_blocking()
  call void asm sideeffect "", "r,~{memory}"(ptr %r244)
  store double %r249, ptr %r250
  %r251 = load double, ptr %r250
  %r252 = insertvalue { i32, double, ptr } zeroinitializer, double %r251, 1
  br label %if.cont.91

if.else.90:
  %r253 = load ptr, ptr %r1
  %r254 = load i64, ptr @.str.24
  %r255 = load i64, ptr %r253
  %r256 = add i64 %r254, %r255
  %r257 = add i64 %r256, 9
  %r258 = call ptr @gc_alloc_atomic_uninit(i64 %r257)
  store i64 %r256, ptr %r258
  %r259 = getelementptr i8, ptr %r258, i64 8
  %r260 = getelementptr i8, ptr @.str.24, i64 8
  %r261 = getelementptr i8, ptr %r253, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r259, ptr %r260, i64 %r254, i1 false)
  %r262 = getelementptr i8, ptr %r259, i64 %r254
  call void @llvm.memcpy.p0.p0.i64(ptr %r262, ptr %r261, i64 %r255, i1 false)
  %r263 = getelementptr i8, ptr %r259, i64 %r256
  store i8 0, ptr %r263
  store ptr %r258, ptr %r264
  %r265 = load ptr, ptr %r264
  %r266 = insertvalue { i32, double, ptr } zeroinitializer, i32 1, 0
  %r267 = insertvalue { i32, double, ptr } %r266, ptr %r265, 2
  br label %if.cont.91

if.cont.91:
  %r268 = phi { i32, double, ptr } [ %r252, %if.then.89 ], [ %r267, %if.else.90 ]
  br label %if.cont.5
}

define internal { i32, i64, ptr } @std.str.parseInt(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r6 = alloca ptr
  %r9 = alloca i64
  %r21 = alloca i64
  %r24 = alloca i1
  %r31 = alloca i64
  %r46 = alloca ptr
  %r50 = alloca i64
  %r51 = alloca ptr
  %r54 = alloca ptr
  %r55 = alloca i1
  %r56 = alloca ptr
  %r57 = alloca i1
  %r58 = alloca ptr
  %r59 = alloca i64
  %r67 = alloca i64
  %r70 = alloca i64
  %r90 = alloca i64
  %r103 = alloca i64
  %r106 = alloca i64
  %r162 = alloca ptr
  %r179 = alloca ptr
  %r185 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @std.str.strTrim(ptr %r4, ptr null)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r6
  %r8 = load i64, ptr %r7
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp eq i64 %r10, 0
  br i1 %r11, label %if.then.3, label %if.else.4

if.then.3:
  %r12 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r13 = insertvalue { i32, i64, ptr } %r12, ptr @.str.25, 2
  br label %if.cont.5

if.else.4:
  %r14 = load ptr, ptr %r6
  %r15 = load i64, ptr %r14
  %r16 = icmp uge i64 0, %r15
  br i1 %r16, label %str.oob_trap.6, label %str.ok.7

if.cont.5:
  %r191 = phi { i32, i64, ptr } [ %r13, %if.then.3 ], [ %r190, %if.cont.15 ]
  ret { i32, i64, ptr } %r191

str.oob_trap.6:
  call void @sdr_bounds_fail64(i64 0, i64 %r15)
  unreachable

str.ok.7:
  %r17 = add i64 0, 8
  %r18 = getelementptr i8, ptr %r14, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 %r22, 45
  store i1 %r23, ptr %r24
  %r25 = load i64, ptr %r21
  %r26 = icmp eq i64 %r25, 45
  br i1 %r26, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r27 = load i64, ptr %r21
  %r28 = icmp eq i64 %r27, 43
  br label %or.end.9

or.end.9:
  %r29 = phi i1 [ true, %str.ok.7 ], [ %r28, %or.rhs.8 ]
  br i1 %r29, label %if.then.10, label %if.else.11

if.then.10:
  br label %if.cont.12

if.else.11:
  br label %if.cont.12

if.cont.12:
  %r30 = phi i64 [ 1, %if.then.10 ], [ 0, %if.else.11 ]
  store i64 %r30, ptr %r31
  %r32 = load i64, ptr %r31
  %r33 = load i64, ptr %r9
  %r34 = icmp sge i64 %r32, %r33
  br i1 %r34, label %if.then.13, label %if.else.14

if.then.13:
  %r35 = load ptr, ptr %r1
  %r36 = load i64, ptr @.str.26
  %r37 = load i64, ptr %r35
  %r38 = add i64 %r36, %r37
  %r39 = add i64 %r38, 9
  %r40 = call ptr @gc_alloc_atomic_uninit(i64 %r39)
  store i64 %r38, ptr %r40
  %r41 = getelementptr i8, ptr %r40, i64 8
  %r42 = getelementptr i8, ptr @.str.26, i64 8
  %r43 = getelementptr i8, ptr %r35, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r41, ptr %r42, i64 %r36, i1 false)
  %r44 = getelementptr i8, ptr %r41, i64 %r36
  call void @llvm.memcpy.p0.p0.i64(ptr %r44, ptr %r43, i64 %r37, i1 false)
  %r45 = getelementptr i8, ptr %r41, i64 %r38
  store i8 0, ptr %r45
  store ptr %r40, ptr %r46
  %r47 = load ptr, ptr %r46
  %r48 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r49 = insertvalue { i32, i64, ptr } %r48, ptr %r47, 2
  br label %if.cont.15

if.else.14:
  store i64 0, ptr %r50
  store ptr %r50, ptr %r51
  %r52 = load i64, ptr %r31
  %r53 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 %r52, ptr %r53
  store ptr %r53, ptr %r54
  store i1 false, ptr %r55
  store ptr %r55, ptr %r56
  store i1 false, ptr %r57
  store ptr %r57, ptr %r58
  store i64 9223372036854775807, ptr %r59
  %r60 = load i64, ptr %r59
  %r61 = icmp eq i64 10, 0
  br i1 %r61, label %div.zero.16, label %div.nonzero.17

if.cont.15:
  %r190 = phi { i32, i64, ptr } [ %r49, %if.then.13 ], [ %r189, %if.cont.57 ]
  br label %if.cont.5

div.zero.16:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.17:
  %r62 = icmp eq i64 %r60, -9223372036854775808
  %r63 = icmp eq i64 10, -1
  %r64 = and i1 %r62, %r63
  br i1 %r64, label %div.ov.18, label %div.normal.19

div.ov.18:
  br label %div.done.20

div.normal.19:
  %r65 = sdiv i64 %r60, 10
  br label %div.done.20

div.done.20:
  %r66 = phi i64 [ -9223372036854775808, %div.ov.18 ], [ %r65, %div.normal.19 ]
  store i64 %r66, ptr %r67
  %r68 = load i64, ptr %r67
  %r69 = sub i64 0, %r68
  store i64 %r69, ptr %r70
  br label %while.cond.21

while.cond.21:
  %r71 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r72 = icmp ne i32 %r71, 0
  br i1 %r72, label %gc.sp.slow.24, label %gc.sp.cont.25

while.body.22:
  %r81 = load ptr, ptr %r6
  %r82 = load ptr, ptr %r54
  %r83 = load i64, ptr %r82
  %r84 = load i64, ptr %r81
  %r85 = icmp uge i64 %r83, %r84
  br i1 %r85, label %str.oob_trap.28, label %str.ok.29

while.end.23:
  %r149 = load ptr, ptr %r56
  %r150 = load i1, ptr %r149
  br i1 %r150, label %if.then.55, label %if.else.56

gc.sp.slow.24:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.25

gc.sp.cont.25:
  %r73 = load ptr, ptr %r54
  %r74 = load i64, ptr %r73
  %r75 = load i64, ptr %r9
  %r76 = icmp slt i64 %r74, %r75
  br i1 %r76, label %and.rhs.26, label %and.end.27

and.rhs.26:
  %r77 = load ptr, ptr %r56
  %r78 = load i1, ptr %r77
  %r79 = xor i1 %r78, true
  br label %and.end.27

and.end.27:
  %r80 = phi i1 [ false, %gc.sp.cont.25 ], [ %r79, %and.rhs.26 ]
  br i1 %r80, label %while.body.22, label %while.end.23

str.oob_trap.28:
  call void @sdr_bounds_fail64(i64 %r83, i64 %r84)
  unreachable

str.ok.29:
  %r86 = add i64 %r83, 8
  %r87 = getelementptr i8, ptr %r81, i64 %r86
  %r88 = load i8, ptr %r87
  %r89 = zext i8 %r88 to i64
  store i64 %r89, ptr %r90
  %r91 = load i64, ptr %r90
  %r92 = icmp sge i64 %r91, 48
  br i1 %r92, label %and.rhs.30, label %and.end.31

and.rhs.30:
  %r93 = load i64, ptr %r90
  %r94 = icmp sle i64 %r93, 57
  br label %and.end.31

and.end.31:
  %r95 = phi i1 [ false, %str.ok.29 ], [ %r94, %and.rhs.30 ]
  %r96 = xor i1 %r95, true
  br i1 %r96, label %if.then.32, label %if.else.33

if.then.32:
  %r97 = load ptr, ptr %r56
  store i1 true, ptr %r97
  br label %if.cont.34

if.else.33:
  %r98 = load ptr, ptr %r58
  %r99 = load i1, ptr %r98
  %r100 = xor i1 %r99, true
  br i1 %r100, label %if.then.35, label %if.else.36

if.cont.34:
  %r148 = phi i8 [ 0, %if.then.32 ], [ 0, %if.cont.37 ]
  br label %while.cond.21

if.then.35:
  %r101 = load i64, ptr %r90
  %r102 = sub i64 %r101, 48
  store i64 %r102, ptr %r103
  %r104 = load ptr, ptr %r51
  %r105 = load i64, ptr %r104
  store i64 %r105, ptr %r106
  %r107 = load i1, ptr %r24
  br i1 %r107, label %if.then.38, label %if.else.39

if.else.36:
  br label %if.cont.37

if.cont.37:
  %r143 = phi i8 [ %r142, %if.cont.40 ], [ 0, %if.else.36 ]
  %r144 = load ptr, ptr %r54
  %r145 = load ptr, ptr %r54
  %r146 = load i64, ptr %r145
  %r147 = add i64 %r146, 1
  store i64 %r147, ptr %r144
  br label %if.cont.34

if.then.38:
  %r108 = load i64, ptr %r106
  %r109 = load i64, ptr %r70
  %r110 = icmp slt i64 %r108, %r109
  br i1 %r110, label %or.end.42, label %or.rhs.41

if.else.39:
  %r125 = load i64, ptr %r106
  %r126 = load i64, ptr %r67
  %r127 = icmp sgt i64 %r125, %r126
  br i1 %r127, label %or.end.49, label %or.rhs.48

if.cont.40:
  %r142 = phi i8 [ %r124, %if.cont.47 ], [ %r141, %if.cont.54 ]
  br label %if.cont.37

or.rhs.41:
  %r111 = load i64, ptr %r106
  %r112 = load i64, ptr %r70
  %r113 = icmp eq i64 %r111, %r112
  br i1 %r113, label %and.rhs.43, label %and.end.44

or.end.42:
  %r117 = phi i1 [ true, %if.then.38 ], [ %r116, %and.end.44 ]
  br i1 %r117, label %if.then.45, label %if.else.46

and.rhs.43:
  %r114 = load i64, ptr %r103
  %r115 = icmp sgt i64 %r114, 8
  br label %and.end.44

and.end.44:
  %r116 = phi i1 [ false, %or.rhs.41 ], [ %r115, %and.rhs.43 ]
  br label %or.end.42

if.then.45:
  %r118 = load ptr, ptr %r58
  store i1 true, ptr %r118
  br label %if.cont.47

if.else.46:
  %r119 = load ptr, ptr %r51
  %r120 = load i64, ptr %r106
  %r121 = mul i64 %r120, 10
  %r122 = load i64, ptr %r103
  %r123 = sub i64 %r121, %r122
  store i64 %r123, ptr %r119
  br label %if.cont.47

if.cont.47:
  %r124 = phi i8 [ 0, %if.then.45 ], [ 0, %if.else.46 ]
  br label %if.cont.40

or.rhs.48:
  %r128 = load i64, ptr %r106
  %r129 = load i64, ptr %r67
  %r130 = icmp eq i64 %r128, %r129
  br i1 %r130, label %and.rhs.50, label %and.end.51

or.end.49:
  %r134 = phi i1 [ true, %if.else.39 ], [ %r133, %and.end.51 ]
  br i1 %r134, label %if.then.52, label %if.else.53

and.rhs.50:
  %r131 = load i64, ptr %r103
  %r132 = icmp sgt i64 %r131, 7
  br label %and.end.51

and.end.51:
  %r133 = phi i1 [ false, %or.rhs.48 ], [ %r132, %and.rhs.50 ]
  br label %or.end.49

if.then.52:
  %r135 = load ptr, ptr %r58
  store i1 true, ptr %r135
  br label %if.cont.54

if.else.53:
  %r136 = load ptr, ptr %r51
  %r137 = load i64, ptr %r106
  %r138 = mul i64 %r137, 10
  %r139 = load i64, ptr %r103
  %r140 = add i64 %r138, %r139
  store i64 %r140, ptr %r136
  br label %if.cont.54

if.cont.54:
  %r141 = phi i8 [ 0, %if.then.52 ], [ 0, %if.else.53 ]
  br label %if.cont.40

if.then.55:
  %r151 = load ptr, ptr %r1
  %r152 = load i64, ptr @.str.26
  %r153 = load i64, ptr %r151
  %r154 = add i64 %r152, %r153
  %r155 = add i64 %r154, 9
  %r156 = call ptr @gc_alloc_atomic_uninit(i64 %r155)
  store i64 %r154, ptr %r156
  %r157 = getelementptr i8, ptr %r156, i64 8
  %r158 = getelementptr i8, ptr @.str.26, i64 8
  %r159 = getelementptr i8, ptr %r151, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r157, ptr %r158, i64 %r152, i1 false)
  %r160 = getelementptr i8, ptr %r157, i64 %r152
  call void @llvm.memcpy.p0.p0.i64(ptr %r160, ptr %r159, i64 %r153, i1 false)
  %r161 = getelementptr i8, ptr %r157, i64 %r154
  store i8 0, ptr %r161
  store ptr %r156, ptr %r162
  %r163 = load ptr, ptr %r162
  %r164 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r165 = insertvalue { i32, i64, ptr } %r164, ptr %r163, 2
  br label %if.cont.57

if.else.56:
  %r166 = load ptr, ptr %r58
  %r167 = load i1, ptr %r166
  br i1 %r167, label %if.then.58, label %if.else.59

if.cont.57:
  %r189 = phi { i32, i64, ptr } [ %r165, %if.then.55 ], [ %r188, %if.cont.60 ]
  br label %if.cont.15

if.then.58:
  %r168 = load ptr, ptr %r1
  %r169 = load i64, ptr @.str.27
  %r170 = load i64, ptr %r168
  %r171 = add i64 %r169, %r170
  %r172 = add i64 %r171, 9
  %r173 = call ptr @gc_alloc_atomic_uninit(i64 %r172)
  store i64 %r171, ptr %r173
  %r174 = getelementptr i8, ptr %r173, i64 8
  %r175 = getelementptr i8, ptr @.str.27, i64 8
  %r176 = getelementptr i8, ptr %r168, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r174, ptr %r175, i64 %r169, i1 false)
  %r177 = getelementptr i8, ptr %r174, i64 %r169
  call void @llvm.memcpy.p0.p0.i64(ptr %r177, ptr %r176, i64 %r170, i1 false)
  %r178 = getelementptr i8, ptr %r174, i64 %r171
  store i8 0, ptr %r178
  store ptr %r173, ptr %r179
  %r180 = load ptr, ptr %r179
  %r181 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r182 = insertvalue { i32, i64, ptr } %r181, ptr %r180, 2
  br label %if.cont.60

if.else.59:
  %r183 = load ptr, ptr %r51
  %r184 = load i64, ptr %r183
  store i64 %r184, ptr %r185
  %r186 = load i64, ptr %r185
  %r187 = insertvalue { i32, i64, ptr } zeroinitializer, i64 %r186, 1
  br label %if.cont.60

if.cont.60:
  %r188 = phi { i32, i64, ptr } [ %r182, %if.then.58 ], [ %r187, %if.else.59 ]
  br label %if.cont.57
}

define internal { i32, i32, ptr } @std.str.parseInt32(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r8 = alloca ptr
  %r13 = alloca i64
  %r30 = alloca ptr
  %r36 = alloca i32
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = call { i32, i64, ptr } @std.str.parseInt(ptr %r4, ptr null)
  %r6 = extractvalue { i32, i64, ptr } %r5, 0
  switch i32 %r6, label %sw.fail.6 [ i32 1, label %sw.arm.4 i32 0, label %sw.arm.5 ]

sw.cont.3:
  %r40 = phi { i32, i32, ptr } [ %r11, %sw.arm.4 ], [ %r39, %if.cont.11 ]
  ret { i32, i32, ptr } %r40

sw.arm.4:
  %r7 = extractvalue { i32, i64, ptr } %r5, 2
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = insertvalue { i32, i32, ptr } zeroinitializer, i32 1, 0
  %r11 = insertvalue { i32, i32, ptr } %r10, ptr %r9, 2
  br label %sw.cont.3

sw.arm.5:
  %r12 = extractvalue { i32, i64, ptr } %r5, 1
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r13
  %r15 = icmp slt i64 %r14, -2147483648
  br i1 %r15, label %or.end.8, label %or.rhs.7

sw.fail.6:
  call void @sdr_match_fail()
  unreachable

or.rhs.7:
  %r16 = load i64, ptr %r13
  %r17 = icmp sgt i64 %r16, 2147483647
  br label %or.end.8

or.end.8:
  %r18 = phi i1 [ true, %sw.arm.5 ], [ %r17, %or.rhs.7 ]
  br i1 %r18, label %if.then.9, label %if.else.10

if.then.9:
  %r19 = load ptr, ptr %r1
  %r20 = load i64, ptr @.str.27
  %r21 = load i64, ptr %r19
  %r22 = add i64 %r20, %r21
  %r23 = add i64 %r22, 9
  %r24 = call ptr @gc_alloc_atomic_uninit(i64 %r23)
  store i64 %r22, ptr %r24
  %r25 = getelementptr i8, ptr %r24, i64 8
  %r26 = getelementptr i8, ptr @.str.27, i64 8
  %r27 = getelementptr i8, ptr %r19, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r25, ptr %r26, i64 %r20, i1 false)
  %r28 = getelementptr i8, ptr %r25, i64 %r20
  call void @llvm.memcpy.p0.p0.i64(ptr %r28, ptr %r27, i64 %r21, i1 false)
  %r29 = getelementptr i8, ptr %r25, i64 %r22
  store i8 0, ptr %r29
  store ptr %r24, ptr %r30
  %r31 = load ptr, ptr %r30
  %r32 = insertvalue { i32, i32, ptr } zeroinitializer, i32 1, 0
  %r33 = insertvalue { i32, i32, ptr } %r32, ptr %r31, 2
  br label %if.cont.11

if.else.10:
  %r34 = load i64, ptr %r13
  %r35 = trunc i64 %r34 to i32
  store i32 %r35, ptr %r36
  %r37 = load i32, ptr %r36
  %r38 = insertvalue { i32, i32, ptr } zeroinitializer, i32 %r37, 1
  br label %if.cont.11

if.cont.11:
  %r39 = phi { i32, i32, ptr } [ %r33, %if.then.9 ], [ %r38, %if.else.10 ]
  br label %sw.cont.3
}

define internal { i32, i64, ptr } @std.str.parseInt64(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r3 = icmp ne i32 %r2, 0
  br i1 %r3, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = load ptr, ptr %r1
  %r5 = tail call { i32, i64, ptr } @std.str.parseInt(ptr %r4, ptr null)
  ret { i32, i64, ptr } %r5
}

define internal i1 @std.str.strContains(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r14 = alloca i64
  %r15 = alloca ptr
  %r16 = alloca i1
  %r17 = alloca ptr
  %r21 = alloca i64
  %r34 = alloca i64
  %r35 = alloca i64
  %r36 = alloca ptr
  %r37 = alloca i1
  %r38 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r3
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = load i64, ptr %r6
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  br i1 %r10, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r11 = load i64, ptr %r8
  %r12 = load i64, ptr %r5
  %r13 = icmp sgt i64 %r11, %r12
  br i1 %r13, label %if.then.4, label %if.else.5

if.cont.3:
  %r85 = phi i1 [ true, %if.then.1 ], [ %r84, %if.cont.6 ]
  ret i1 %r85

if.then.4:
  br label %if.cont.6

if.else.5:
  store i64 0, ptr %r14
  store ptr %r14, ptr %r15
  store i1 false, ptr %r16
  store ptr %r16, ptr %r17
  %r18 = load i64, ptr %r5
  %r19 = load i64, ptr %r8
  %r20 = sub i64 %r18, %r19
  store i64 %r20, ptr %r21
  br label %while.cond.7

if.cont.6:
  %r84 = phi i1 [ false, %if.then.4 ], [ %r83, %while.end.9 ]
  br label %if.cont.3

while.cond.7:
  %r22 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r23 = icmp ne i32 %r22, 0
  br i1 %r23, label %gc.sp.slow.10, label %gc.sp.cont.11

while.body.8:
  %r32 = load ptr, ptr %r15
  %r33 = load i64, ptr %r32
  store i64 %r33, ptr %r34
  store i64 0, ptr %r35
  store ptr %r35, ptr %r36
  store i1 true, ptr %r37
  store ptr %r37, ptr %r38
  br label %while.cond.14

while.end.9:
  %r82 = load ptr, ptr %r17
  %r83 = load i1, ptr %r82
  br label %if.cont.6

gc.sp.slow.10:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.11

gc.sp.cont.11:
  %r24 = load ptr, ptr %r15
  %r25 = load i64, ptr %r24
  %r26 = load i64, ptr %r21
  %r27 = icmp sle i64 %r25, %r26
  br i1 %r27, label %and.rhs.12, label %and.end.13

and.rhs.12:
  %r28 = load ptr, ptr %r17
  %r29 = load i1, ptr %r28
  %r30 = xor i1 %r29, true
  br label %and.end.13

and.end.13:
  %r31 = phi i1 [ false, %gc.sp.cont.11 ], [ %r30, %and.rhs.12 ]
  br i1 %r31, label %while.body.8, label %while.end.9

while.cond.14:
  %r39 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r40 = icmp ne i32 %r39, 0
  br i1 %r40, label %gc.sp.slow.17, label %gc.sp.cont.18

while.body.15:
  %r48 = load ptr, ptr %r1
  %r49 = load i64, ptr %r34
  %r50 = load ptr, ptr %r36
  %r51 = load i64, ptr %r50
  %r52 = add i64 %r49, %r51
  %r53 = load i64, ptr %r48
  %r54 = icmp uge i64 %r52, %r53
  br i1 %r54, label %str.oob_trap.21, label %str.ok.22

while.end.16:
  %r75 = load ptr, ptr %r38
  %r76 = load i1, ptr %r75
  br i1 %r76, label %if.then.28, label %if.else.29

gc.sp.slow.17:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.18

gc.sp.cont.18:
  %r41 = load ptr, ptr %r36
  %r42 = load i64, ptr %r41
  %r43 = load i64, ptr %r8
  %r44 = icmp slt i64 %r42, %r43
  br i1 %r44, label %and.rhs.19, label %and.end.20

and.rhs.19:
  %r45 = load ptr, ptr %r38
  %r46 = load i1, ptr %r45
  br label %and.end.20

and.end.20:
  %r47 = phi i1 [ false, %gc.sp.cont.18 ], [ %r46, %and.rhs.19 ]
  br i1 %r47, label %while.body.15, label %while.end.16

str.oob_trap.21:
  call void @sdr_bounds_fail64(i64 %r52, i64 %r53)
  unreachable

str.ok.22:
  %r55 = add i64 %r52, 8
  %r56 = getelementptr i8, ptr %r48, i64 %r55
  %r57 = load i8, ptr %r56
  %r58 = zext i8 %r57 to i64
  %r59 = load ptr, ptr %r2
  %r60 = load ptr, ptr %r36
  %r61 = load i64, ptr %r60
  %r62 = load i64, ptr %r59
  %r63 = icmp uge i64 %r61, %r62
  br i1 %r63, label %str.oob_trap.23, label %str.ok.24

str.oob_trap.23:
  call void @sdr_bounds_fail64(i64 %r61, i64 %r62)
  unreachable

str.ok.24:
  %r64 = add i64 %r61, 8
  %r65 = getelementptr i8, ptr %r59, i64 %r64
  %r66 = load i8, ptr %r65
  %r67 = zext i8 %r66 to i64
  %r68 = icmp ne i64 %r58, %r67
  br i1 %r68, label %if.then.25, label %if.else.26

if.then.25:
  %r69 = load ptr, ptr %r38
  store i1 false, ptr %r69
  br label %if.cont.27

if.else.26:
  br label %if.cont.27

if.cont.27:
  %r70 = phi i8 [ 0, %if.then.25 ], [ 0, %if.else.26 ]
  %r71 = load ptr, ptr %r36
  %r72 = load ptr, ptr %r36
  %r73 = load i64, ptr %r72
  %r74 = add i64 %r73, 1
  store i64 %r74, ptr %r71
  br label %while.cond.14

if.then.28:
  %r77 = load ptr, ptr %r17
  store i1 true, ptr %r77
  br label %if.cont.30

if.else.29:
  %r78 = load ptr, ptr %r15
  %r79 = load i64, ptr %r34
  %r80 = add i64 %r79, 1
  store i64 %r80, ptr %r78
  br label %if.cont.30

if.cont.30:
  %r81 = phi i8 [ 0, %if.then.28 ], [ 0, %if.else.29 ]
  br label %while.cond.7
}

define internal i1 @std.str.strEndsWith(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r15 = alloca i64
  %r16 = alloca i64
  %r17 = alloca ptr
  %r18 = alloca i1
  %r19 = alloca ptr
  %r31 = alloca i64
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r3
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = load i64, ptr %r6
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = load i64, ptr %r5
  %r11 = icmp sgt i64 %r9, %r10
  br i1 %r11, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r12 = load i64, ptr %r5
  %r13 = load i64, ptr %r8
  %r14 = sub i64 %r12, %r13
  store i64 %r14, ptr %r15
  store i64 0, ptr %r16
  store ptr %r16, ptr %r17
  store i1 true, ptr %r18
  store ptr %r18, ptr %r19
  br label %while.cond.4

if.cont.3:
  %r58 = phi i1 [ false, %if.then.1 ], [ %r57, %while.end.6 ]
  ret i1 %r58

while.cond.4:
  %r20 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r21 = icmp ne i32 %r20, 0
  br i1 %r21, label %gc.sp.slow.7, label %gc.sp.cont.8

while.body.5:
  %r29 = load ptr, ptr %r17
  %r30 = load i64, ptr %r29
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = load i64, ptr %r15
  %r34 = load i64, ptr %r31
  %r35 = add i64 %r33, %r34
  %r36 = load i64, ptr %r32
  %r37 = icmp uge i64 %r35, %r36
  br i1 %r37, label %str.oob_trap.11, label %str.ok.12

while.end.6:
  %r56 = load ptr, ptr %r19
  %r57 = load i1, ptr %r56
  br label %if.cont.3

gc.sp.slow.7:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.8

gc.sp.cont.8:
  %r22 = load ptr, ptr %r17
  %r23 = load i64, ptr %r22
  %r24 = load i64, ptr %r8
  %r25 = icmp slt i64 %r23, %r24
  br i1 %r25, label %and.rhs.9, label %and.end.10

and.rhs.9:
  %r26 = load ptr, ptr %r19
  %r27 = load i1, ptr %r26
  br label %and.end.10

and.end.10:
  %r28 = phi i1 [ false, %gc.sp.cont.8 ], [ %r27, %and.rhs.9 ]
  br i1 %r28, label %while.body.5, label %while.end.6

str.oob_trap.11:
  call void @sdr_bounds_fail64(i64 %r35, i64 %r36)
  unreachable

str.ok.12:
  %r38 = add i64 %r35, 8
  %r39 = getelementptr i8, ptr %r32, i64 %r38
  %r40 = load i8, ptr %r39
  %r41 = zext i8 %r40 to i64
  %r42 = load ptr, ptr %r2
  %r43 = load i64, ptr %r31
  %r44 = load i64, ptr %r42
  %r45 = icmp uge i64 %r43, %r44
  br i1 %r45, label %str.oob_trap.13, label %str.ok.14

str.oob_trap.13:
  call void @sdr_bounds_fail64(i64 %r43, i64 %r44)
  unreachable

str.ok.14:
  %r46 = add i64 %r43, 8
  %r47 = getelementptr i8, ptr %r42, i64 %r46
  %r48 = load i8, ptr %r47
  %r49 = zext i8 %r48 to i64
  %r50 = icmp ne i64 %r41, %r49
  br i1 %r50, label %if.then.15, label %if.else.16

if.then.15:
  %r51 = load ptr, ptr %r19
  store i1 false, ptr %r51
  br label %if.cont.17

if.else.16:
  br label %if.cont.17

if.cont.17:
  %r52 = phi i8 [ 0, %if.then.15 ], [ 0, %if.else.16 ]
  %r53 = load ptr, ptr %r17
  %r54 = load i64, ptr %r31
  %r55 = add i64 %r54, 1
  store i64 %r55, ptr %r53
  br label %while.cond.4
}

define internal i64 @std.str.strHash(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca ptr
  %r7 = alloca i64
  %r8 = alloca ptr
  %r17 = alloca i64
  %r30 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = load i64, ptr %r2
  store i64 %r3, ptr %r4
  store i64 5381, ptr %r5
  store ptr %r5, ptr %r6
  store i64 0, ptr %r7
  store ptr %r7, ptr %r8
  br label %while.cond.1

while.cond.1:
  %r9 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r10 = icmp ne i32 %r9, 0
  br i1 %r10, label %gc.sp.slow.4, label %gc.sp.cont.5

while.body.2:
  %r15 = load ptr, ptr %r8
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r6
  %r19 = load i64, ptr %r18
  %r20 = mul i64 %r19, 33
  %r21 = load ptr, ptr %r1
  %r22 = load i64, ptr %r17
  %r23 = load i64, ptr %r21
  %r24 = icmp uge i64 %r22, %r23
  br i1 %r24, label %str.oob_trap.6, label %str.ok.7

while.end.3:
  %r37 = load ptr, ptr %r6
  %r38 = load i64, ptr %r37
  %r39 = and i64 %r38, 2147483647
  ret i64 %r39

gc.sp.slow.4:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.5

gc.sp.cont.5:
  %r11 = load ptr, ptr %r8
  %r12 = load i64, ptr %r11
  %r13 = load i64, ptr %r4
  %r14 = icmp slt i64 %r12, %r13
  br i1 %r14, label %while.body.2, label %while.end.3

str.oob_trap.6:
  call void @sdr_bounds_fail64(i64 %r22, i64 %r23)
  unreachable

str.ok.7:
  %r25 = add i64 %r22, 8
  %r26 = getelementptr i8, ptr %r21, i64 %r25
  %r27 = load i8, ptr %r26
  %r28 = zext i8 %r27 to i64
  %r29 = xor i64 %r20, %r28
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r6
  %r32 = load i64, ptr %r30
  %r33 = and i64 %r32, 2147483647
  store i64 %r33, ptr %r31
  %r34 = load ptr, ptr %r8
  %r35 = load i64, ptr %r17
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r34
  br label %while.cond.1
}

define internal { i32, i64 } @std.str.strIndexOfByte(ptr %arg0, i64 %arg1, i64 %arg2, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r16 = alloca i64
  %r17 = alloca ptr
  %r18 = alloca i64
  %r19 = alloca ptr
  %r32 = alloca i64
  %r54 = alloca i64
  store ptr %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  store i64 %arg2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r3
  %r8 = icmp slt i64 %r7, 0
  br i1 %r8, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  %r9 = load i64, ptr %r3
  %r10 = load i64, ptr %r6
  %r11 = icmp sgt i64 %r9, %r10
  br i1 %r11, label %if.then.4, label %if.else.5

if.cont.3:
  %r15 = phi i64 [ 0, %if.then.1 ], [ %r14, %if.cont.6 ]
  store i64 %r15, ptr %r16
  store ptr %r16, ptr %r17
  store i64 -1, ptr %r18
  store ptr %r18, ptr %r19
  br label %while.cond.7

if.then.4:
  %r12 = load i64, ptr %r6
  br label %if.cont.6

if.else.5:
  %r13 = load i64, ptr %r3
  br label %if.cont.6

if.cont.6:
  %r14 = phi i64 [ %r12, %if.then.4 ], [ %r13, %if.else.5 ]
  br label %if.cont.3

while.cond.7:
  %r20 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r21 = icmp ne i32 %r20, 0
  br i1 %r21, label %gc.sp.slow.10, label %gc.sp.cont.11

while.body.8:
  %r30 = load ptr, ptr %r17
  %r31 = load i64, ptr %r30
  store i64 %r31, ptr %r32
  %r33 = load ptr, ptr %r1
  %r34 = load i64, ptr %r32
  %r35 = load i64, ptr %r33
  %r36 = icmp uge i64 %r34, %r35
  br i1 %r36, label %str.oob_trap.14, label %str.ok.15

while.end.9:
  %r49 = load ptr, ptr %r19
  %r50 = load i64, ptr %r49
  %r51 = icmp sge i64 %r50, 0
  br i1 %r51, label %if.then.19, label %if.else.20

gc.sp.slow.10:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.11

gc.sp.cont.11:
  %r22 = load ptr, ptr %r17
  %r23 = load i64, ptr %r22
  %r24 = load i64, ptr %r6
  %r25 = icmp slt i64 %r23, %r24
  br i1 %r25, label %and.rhs.12, label %and.end.13

and.rhs.12:
  %r26 = load ptr, ptr %r19
  %r27 = load i64, ptr %r26
  %r28 = icmp slt i64 %r27, 0
  br label %and.end.13

and.end.13:
  %r29 = phi i1 [ false, %gc.sp.cont.11 ], [ %r28, %and.rhs.12 ]
  br i1 %r29, label %while.body.8, label %while.end.9

str.oob_trap.14:
  call void @sdr_bounds_fail64(i64 %r34, i64 %r35)
  unreachable

str.ok.15:
  %r37 = add i64 %r34, 8
  %r38 = getelementptr i8, ptr %r33, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  %r41 = load i64, ptr %r2
  %r42 = icmp eq i64 %r40, %r41
  br i1 %r42, label %if.then.16, label %if.else.17

if.then.16:
  %r43 = load ptr, ptr %r19
  %r44 = load i64, ptr %r32
  store i64 %r44, ptr %r43
  br label %if.cont.18

if.else.17:
  %r45 = load ptr, ptr %r17
  %r46 = load i64, ptr %r32
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r45
  br label %if.cont.18

if.cont.18:
  %r48 = phi i8 [ 0, %if.then.16 ], [ 0, %if.else.17 ]
  br label %while.cond.7

if.then.19:
  %r52 = load ptr, ptr %r19
  %r53 = load i64, ptr %r52
  store i64 %r53, ptr %r54
  %r55 = load i64, ptr %r54
  %r56 = insertvalue { i32, i64 } zeroinitializer, i32 1, 0
  %r57 = insertvalue { i32, i64 } %r56, i64 %r55, 1
  br label %if.cont.21

if.else.20:
  br label %if.cont.21

if.cont.21:
  %r58 = phi { i32, i64 } [ %r57, %if.then.19 ], [ zeroinitializer, %if.else.20 ]
  ret { i32, i64 } %r58
}

define internal i1 @std.str.strIsEmpty(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = load i64, ptr %r2
  %r4 = icmp eq i64 %r3, 0
  ret i1 %r4
}

define internal ptr @std.str.strJoin(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca { { i64, ptr }, { i64, i64 }, { i64, i64 } }
  %r15 = alloca i64
  %r20 = alloca i64
  %r23 = alloca ptr
  %r24 = alloca ptr
  %r26 = alloca ptr
  %r33 = alloca { ptr, ptr, ptr }
  %r36 = alloca ptr
  %r37 = alloca i1
  %r38 = alloca ptr
  %r39 = alloca i1
  %r40 = alloca ptr
  %r53 = alloca ptr
  %r56 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r6 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r5, i32 0, i32 0
  %r7 = getelementptr inbounds { i64, ptr }, ptr %r6, i32 0, i32 1
  %r8 = getelementptr i8, ptr %r7, i64 -8
  store i64 0, ptr %r8
  %r9 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r5, i32 0, i32 1
  %r10 = getelementptr inbounds { i64, i64 }, ptr %r9, i32 0, i32 1
  %r11 = getelementptr i8, ptr %r10, i64 -8
  store i64 0, ptr %r11
  %r12 = getelementptr inbounds { { i64, ptr }, { i64, i64 }, { i64, i64 } }, ptr %r5, i32 0, i32 2
  %r13 = getelementptr inbounds { i64, i64 }, ptr %r12, i32 0, i32 1
  %r14 = getelementptr i8, ptr %r13, i64 -8
  store i64 0, ptr %r14
  store i64 32, ptr %r15
  %r16 = load i64, ptr %r15
  %r17 = icmp slt i64 %r16, 32
  br i1 %r17, label %if.then.3, label %if.else.4

if.then.3:
  br label %if.cont.5

if.else.4:
  %r18 = load i64, ptr %r15
  br label %if.cont.5

if.cont.5:
  %r19 = phi i64 [ 32, %if.then.3 ], [ %r18, %if.else.4 ]
  store i64 %r19, ptr %r20
  %r21 = load i64, ptr %r20
  %r22 = call ptr @gc_alloc_atomic_uninit(i64 %r21)
  store ptr %r22, ptr %r7
  store ptr %r7, ptr %r23
  store i64 0, ptr %r10
  store ptr %r10, ptr %r24
  %r25 = load i64, ptr %r20
  store i64 %r25, ptr %r13
  store ptr %r13, ptr %r26
  %r27 = load ptr, ptr %r23
  %r28 = load ptr, ptr %r24
  %r29 = load ptr, ptr %r26
  %r30 = insertvalue { ptr, ptr, ptr } undef, ptr %r27, 0
  %r31 = insertvalue { ptr, ptr, ptr } %r30, ptr %r28, 1
  %r32 = insertvalue { ptr, ptr, ptr } %r31, ptr %r29, 2
  store { ptr, ptr, ptr } %r32, ptr %r33
  %r34 = load ptr, ptr %r1
  %r35 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr %r34, ptr %r35
  store ptr %r35, ptr %r36
  store i1 true, ptr %r37
  store ptr %r37, ptr %r38
  store i1 true, ptr %r39
  store ptr %r39, ptr %r40
  br label %while.cond.6

while.cond.6:
  %r41 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r42 = icmp ne i32 %r41, 0
  br i1 %r42, label %gc.sp.slow.9, label %gc.sp.cont.10

while.body.7:
  %r45 = load ptr, ptr %r36
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds { i32, [2 x i64] }, ptr %r46, i32 0, i32 0
  %r48 = load i32, ptr %r47
  switch i32 %r48, label %sw.fail.14 [ i32 0, label %sw.arm.12 i32 1, label %sw.arm.13 ]

while.end.8:
  %r73 = load ptr, ptr %r23
  %r74 = load ptr, ptr %r73
  %r75 = load ptr, ptr %r24
  %r76 = load i64, ptr %r75
  %r77 = add i64 %r76, 9
  %r78 = call ptr @gc_alloc_atomic_uninit(i64 %r77)
  store i64 %r76, ptr %r78
  %r79 = getelementptr i8, ptr %r78, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r79, ptr %r74, i64 %r76, i1 false)
  %r80 = getelementptr i8, ptr %r79, i64 %r76
  store i8 0, ptr %r80
  ret ptr %r78

gc.sp.slow.9:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.10

gc.sp.cont.10:
  %r43 = load ptr, ptr %r40
  %r44 = load i1, ptr %r43
  br i1 %r44, label %while.body.7, label %while.end.8

sw.cont.11:
  %r72 = phi i8 [ 0, %sw.arm.12 ], [ 0, %wb.done.19 ]
  br label %while.cond.6

sw.arm.12:
  %r49 = load ptr, ptr %r40
  store i1 false, ptr %r49
  br label %sw.cont.11

sw.arm.13:
  %r50 = getelementptr inbounds { i32, [2 x i64] }, ptr %r46, i32 0, i32 1
  %r51 = getelementptr inbounds { ptr, ptr }, ptr %r50, i32 0, i32 0
  %r52 = load ptr, ptr %r51
  store ptr %r52, ptr %r53
  %r54 = getelementptr inbounds { ptr, ptr }, ptr %r50, i32 0, i32 1
  %r55 = load ptr, ptr %r54
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r38
  %r58 = load i1, ptr %r57
  %r59 = xor i1 %r58, true
  br i1 %r59, label %if.then.15, label %if.else.16

sw.fail.14:
  call void @sdr_match_fail()
  unreachable

if.then.15:
  %r60 = load { ptr, ptr, ptr }, ptr %r33
  %r61 = load ptr, ptr %r2
  call void @"$gs$borrow$0$std.buf.bufPushStr"({ ptr, ptr, ptr } %r60, ptr %r61, ptr null)
  br label %if.cont.17

if.else.16:
  %r62 = load ptr, ptr %r38
  store i1 false, ptr %r62
  br label %if.cont.17

if.cont.17:
  %r63 = phi i8 [ 0, %if.then.15 ], [ 0, %if.else.16 ]
  %r64 = load { ptr, ptr, ptr }, ptr %r33
  %r65 = load ptr, ptr %r53
  call void @"$gs$borrow$0$std.buf.bufPushStr"({ ptr, ptr, ptr } %r64, ptr %r65, ptr null)
  %r66 = load ptr, ptr %r36
  %r67 = load ptr, ptr %r56
  store ptr %r67, ptr %r66
  %r68 = getelementptr i8, ptr %r66, i64 -8
  %r69 = load atomic i64, ptr %r68 monotonic, align 8
  %r70 = and i64 %r69, 8388610
  %r71 = icmp eq i64 %r70, 8388608
  br i1 %r71, label %wb.slow.18, label %wb.done.19

wb.slow.18:
  call void @gc_write_barrier(ptr %r66)
  br label %wb.done.19

wb.done.19:
  br label %sw.cont.11
}

define internal ptr @std.str.strSplitChar(ptr %arg0, i8 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca i8
  %r7 = alloca i64
  %r10 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r25 = alloca i64
  %r38 = alloca i64
  %r55 = alloca ptr
  %r59 = alloca ptr
  %r95 = alloca ptr
  %r98 = alloca ptr
  %r106 = alloca ptr
  %r107 = alloca ptr
  store ptr %arg0, ptr %r1
  store i8 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load i8, ptr %r2
  %r6 = zext i8 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r8
  store i64 %r9, ptr %r10
  %r11 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r11
  store ptr %r11, ptr %r12
  store i64 0, ptr %r13
  store ptr %r13, ptr %r14
  %r15 = call ptr @__sdr_tlab_alloc_masked(i64 16, i64 16777228, i64 8, i64 1)
  store ptr @.adt.tag.0, ptr %r15
  store ptr %r15, ptr %r16
  br label %while.cond.3

while.cond.3:
  %r17 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r18 = icmp ne i32 %r17, 0
  br i1 %r18, label %gc.sp.slow.6, label %gc.sp.cont.7

while.body.4:
  %r23 = load ptr, ptr %r14
  %r24 = load i64, ptr %r23
  store i64 %r24, ptr %r25
  %r26 = load ptr, ptr %r1
  %r27 = load i64, ptr %r25
  %r28 = load i64, ptr %r26
  %r29 = icmp uge i64 %r27, %r28
  br i1 %r29, label %str.oob_trap.8, label %str.ok.9

while.end.5:
  %r78 = load ptr, ptr %r1
  %r79 = load ptr, ptr %r12
  %r80 = load i64, ptr %r79
  %r81 = load i64, ptr %r10
  %r82 = load i64, ptr %r78
  %r83 = icmp slt i64 %r80, 0
  %r84 = icmp slt i64 %r81, %r80
  %r85 = icmp sgt i64 %r81, %r82
  %r86 = or i1 %r83, %r84
  %r87 = or i1 %r86, %r85
  br i1 %r87, label %sl.oob.17, label %sl.ok.18

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r19 = load ptr, ptr %r14
  %r20 = load i64, ptr %r19
  %r21 = load i64, ptr %r10
  %r22 = icmp slt i64 %r20, %r21
  br i1 %r22, label %while.body.4, label %while.end.5

str.oob_trap.8:
  call void @sdr_bounds_fail64(i64 %r27, i64 %r28)
  unreachable

str.ok.9:
  %r30 = add i64 %r27, 8
  %r31 = getelementptr i8, ptr %r26, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i64
  %r34 = load i64, ptr %r7
  %r35 = icmp eq i64 %r33, %r34
  br i1 %r35, label %if.then.10, label %if.else.11

if.then.10:
  %r36 = load ptr, ptr %r12
  %r37 = load i64, ptr %r36
  store i64 %r37, ptr %r38
  %r39 = load ptr, ptr %r1
  %r40 = load i64, ptr %r38
  %r41 = load i64, ptr %r25
  %r42 = load i64, ptr %r39
  %r43 = icmp slt i64 %r40, 0
  %r44 = icmp slt i64 %r41, %r40
  %r45 = icmp sgt i64 %r41, %r42
  %r46 = or i1 %r43, %r44
  %r47 = or i1 %r46, %r45
  br i1 %r47, label %sl.oob.13, label %sl.ok.14

if.else.11:
  br label %if.cont.12

if.cont.12:
  %r74 = phi i8 [ 0, %wb.done.16 ], [ 0, %if.else.11 ]
  %r75 = load ptr, ptr %r14
  %r76 = load i64, ptr %r25
  %r77 = add i64 %r76, 1
  store i64 %r77, ptr %r75
  br label %while.cond.3

sl.oob.13:
  call void @sdr_bounds_fail64(i64 %r41, i64 %r42)
  unreachable

sl.ok.14:
  %r48 = sub i64 %r41, %r40
  %r49 = add i64 %r48, 9
  %r50 = call ptr @gc_alloc_atomic_uninit(i64 %r49)
  store i64 %r48, ptr %r50
  %r51 = getelementptr i8, ptr %r50, i64 8
  %r52 = add i64 %r40, 8
  %r53 = getelementptr i8, ptr %r39, i64 %r52
  call void @llvm.memcpy.p0.p0.i64(ptr %r51, ptr %r53, i64 %r48, i1 false)
  %r54 = getelementptr i8, ptr %r51, i64 %r48
  store i8 0, ptr %r54
  store ptr %r50, ptr %r55
  %r56 = load ptr, ptr %r16
  %r57 = load ptr, ptr %r16
  %r58 = load ptr, ptr %r57
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r55
  %r61 = load ptr, ptr %r59
  %r62 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r63 = getelementptr inbounds { i32, [2 x i64] }, ptr %r62, i32 0, i32 0
  store i32 1, ptr %r63
  %r64 = getelementptr inbounds { i32, [2 x i64] }, ptr %r62, i32 0, i32 1
  %r65 = getelementptr inbounds { ptr, ptr }, ptr %r64, i32 0, i32 0
  store ptr %r60, ptr %r65
  %r66 = getelementptr inbounds { ptr, ptr }, ptr %r64, i32 0, i32 1
  store ptr %r61, ptr %r66
  store ptr %r62, ptr %r56
  %r67 = getelementptr i8, ptr %r56, i64 -8
  %r68 = load atomic i64, ptr %r67 monotonic, align 8
  %r69 = and i64 %r68, 8388610
  %r70 = icmp eq i64 %r69, 8388608
  br i1 %r70, label %wb.slow.15, label %wb.done.16

wb.slow.15:
  call void @gc_write_barrier(ptr %r56)
  br label %wb.done.16

wb.done.16:
  %r71 = load ptr, ptr %r12
  %r72 = load i64, ptr %r25
  %r73 = add i64 %r72, 1
  store i64 %r73, ptr %r71
  br label %if.cont.12

sl.oob.17:
  call void @sdr_bounds_fail64(i64 %r81, i64 %r82)
  unreachable

sl.ok.18:
  %r88 = sub i64 %r81, %r80
  %r89 = add i64 %r88, 9
  %r90 = call ptr @gc_alloc_atomic_uninit(i64 %r89)
  store i64 %r88, ptr %r90
  %r91 = getelementptr i8, ptr %r90, i64 8
  %r92 = add i64 %r80, 8
  %r93 = getelementptr i8, ptr %r78, i64 %r92
  call void @llvm.memcpy.p0.p0.i64(ptr %r91, ptr %r93, i64 %r88, i1 false)
  %r94 = getelementptr i8, ptr %r91, i64 %r88
  store i8 0, ptr %r94
  store ptr %r90, ptr %r95
  %r96 = load ptr, ptr %r16
  %r97 = load ptr, ptr %r96
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r95
  %r100 = load ptr, ptr %r98
  %r101 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 100663324, i64 24, i64 6)
  %r102 = getelementptr inbounds { i32, [2 x i64] }, ptr %r101, i32 0, i32 0
  store i32 1, ptr %r102
  %r103 = getelementptr inbounds { i32, [2 x i64] }, ptr %r101, i32 0, i32 1
  %r104 = getelementptr inbounds { ptr, ptr }, ptr %r103, i32 0, i32 0
  store ptr %r99, ptr %r104
  %r105 = getelementptr inbounds { ptr, ptr }, ptr %r103, i32 0, i32 1
  store ptr %r100, ptr %r105
  store ptr %r101, ptr %r106
  store ptr @.adt.tag.0, ptr %r107
  %r108 = load ptr, ptr %r106
  %r109 = load ptr, ptr %r107
  %r110 = call ptr @std.list.revLoop_String(ptr %r108, ptr %r109, ptr null)
  ret ptr %r110
}

define internal i1 @std.str.strStartsWith(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r12 = alloca i64
  %r13 = alloca ptr
  %r14 = alloca i1
  %r15 = alloca ptr
  %r27 = alloca i64
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r3
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = load i64, ptr %r6
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = load i64, ptr %r5
  %r11 = icmp sgt i64 %r9, %r10
  br i1 %r11, label %if.then.1, label %if.else.2

if.then.1:
  br label %if.cont.3

if.else.2:
  store i64 0, ptr %r12
  store ptr %r12, ptr %r13
  store i1 true, ptr %r14
  store ptr %r14, ptr %r15
  br label %while.cond.4

if.cont.3:
  %r52 = phi i1 [ false, %if.then.1 ], [ %r51, %while.end.6 ]
  ret i1 %r52

while.cond.4:
  %r16 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r17 = icmp ne i32 %r16, 0
  br i1 %r17, label %gc.sp.slow.7, label %gc.sp.cont.8

while.body.5:
  %r25 = load ptr, ptr %r13
  %r26 = load i64, ptr %r25
  store i64 %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r27
  %r30 = load i64, ptr %r28
  %r31 = icmp uge i64 %r29, %r30
  br i1 %r31, label %str.oob_trap.11, label %str.ok.12

while.end.6:
  %r50 = load ptr, ptr %r15
  %r51 = load i1, ptr %r50
  br label %if.cont.3

gc.sp.slow.7:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.8

gc.sp.cont.8:
  %r18 = load ptr, ptr %r13
  %r19 = load i64, ptr %r18
  %r20 = load i64, ptr %r8
  %r21 = icmp slt i64 %r19, %r20
  br i1 %r21, label %and.rhs.9, label %and.end.10

and.rhs.9:
  %r22 = load ptr, ptr %r15
  %r23 = load i1, ptr %r22
  br label %and.end.10

and.end.10:
  %r24 = phi i1 [ false, %gc.sp.cont.8 ], [ %r23, %and.rhs.9 ]
  br i1 %r24, label %while.body.5, label %while.end.6

str.oob_trap.11:
  call void @sdr_bounds_fail64(i64 %r29, i64 %r30)
  unreachable

str.ok.12:
  %r32 = add i64 %r29, 8
  %r33 = getelementptr i8, ptr %r28, i64 %r32
  %r34 = load i8, ptr %r33
  %r35 = zext i8 %r34 to i64
  %r36 = load ptr, ptr %r2
  %r37 = load i64, ptr %r27
  %r38 = load i64, ptr %r36
  %r39 = icmp uge i64 %r37, %r38
  br i1 %r39, label %str.oob_trap.13, label %str.ok.14

str.oob_trap.13:
  call void @sdr_bounds_fail64(i64 %r37, i64 %r38)
  unreachable

str.ok.14:
  %r40 = add i64 %r37, 8
  %r41 = getelementptr i8, ptr %r36, i64 %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  %r44 = icmp ne i64 %r35, %r43
  br i1 %r44, label %if.then.15, label %if.else.16

if.then.15:
  %r45 = load ptr, ptr %r15
  store i1 false, ptr %r45
  br label %if.cont.17

if.else.16:
  br label %if.cont.17

if.cont.17:
  %r46 = phi i8 [ 0, %if.then.15 ], [ 0, %if.else.16 ]
  %r47 = load ptr, ptr %r13
  %r48 = load i64, ptr %r27
  %r49 = add i64 %r48, 1
  store i64 %r49, ptr %r47
  br label %while.cond.4
}

define internal ptr @std.str.strTrim(ptr %arg0, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r6 = alloca ptr
  %r22 = alloca i64
  %r40 = alloca i64
  %r41 = alloca ptr
  %r59 = alloca i64
  store ptr %arg0, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = load i64, ptr %r2
  store i64 %r3, ptr %r4
  %r5 = call ptr @__sdr_tlab_alloc_atomic(i64 16, i64 9, i64 8)
  store i64 0, ptr %r5
  store ptr %r5, ptr %r6
  br label %while.cond.1

while.cond.1:
  %r7 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r8 = icmp ne i32 %r7, 0
  br i1 %r8, label %gc.sp.slow.4, label %gc.sp.cont.5

while.body.2:
  %r35 = load ptr, ptr %r6
  %r36 = load ptr, ptr %r6
  %r37 = load i64, ptr %r36
  %r38 = add i64 %r37, 1
  store i64 %r38, ptr %r35
  br label %while.cond.1

while.end.3:
  %r39 = load i64, ptr %r4
  store i64 %r39, ptr %r40
  store ptr %r40, ptr %r41
  br label %while.cond.16

gc.sp.slow.4:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.5

gc.sp.cont.5:
  %r9 = load ptr, ptr %r6
  %r10 = load i64, ptr %r9
  %r11 = load i64, ptr %r4
  %r12 = icmp slt i64 %r10, %r11
  br i1 %r12, label %and.rhs.6, label %and.end.7

and.rhs.6:
  %r13 = load ptr, ptr %r1
  %r14 = load ptr, ptr %r6
  %r15 = load i64, ptr %r14
  %r16 = load i64, ptr %r13
  %r17 = icmp uge i64 %r15, %r16
  br i1 %r17, label %str.oob_trap.8, label %str.ok.9

and.end.7:
  %r34 = phi i1 [ false, %gc.sp.cont.5 ], [ %r33, %or.end.15 ]
  br i1 %r34, label %while.body.2, label %while.end.3

str.oob_trap.8:
  call void @sdr_bounds_fail64(i64 %r15, i64 %r16)
  unreachable

str.ok.9:
  %r18 = add i64 %r15, 8
  %r19 = getelementptr i8, ptr %r13, i64 %r18
  %r20 = load i8, ptr %r19
  %r21 = zext i8 %r20 to i64
  store i64 %r21, ptr %r22
  %r23 = load i64, ptr %r22
  %r24 = icmp eq i64 %r23, 32
  br i1 %r24, label %or.end.11, label %or.rhs.10

or.rhs.10:
  %r25 = load i64, ptr %r22
  %r26 = icmp eq i64 %r25, 9
  br label %or.end.11

or.end.11:
  %r27 = phi i1 [ true, %str.ok.9 ], [ %r26, %or.rhs.10 ]
  br i1 %r27, label %or.end.13, label %or.rhs.12

or.rhs.12:
  %r28 = load i64, ptr %r22
  %r29 = icmp eq i64 %r28, 10
  br label %or.end.13

or.end.13:
  %r30 = phi i1 [ true, %or.end.11 ], [ %r29, %or.rhs.12 ]
  br i1 %r30, label %or.end.15, label %or.rhs.14

or.rhs.14:
  %r31 = load i64, ptr %r22
  %r32 = icmp eq i64 %r31, 13
  br label %or.end.15

or.end.15:
  %r33 = phi i1 [ true, %or.end.13 ], [ %r32, %or.rhs.14 ]
  br label %and.end.7

while.cond.16:
  %r42 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r43 = icmp ne i32 %r42, 0
  br i1 %r43, label %gc.sp.slow.19, label %gc.sp.cont.20

while.body.17:
  %r72 = load ptr, ptr %r41
  %r73 = load ptr, ptr %r41
  %r74 = load i64, ptr %r73
  %r75 = sub i64 %r74, 1
  store i64 %r75, ptr %r72
  br label %while.cond.16

while.end.18:
  %r76 = load ptr, ptr %r1
  %r77 = load ptr, ptr %r6
  %r78 = load i64, ptr %r77
  %r79 = load ptr, ptr %r41
  %r80 = load i64, ptr %r79
  %r81 = load i64, ptr %r76
  %r82 = icmp slt i64 %r78, 0
  %r83 = icmp slt i64 %r80, %r78
  %r84 = icmp sgt i64 %r80, %r81
  %r85 = or i1 %r82, %r83
  %r86 = or i1 %r85, %r84
  br i1 %r86, label %sl.oob.31, label %sl.ok.32

gc.sp.slow.19:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.20

gc.sp.cont.20:
  %r44 = load ptr, ptr %r41
  %r45 = load i64, ptr %r44
  %r46 = load ptr, ptr %r6
  %r47 = load i64, ptr %r46
  %r48 = icmp sgt i64 %r45, %r47
  br i1 %r48, label %and.rhs.21, label %and.end.22

and.rhs.21:
  %r49 = load ptr, ptr %r1
  %r50 = load ptr, ptr %r41
  %r51 = load i64, ptr %r50
  %r52 = sub i64 %r51, 1
  %r53 = load i64, ptr %r49
  %r54 = icmp uge i64 %r52, %r53
  br i1 %r54, label %str.oob_trap.23, label %str.ok.24

and.end.22:
  %r71 = phi i1 [ false, %gc.sp.cont.20 ], [ %r70, %or.end.30 ]
  br i1 %r71, label %while.body.17, label %while.end.18

str.oob_trap.23:
  call void @sdr_bounds_fail64(i64 %r52, i64 %r53)
  unreachable

str.ok.24:
  %r55 = add i64 %r52, 8
  %r56 = getelementptr i8, ptr %r49, i64 %r55
  %r57 = load i8, ptr %r56
  %r58 = zext i8 %r57 to i64
  store i64 %r58, ptr %r59
  %r60 = load i64, ptr %r59
  %r61 = icmp eq i64 %r60, 32
  br i1 %r61, label %or.end.26, label %or.rhs.25

or.rhs.25:
  %r62 = load i64, ptr %r59
  %r63 = icmp eq i64 %r62, 9
  br label %or.end.26

or.end.26:
  %r64 = phi i1 [ true, %str.ok.24 ], [ %r63, %or.rhs.25 ]
  br i1 %r64, label %or.end.28, label %or.rhs.27

or.rhs.27:
  %r65 = load i64, ptr %r59
  %r66 = icmp eq i64 %r65, 10
  br label %or.end.28

or.end.28:
  %r67 = phi i1 [ true, %or.end.26 ], [ %r66, %or.rhs.27 ]
  br i1 %r67, label %or.end.30, label %or.rhs.29

or.rhs.29:
  %r68 = load i64, ptr %r59
  %r69 = icmp eq i64 %r68, 13
  br label %or.end.30

or.end.30:
  %r70 = phi i1 [ true, %or.end.28 ], [ %r69, %or.rhs.29 ]
  br label %and.end.22

sl.oob.31:
  call void @sdr_bounds_fail64(i64 %r80, i64 %r81)
  unreachable

sl.ok.32:
  %r87 = sub i64 %r80, %r78
  %r88 = add i64 %r87, 9
  %r89 = call ptr @gc_alloc_atomic_uninit(i64 %r88)
  store i64 %r87, ptr %r89
  %r90 = getelementptr i8, ptr %r89, i64 8
  %r91 = add i64 %r78, 8
  %r92 = getelementptr i8, ptr %r76, i64 %r91
  call void @llvm.memcpy.p0.p0.i64(ptr %r90, ptr %r92, i64 %r87, i1 false)
  %r93 = getelementptr i8, ptr %r90, i64 %r87
  store i8 0, ptr %r93
  ret ptr %r89
}

define internal ptr @"std.list.mapLoop_Shape_Int$spec$21"(ptr %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r8 = alloca ptr
  %r15 = alloca ptr
  %r18 = alloca ptr
  %r47 = alloca double
  %r55 = alloca double
  %r58 = alloca double
  %r65 = alloca double
  %r68 = alloca double
  %r85 = alloca i64
  %r93 = alloca ptr
  store ptr %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 0
  %r7 = load i32, ptr %r6
  switch i32 %r7, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r97 = phi ptr [ %r11, %sw.arm.4 ], [ %r96, %sw.cont.7 ]
  ret ptr %r97

sw.arm.4:
  store ptr @.adt.tag.0, ptr %r8
  %r9 = load ptr, ptr %r2
  %r10 = load ptr, ptr %r8
  %r11 = tail call ptr @std.list.revLoop_Int(ptr %r9, ptr %r10, ptr null)
  br label %sw.cont.3

sw.arm.5:
  %r12 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 1
  %r13 = getelementptr inbounds { ptr, ptr }, ptr %r12, i32 0, i32 0
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = getelementptr inbounds { ptr, ptr }, ptr %r12, i32 0, i32 1
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r15
  %r20 = call ptr @__inst_Describe_Shape_describe(ptr %r19, ptr null)
  %r21 = load i64, ptr @.str.8
  %r22 = load i64, ptr %r20
  %r23 = add i64 %r21, %r22
  %r24 = add i64 %r23, 9
  %r25 = call ptr @gc_alloc_atomic_uninit(i64 %r24)
  store i64 %r23, ptr %r25
  %r26 = getelementptr i8, ptr %r25, i64 8
  %r27 = getelementptr i8, ptr @.str.8, i64 8
  %r28 = getelementptr i8, ptr %r20, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r26, ptr %r27, i64 %r21, i1 false)
  %r29 = getelementptr i8, ptr %r26, i64 %r21
  call void @llvm.memcpy.p0.p0.i64(ptr %r29, ptr %r28, i64 %r22, i1 false)
  %r30 = getelementptr i8, ptr %r26, i64 %r23
  store i8 0, ptr %r30
  %r31 = load i64, ptr %r25
  %r32 = load i64, ptr @.str.9
  %r33 = add i64 %r31, %r32
  %r34 = add i64 %r33, 9
  %r35 = call ptr @gc_alloc_atomic_uninit(i64 %r34)
  store i64 %r33, ptr %r35
  %r36 = getelementptr i8, ptr %r35, i64 8
  %r37 = getelementptr i8, ptr %r25, i64 8
  %r38 = getelementptr i8, ptr @.str.9, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r36, ptr %r37, i64 %r31, i1 false)
  %r39 = getelementptr i8, ptr %r36, i64 %r31
  call void @llvm.memcpy.p0.p0.i64(ptr %r39, ptr %r38, i64 %r32, i1 false)
  %r40 = getelementptr i8, ptr %r36, i64 %r33
  store i8 0, ptr %r40
  %r41 = load ptr, ptr %r15
  %r42 = getelementptr inbounds { i32, [2 x i64] }, ptr %r41, i32 0, i32 0
  %r43 = load i32, ptr %r42
  switch i32 %r43, label %sw.fail.11 [ i32 0, label %sw.arm.8 i32 1, label %sw.arm.9 i32 2, label %sw.arm.10 ]

sw.fail.6:
  call void @sdr_match_fail()
  unreachable

sw.cont.7:
  %r73 = phi double [ %r51, %sw.arm.8 ], [ %r61, %sw.arm.9 ], [ %r72, %sw.arm.10 ]
  %r74 = call ptr @std.str.floatToStr(double %r73, ptr null)
  %r75 = load i64, ptr %r35
  %r76 = load i64, ptr %r74
  %r77 = add i64 %r75, %r76
  %r78 = add i64 %r77, 9
  %r79 = call ptr @gc_alloc_atomic_uninit(i64 %r78)
  store i64 %r77, ptr %r79
  %r80 = getelementptr i8, ptr %r79, i64 8
  %r81 = getelementptr i8, ptr %r35, i64 8
  %r82 = getelementptr i8, ptr %r74, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r80, ptr %r81, i64 %r75, i1 false)
  %r83 = getelementptr i8, ptr %r80, i64 %r75
  call void @llvm.memcpy.p0.p0.i64(ptr %r83, ptr %r82, i64 %r76, i1 false)
  %r84 = getelementptr i8, ptr %r80, i64 %r77
  store i8 0, ptr %r84
  call void @sdr_print_ln(ptr %r79, ptr null)
  store i64 0, ptr %r85
  %r86 = load i64, ptr %r85
  %r87 = load ptr, ptr %r2
  %r88 = call ptr @__sdr_tlab_alloc_masked(i64 32, i64 67108892, i64 24, i64 4)
  %r89 = getelementptr inbounds { i32, [2 x i64] }, ptr %r88, i32 0, i32 0
  store i32 1, ptr %r89
  %r90 = getelementptr inbounds { i32, [2 x i64] }, ptr %r88, i32 0, i32 1
  %r91 = getelementptr inbounds { i64, ptr }, ptr %r90, i32 0, i32 0
  store i64 %r86, ptr %r91
  %r92 = getelementptr inbounds { i64, ptr }, ptr %r90, i32 0, i32 1
  store ptr %r87, ptr %r92
  store ptr %r88, ptr %r93
  %r94 = load ptr, ptr %r18
  %r95 = load ptr, ptr %r93
  %r96 = tail call ptr @"std.list.mapLoop_Shape_Int$spec$21"(ptr %r94, ptr %r95, ptr null)
  br label %sw.cont.3

sw.arm.8:
  %r44 = getelementptr inbounds { i32, [2 x i64] }, ptr %r41, i32 0, i32 1
  %r45 = getelementptr inbounds { double }, ptr %r44, i32 0, i32 0
  %r46 = load double, ptr %r45
  store double %r46, ptr %r47
  %r48 = load double, ptr %r47
  %r49 = fmul double 0x400921FB54442D18, %r48
  %r50 = load double, ptr %r47
  %r51 = fmul double %r49, %r50
  br label %sw.cont.7

sw.arm.9:
  %r52 = getelementptr inbounds { i32, [2 x i64] }, ptr %r41, i32 0, i32 1
  %r53 = getelementptr inbounds { double, double }, ptr %r52, i32 0, i32 0
  %r54 = load double, ptr %r53
  store double %r54, ptr %r55
  %r56 = getelementptr inbounds { double, double }, ptr %r52, i32 0, i32 1
  %r57 = load double, ptr %r56
  store double %r57, ptr %r58
  %r59 = load double, ptr %r55
  %r60 = load double, ptr %r58
  %r61 = fmul double %r59, %r60
  br label %sw.cont.7

sw.arm.10:
  %r62 = getelementptr inbounds { i32, [2 x i64] }, ptr %r41, i32 0, i32 1
  %r63 = getelementptr inbounds { double, double }, ptr %r62, i32 0, i32 0
  %r64 = load double, ptr %r63
  store double %r64, ptr %r65
  %r66 = getelementptr inbounds { double, double }, ptr %r62, i32 0, i32 1
  %r67 = load double, ptr %r66
  store double %r67, ptr %r68
  %r69 = load double, ptr %r65
  %r70 = fmul double 0x3FE0000000000000, %r69
  %r71 = load double, ptr %r68
  %r72 = fmul double %r70, %r71
  br label %sw.cont.7

sw.fail.11:
  call void @sdr_match_fail()
  unreachable
}

define internal double @"std.list.listFold_Shape_Float$spec$36"(ptr %arg0, double %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca ptr
  %r2 = alloca double
  %r12 = alloca ptr
  %r15 = alloca ptr
  %r24 = alloca double
  %r32 = alloca double
  %r35 = alloca double
  %r42 = alloca double
  %r45 = alloca double
  store ptr %arg0, ptr %r1
  store double %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 0
  %r7 = load i32, ptr %r6
  switch i32 %r7, label %sw.fail.6 [ i32 0, label %sw.arm.4 i32 1, label %sw.arm.5 ]

sw.cont.3:
  %r53 = phi double [ %r8, %sw.arm.4 ], [ %r52, %sw.cont.7 ]
  ret double %r53

sw.arm.4:
  %r8 = load double, ptr %r2
  br label %sw.cont.3

sw.arm.5:
  %r9 = getelementptr inbounds { i32, [2 x i64] }, ptr %r5, i32 0, i32 1
  %r10 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 0
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r13 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 1
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load double, ptr %r2
  %r18 = load ptr, ptr %r12
  %r19 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 0
  %r20 = load i32, ptr %r19
  switch i32 %r20, label %sw.fail.11 [ i32 0, label %sw.arm.8 i32 1, label %sw.arm.9 i32 2, label %sw.arm.10 ]

sw.fail.6:
  call void @sdr_match_fail()
  unreachable

sw.cont.7:
  %r50 = phi double [ %r28, %sw.arm.8 ], [ %r38, %sw.arm.9 ], [ %r49, %sw.arm.10 ]
  %r51 = fadd double %r17, %r50
  %r52 = tail call double @"std.list.listFold_Shape_Float$spec$36"(ptr %r16, double %r51, ptr null)
  br label %sw.cont.3

sw.arm.8:
  %r21 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 1
  %r22 = getelementptr inbounds { double }, ptr %r21, i32 0, i32 0
  %r23 = load double, ptr %r22
  store double %r23, ptr %r24
  %r25 = load double, ptr %r24
  %r26 = fmul double 0x400921FB54442D18, %r25
  %r27 = load double, ptr %r24
  %r28 = fmul double %r26, %r27
  br label %sw.cont.7

sw.arm.9:
  %r29 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 1
  %r30 = getelementptr inbounds { double, double }, ptr %r29, i32 0, i32 0
  %r31 = load double, ptr %r30
  store double %r31, ptr %r32
  %r33 = getelementptr inbounds { double, double }, ptr %r29, i32 0, i32 1
  %r34 = load double, ptr %r33
  store double %r34, ptr %r35
  %r36 = load double, ptr %r32
  %r37 = load double, ptr %r35
  %r38 = fmul double %r36, %r37
  br label %sw.cont.7

sw.arm.10:
  %r39 = getelementptr inbounds { i32, [2 x i64] }, ptr %r18, i32 0, i32 1
  %r40 = getelementptr inbounds { double, double }, ptr %r39, i32 0, i32 0
  %r41 = load double, ptr %r40
  store double %r41, ptr %r42
  %r43 = getelementptr inbounds { double, double }, ptr %r39, i32 0, i32 1
  %r44 = load double, ptr %r43
  store double %r44, ptr %r45
  %r46 = load double, ptr %r42
  %r47 = fmul double 0x3FE0000000000000, %r46
  %r48 = load double, ptr %r45
  %r49 = fmul double %r47, %r48
  br label %sw.cont.7

sw.fail.11:
  call void @sdr_match_fail()
  unreachable
}

define internal void @"$gs$borrow$0$std.buf.ensureExtra"({ ptr, ptr, ptr } %arg0, i64 %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca i64
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca ptr
  %r14 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r29 = alloca i64
  %r46 = alloca i64
  %r57 = alloca i64
  %r59 = alloca i64
  %r60 = alloca ptr
  %r67 = alloca i64
  %r78 = alloca i64
  %r81 = alloca ptr
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store i64 %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.5

match.cont.3:
  %r97 = phi i8 [ %r96, %if.cont.15 ]
  ret void

match.fail.4:
  call void @sdr_match_fail()
  unreachable

match.test.5:
  %r6 = extractvalue { ptr, ptr, ptr } %r5, 0
  store ptr %r6, ptr %r7
  %r8 = extractvalue { ptr, ptr, ptr } %r5, 1
  store ptr %r8, ptr %r9
  %r10 = extractvalue { ptr, ptr, ptr } %r5, 2
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r9
  %r13 = load i64, ptr %r12
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r11
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = and i64 62, 63
  %r19 = shl i64 1, %r18
  %r20 = sub i64 %r19, 1
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 2, 0
  br i1 %r23, label %div.zero.6, label %div.nonzero.7

div.zero.6:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.7:
  %r24 = icmp eq i64 %r22, -9223372036854775808
  %r25 = icmp eq i64 2, -1
  %r26 = and i1 %r24, %r25
  br i1 %r26, label %div.ov.8, label %div.normal.9

div.ov.8:
  br label %div.done.10

div.normal.9:
  %r27 = sdiv i64 %r22, 2
  br label %div.done.10

div.done.10:
  %r28 = phi i64 [ -9223372036854775808, %div.ov.8 ], [ %r27, %div.normal.9 ]
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r2
  %r31 = icmp slt i64 %r30, 0
  br i1 %r31, label %or.end.12, label %or.rhs.11

or.rhs.11:
  %r32 = load i64, ptr %r2
  %r33 = load i64, ptr %r21
  %r34 = load i64, ptr %r14
  %r35 = sub i64 %r33, %r34
  %r36 = icmp sgt i64 %r32, %r35
  br label %or.end.12

or.end.12:
  %r37 = phi i1 [ true, %div.done.10 ], [ %r36, %or.rhs.11 ]
  br i1 %r37, label %if.then.13, label %if.else.14

if.then.13:
  call void @sdr_panic_len(ptr @.str.13)
  unreachable

if.else.14:
  %r38 = load i64, ptr %r14
  %r39 = load i64, ptr %r2
  %r40 = add i64 %r38, %r39
  %r41 = load i64, ptr %r17
  %r42 = icmp sgt i64 %r40, %r41
  br i1 %r42, label %if.then.17, label %if.else.18

if.cont.15:
  %r96 = phi i8 [ 0, %panic.after.16 ], [ %r95, %if.cont.19 ]
  br label %match.cont.3

panic.after.16:
  br label %if.cont.15

if.then.17:
  %r43 = load i64, ptr %r14
  %r44 = load i64, ptr %r2
  %r45 = add i64 %r43, %r44
  store i64 %r45, ptr %r46
  %r47 = load i64, ptr %r17
  %r48 = icmp slt i64 %r47, 32
  br i1 %r48, label %if.then.20, label %if.else.21

if.else.18:
  br label %if.cont.19

if.cont.19:
  %r95 = phi i8 [ 0, %if.cont.34 ], [ 0, %if.else.18 ]
  br label %if.cont.15

if.then.20:
  br label %if.cont.22

if.else.21:
  %r49 = load i64, ptr %r17
  %r50 = load i64, ptr %r29
  %r51 = icmp sge i64 %r49, %r50
  br i1 %r51, label %if.then.23, label %if.else.24

if.cont.22:
  %r56 = phi i64 [ 32, %if.then.20 ], [ %r55, %if.cont.25 ]
  store i64 %r56, ptr %r57
  %r58 = load i64, ptr %r57
  store i64 %r58, ptr %r59
  store ptr %r59, ptr %r60
  br label %while.cond.26

if.then.23:
  %r52 = load i64, ptr %r21
  br label %if.cont.25

if.else.24:
  %r53 = load i64, ptr %r17
  %r54 = mul i64 %r53, 2
  br label %if.cont.25

if.cont.25:
  %r55 = phi i64 [ %r52, %if.then.23 ], [ %r54, %if.else.24 ]
  br label %if.cont.22

while.cond.26:
  %r61 = load ptr, ptr %r60
  %r62 = load i64, ptr %r61
  %r63 = load i64, ptr %r46
  %r64 = icmp slt i64 %r62, %r63
  br i1 %r64, label %while.body.27, label %while.end.28

while.body.27:
  %r65 = load ptr, ptr %r60
  %r66 = load i64, ptr %r65
  store i64 %r66, ptr %r67
  %r68 = load ptr, ptr %r60
  %r69 = load i64, ptr %r67
  %r70 = load i64, ptr %r29
  %r71 = icmp sge i64 %r69, %r70
  br i1 %r71, label %if.then.29, label %if.else.30

while.end.28:
  %r76 = load ptr, ptr %r60
  %r77 = load i64, ptr %r76
  store i64 %r77, ptr %r78
  %r79 = load i64, ptr %r78
  %r80 = call ptr @gc_alloc_atomic_uninit(i64 %r79)
  store ptr %r80, ptr %r81
  %r82 = load i64, ptr %r14
  %r83 = icmp sgt i64 %r82, 0
  br i1 %r83, label %if.then.32, label %if.else.33

if.then.29:
  %r72 = load i64, ptr %r21
  br label %if.cont.31

if.else.30:
  %r73 = load i64, ptr %r67
  %r74 = mul i64 %r73, 2
  br label %if.cont.31

if.cont.31:
  %r75 = phi i64 [ %r72, %if.then.29 ], [ %r74, %if.else.30 ]
  store i64 %r75, ptr %r68
  br label %while.cond.26

if.then.32:
  %r84 = load ptr, ptr %r81
  %r85 = load ptr, ptr %r7
  %r86 = load ptr, ptr %r85
  %r87 = load i64, ptr %r14
  %r88 = getelementptr i8, ptr %r84, i64 0
  %r89 = getelementptr i8, ptr %r86, i64 0
  call void @llvm.memmove.p0.p0.i64(ptr %r88, ptr %r89, i64 %r87, i1 false)
  br label %if.cont.34

if.else.33:
  br label %if.cont.34

if.cont.34:
  %r90 = phi i8 [ 0, %if.then.32 ], [ 0, %if.else.33 ]
  %r91 = load ptr, ptr %r7
  %r92 = load ptr, ptr %r81
  store ptr %r92, ptr %r91
  %r93 = load ptr, ptr %r11
  %r94 = load i64, ptr %r78
  store i64 %r94, ptr %r93
  br label %if.cont.19
}

define internal void @"$gs$borrow$0$std.buf.bufPushStr"({ ptr, ptr, ptr } %arg0, ptr %arg1, ptr %fvs) nounwind {
entry:
  %r1 = alloca { ptr, ptr, ptr }
  %r2 = alloca ptr
  %r7 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca i64
  store { ptr, ptr, ptr } %arg0, ptr %r1
  store ptr %arg1, ptr %r2
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.1, label %gc.sp.cont.2

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r5 = load ptr, ptr %r2
  %r6 = load i64, ptr %r5
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r7
  %r9 = icmp sgt i64 %r8, 0
  br i1 %r9, label %if.then.3, label %if.else.4

if.then.3:
  %r10 = load { ptr, ptr, ptr }, ptr %r1
  %r11 = load i64, ptr %r7
  call void @"$gs$borrow$0$std.buf.ensureExtra"({ ptr, ptr, ptr } %r10, i64 %r11, ptr null)
  %r12 = load { ptr, ptr, ptr }, ptr %r1
  br label %match.test.8

if.else.4:
  br label %if.cont.5

if.cont.5:
  %r32 = phi i8 [ %r31, %match.cont.6 ], [ 0, %if.else.4 ]
  ret void

match.cont.6:
  %r31 = phi i8 [ 0, %match.test.8 ]
  br label %if.cont.5

match.fail.7:
  call void @sdr_match_fail()
  unreachable

match.test.8:
  %r13 = extractvalue { ptr, ptr, ptr } %r12, 0
  store ptr %r13, ptr %r14
  %r15 = extractvalue { ptr, ptr, ptr } %r12, 1
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = load i64, ptr %r17
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r14
  %r21 = load ptr, ptr %r20
  %r22 = load i64, ptr %r19
  %r23 = load ptr, ptr %r2
  %r24 = load i64, ptr %r7
  %r25 = getelementptr i8, ptr %r23, i64 8
  %r26 = getelementptr i8, ptr %r21, i64 %r22
  call void @llvm.memcpy.p0.p0.i64(ptr %r26, ptr %r25, i64 %r24, i1 false)
  %r27 = load ptr, ptr %r16
  %r28 = load i64, ptr %r19
  %r29 = load i64, ptr %r7
  %r30 = add i64 %r28, %r29
  store i64 %r30, ptr %r27
  br label %match.cont.6
}


