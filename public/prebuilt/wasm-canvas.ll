; ModuleID = 'sidra_module'
source_filename = "sidra_module"

@__sdr_argc = internal global i32 0
@__sdr_argv = internal global ptr null
@__sdr_gc_stw_requested = external global i32
@__sdr_tls_thread = external thread_local global ptr
declare i64 @llvm.cttz.i64(i64, i1 immarg) nounwind willreturn memory(none)
declare i32 @memcmp(ptr, ptr, i64) nounwind willreturn memory(argmem: read)
define internal i1 @__sdr_str_eq_len(ptr %a, ptr %b) nounwind willreturn memory(argmem: read) {
entry:
  %same = icmp eq ptr %a, %b
  br i1 %same, label %ret_true, label %chk_null
chk_null:
  %anull = icmp eq ptr %a, null
  %bnull = icmp eq ptr %b, null
  %anynull = or i1 %anull, %bnull
  br i1 %anynull, label %ret_false, label %chk_len
chk_len:
  %la0 = load i64, ptr %a, align 8, !invariant.group !0, !tbaa !4, !range !9
  %lb0 = load i64, ptr %b, align 8, !invariant.group !0, !tbaa !4, !range !9
  %la_neg = icmp slt i64 %la0, 0
  %la = select i1 %la_neg, i64 0, i64 %la0
  %lb_neg = icmp slt i64 %lb0, 0
  %lb = select i1 %lb_neg, i64 0, i64 %lb0
  %leq = icmp eq i64 %la, %lb
  br i1 %leq, label %chk_empty, label %ret_false
chk_empty:
  %empty = icmp eq i64 %la, 0
  br i1 %empty, label %ret_true, label %cmp_bytes
cmp_bytes:
  %pa = getelementptr inbounds i8, ptr %a, i64 8
  %pb = getelementptr inbounds i8, ptr %b, i64 8
  %r = call i32 @memcmp(ptr %pa, ptr %pb, i64 %la) nounwind willreturn memory(argmem: read)
  %eq = icmp eq i32 %r, 0
  ret i1 %eq
ret_true:
  ret i1 true
ret_false:
  ret i1 false
}
define internal i64 @__sdr_str_hash_len(ptr %s) nounwind {
entry:
  %isnull = icmp eq ptr %s, null
  br i1 %isnull, label %finish, label %load_len
load_len:
  %len = load i64, ptr %s, align 8, !invariant.group !0, !tbaa !4, !range !9
  %pos = icmp sgt i64 %len, 0
  br i1 %pos, label %chunk_head, label %finish
chunk_head:
  %ci = phi i64 [ 0, %load_len ], [ %ci_next, %chunk_sp ], [ %ci_next, %chunk_sp_slow ]
  %ch = phi i64 [ -2128831035, %load_len ], [ %h_after_rem, %chunk_sp ], [ %h_after_rem, %chunk_sp_slow ]
  %rem = sub i64 %len, %ci
  %is_big = icmp sgt i64 %rem, 4096
  %cstep = select i1 %is_big, i64 4096, i64 %rem
  %cend = add i64 %ci, %cstep
  %c4end = sub i64 %cend, 3
  %has4 = icmp slt i64 %ci, %c4end
  br i1 %has4, label %loop4, label %rem_check
loop4:
  %i4 = phi i64 [ %ci, %chunk_head ], [ %i4_next, %loop4 ]
  %h4 = phi i64 [ %ch, %chunk_head ], [ %h4_3, %loop4 ]
  %off0 = add i64 %i4, 8
  %p0 = getelementptr inbounds i8, ptr %s, i64 %off0
  %b0 = load i8, ptr %p0, align 1, !tbaa !6
  %z0 = zext i8 %b0 to i64
  %x0 = xor i64 %h4, %z0
  %h4_0 = mul i64 %x0, 16777619
  %p1 = getelementptr inbounds i8, ptr %p0, i64 1
  %b1 = load i8, ptr %p1, align 1, !tbaa !6
  %z1 = zext i8 %b1 to i64
  %x1 = xor i64 %h4_0, %z1
  %h4_1 = mul i64 %x1, 16777619
  %p2 = getelementptr inbounds i8, ptr %p0, i64 2
  %b2 = load i8, ptr %p2, align 1, !tbaa !6
  %z2 = zext i8 %b2 to i64
  %x2 = xor i64 %h4_1, %z2
  %h4_2 = mul i64 %x2, 16777619
  %p3 = getelementptr inbounds i8, ptr %p0, i64 3
  %b3 = load i8, ptr %p3, align 1, !tbaa !6
  %z3 = zext i8 %b3 to i64
  %x3 = xor i64 %h4_2, %z3
  %h4_3 = mul i64 %x3, 16777619
  %i4_next = add i64 %i4, 4
  %more4 = icmp slt i64 %i4_next, %c4end
  br i1 %more4, label %loop4, label %rem_check
rem_check:
  %ir0 = phi i64 [ %ci, %chunk_head ], [ %i4_next, %loop4 ]
  %hr0 = phi i64 [ %ch, %chunk_head ], [ %h4_3, %loop4 ]
  %has1 = icmp slt i64 %ir0, %cend
  br i1 %has1, label %loop1, label %chunk_tail
loop1:
  %i1 = phi i64 [ %ir0, %rem_check ], [ %i1_next, %loop1 ]
  %h1 = phi i64 [ %hr0, %rem_check ], [ %h1_next, %loop1 ]
  %off1 = add i64 %i1, 8
  %pr = getelementptr inbounds i8, ptr %s, i64 %off1
  %br = load i8, ptr %pr, align 1, !tbaa !6
  %zr = zext i8 %br to i64
  %xr = xor i64 %h1, %zr
  %h1_next = mul i64 %xr, 16777619
  %i1_next = add i64 %i1, 1
  %more1 = icmp slt i64 %i1_next, %cend
  br i1 %more1, label %loop1, label %chunk_tail
chunk_tail:
  %ci_next = phi i64 [ %ir0, %rem_check ], [ %i1_next, %loop1 ]
  %h_after_rem = phi i64 [ %hr0, %rem_check ], [ %h1_next, %loop1 ]
  %more_chunks = icmp slt i64 %ci_next, %len
  br i1 %more_chunks, label %chunk_sp, label %finish
chunk_sp:
  %stw = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %need_sp = icmp ne i32 %stw, 0
  br i1 %need_sp, label %chunk_sp_slow, label %chunk_head, !prof !10
chunk_sp_slow:
  call void @gc_safepoint_slow()
  br label %chunk_head
finish:
  %hf = phi i64 [ -2128831035, %entry ], [ -2128831035, %load_len ], [ %h_after_rem, %chunk_tail ]
  %s1 = lshr i64 %hf, 16
  %x1m = xor i64 %hf, %s1
  %m1 = mul i64 %x1m, 73244475
  %s2 = lshr i64 %m1, 16
  %x2m = xor i64 %m1, %s2
  %m2 = mul i64 %x2m, 73244475
  %s3 = lshr i64 %m2, 16
  %m3 = xor i64 %m2, %s3
  %res = and i64 %m3, 2147483647
  ret i64 %res
}
define internal noalias nonnull ptr @__sdr_tlab_alloc_atomic(i64 %bucketOff, i64 %slotSz, i64 %hdrConst, i64 %byteSz) nounwind {
entry:
  %self = load ptr, ptr @__sdr_tls_thread, align 8
  %has_thr = icmp ne ptr %self, null
  br i1 %has_thr, label %thr, label %slow, !prof !11
thr:
  %page_pp = getelementptr inbounds i8, ptr %self, i64 %bucketOff
  %page = load ptr, ptr %page_pp, align 8
  %has_page = icmp ne ptr %page, null
  br i1 %has_page, label %page_ok, label %slow, !prof !11
page_ok:
  %fc_p = getelementptr inbounds i8, ptr %page, i64 16
  %fc = load i64, ptr %fc_p, align 8
  %has_slot = icmp ne i64 %fc, 0
  br i1 %has_slot, label %fast, label %slow, !prof !11
fast:
  %bit = call i64 @llvm.cttz.i64(i64 %fc, i1 true)
  %fc_m1 = sub i64 %fc, 1
  %fc_next = and i64 %fc, %fc_m1
  store i64 %fc_next, ptr %fc_p, align 8
  %w_p = getelementptr inbounds i8, ptr %page, i64 40
  %w16 = load i16, ptr %w_p, align 2
  %w = zext i16 %w16 to i64
  %ab_base = getelementptr inbounds i8, ptr %page, i64 48
  %ab_p = getelementptr inbounds i64, ptr %ab_base, i64 %w
  %ab_old = load i64, ptr %ab_p, align 8
  %abit = shl i64 1, %bit
  %ab_new = or i64 %ab_old, %abit
  store i64 %ab_new, ptr %ab_p, align 8
  %w_sh = shl i64 %w, 6
  %slot_idx = add i64 %w_sh, %bit
  %byte_off = mul i64 %slot_idx, %slotSz
  %base_p = getelementptr inbounds i8, ptr %page, i64 24
  %base = load ptr, ptr %base_p, align 8
  %hdr_p = getelementptr inbounds i8, ptr %base, i64 %byte_off
  store i64 %hdrConst, ptr %hdr_p, align 8
  %res = getelementptr inbounds i8, ptr %hdr_p, i64 8
  %res_l = call ptr @llvm.launder.invariant.group.p0(ptr %res)
  ret ptr %res_l
slow:
  %sres = tail call ptr @gc_alloc_atomic_uninit_slab_v1(i64 %byteSz) cold
  ret ptr %sres
}
define internal noalias nonnull ptr @__sdr_tlab_alloc_masked(i64 %totalBytes, i64 %hdrConst, i64 %byteSz, i64 %ptrMask) nounwind {
entry:
  %self = load ptr, ptr @__sdr_tls_thread, align 8
  %has_thr = icmp ne ptr %self, null
  br i1 %has_thr, label %thr, label %slow, !prof !11
thr:
  %nurs = load ptr, ptr %self, align 8
  %has_nurs = icmp ne ptr %nurs, null
  br i1 %has_nurs, label %nurs_ok, label %slow, !prof !11
nurs_ok:
  %cur = load ptr, ptr %nurs, align 8
  %end_p = getelementptr inbounds i8, ptr %nurs, i64 8
  %end = load ptr, ptr %end_p, align 8
  %next = getelementptr inbounds i8, ptr %cur, i64 %totalBytes
  %fits = icmp ule ptr %next, %end
  br i1 %fits, label %fast, label %slow, !prof !11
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
  %res_l = call ptr @llvm.launder.invariant.group.p0(ptr %res)
  ret ptr %res_l
slow:
  %sres = tail call ptr @gc_alloc_masked_uninit(i64 %byteSz, i64 %ptrMask) cold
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
declare ptr @llvm.launder.invariant.group.p0(ptr)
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
declare void @gc_enable_generational_atomic() nounwind
declare void @gc_run_globals_init_once(ptr, ptr) nounwind
declare i64 @gc_host_enter(ptr) nounwind
declare i64 @gc_host_enter_atomic(ptr) nounwind
declare void @gc_host_leave(i64) nounwind
declare noalias nonnull ptr @gc_alloc_atomic_uninit_slab_v1(i64) nounwind
declare noalias nonnull ptr @gc_alloc_masked(i64, i64) nounwind
declare noalias nonnull ptr @gc_alloc_masked_uninit(i64, i64) nounwind
declare noalias nonnull ptr @gc_alloc_typed(i64, ptr) nounwind
declare noalias nonnull ptr @gc_alloc_typed_array(i64, ptr) nounwind
declare void @gc_write_barrier(ptr) cold nounwind
declare void @gc_write_barrier_slot(ptr, ptr, i64) cold nounwind
declare void @gc_safepoint_slow() cold nounwind
declare void @gc_enter_blocking_capture() nounwind
declare void @gc_leave_blocking() nounwind
declare i64 @strlen(ptr) nounwind willreturn memory(argmem: read)
declare double @strtod(ptr, ptr) nounwind
declare i32 @sdr_fmt_f64(double, ptr, i32) nounwind
declare i64 @sdr_sys_rand_seed() nounwind
declare ptr @sdr_sys_host_os() nounwind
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

@.str.0 = private unnamed_addr constant { i64, [65 x i8] } { i64 64, [65 x i8] c"Canvas2D module ready \E2\80\94 rendering 60fps via sdr_frame(t, w, h)\00" }, align 8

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
  call void @gc_enable_generational_atomic()
  call void @__sidra_main()
  ret i32 0
}

define internal void @__sdr_fn_sdr_frame(double %arg0, double %arg1, double %arg2, ptr noundef %fvs) nounwind {
entry:
  %r8 = alloca i64, align 8
  %r33 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_clear(i64 250, i64 249, i64 246)
  call void @gc_leave_blocking()
  %r3 = fmul double %arg1, 0x3FE0000000000000
  %r4 = fmul double %arg2, 0x3FE0000000000000
  %r5 = fcmp olt double %arg1, %arg2
  %r6 = select i1 %r5, double %arg1, double %arg2
  %r7 = fmul double %r6, 0x3FD3D70A3D70A3D7
  store i64 0, ptr %r8, !tbaa !13
  %r9 = fmul double %arg0, 0x3FF199999999999A
  br label %while.cond.5

while.cond.5:
  %r10 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r11 = icmp ne i32 %r10, 0
  br i1 %r11, label %gc.sp.slow.8, label %gc.sp.cont.9, !prof !10

while.body.6:
  %r14 = load i64, ptr %r8, !tbaa !13
  %r15 = sitofp i64 %r14 to double
  %r16 = fmul double %r15, 0x3FE6666666666666
  %r17 = fsub double %r9, %r16
  %r18 = call double @llvm.sin.f64(double %r17)
  %r19 = fmul double 0x3FE0000000000000, %r18
  %r20 = fadd double 0x3FE0000000000000, %r19
  %r21 = fmul double %r15, 0x3FCC28F5C28F5C29
  %r22 = fadd double 0x3FDAE147AE147AE1, %r21
  %r23 = fmul double %r7, %r22
  %r24 = fmul double %r20, 0x4014000000000000
  %r25 = fadd double %r23, %r24
  %r26 = fmul double %r20, 0x3FA999999999999A
  %r27 = fadd double 0x3FB47AE147AE147B, %r26
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_ring(double %r3, double %r4, double %r25, double 0x3FF0000000000000, i64 23, i64 22, i64 21, double %r27)
  call void @gc_leave_blocking()
  %r28 = load i64, ptr %r8, !tbaa !13
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r8, !tbaa !13
  br label %while.cond.5

while.end.7:
  %r30 = fmul double 0x4000000000000000, 0x400921FB54442D18
  %r31 = sitofp i64 28 to double
  %r32 = fdiv double %r30, %r31
  store i64 0, ptr %r33, !tbaa !13
  %r34 = fmul double %arg0, 0x3FDCCCCCCCCCCCCD
  %r35 = fmul double %arg0, 0x3FFCCCCCCCCCCCCD
  %r36 = fmul double %arg0, 0x3FD6666666666666
  %r37 = fmul double %arg0, 0x3FF6666666666666
  %r38 = fmul double %arg0, 0x4004000000000000
  br label %while.cond.10

gc.sp.slow.8:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.9

gc.sp.cont.9:
  %r12 = load i64, ptr %r8, !tbaa !13
  %r13 = icmp slt i64 %r12, 5
  br i1 %r13, label %while.body.6, label %while.end.7

while.cond.10:
  %r39 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r40 = icmp ne i32 %r39, 0
  br i1 %r40, label %gc.sp.slow.13, label %gc.sp.cont.14, !prof !10

while.body.11:
  %r43 = load i64, ptr %r33, !tbaa !13
  %r44 = sitofp i64 %r43 to double
  %r45 = fmul double %r44, %r32
  %r46 = fadd double %r45, %r34
  %r47 = fmul double %r44, 0x4008000000000000
  %r48 = fsub double %r47, %r35
  %r49 = call double @llvm.sin.f64(double %r48)
  %r50 = fmul double 0x3FC999999999999A, %r49
  %r51 = fadd double 0x3FF0000000000000, %r50
  %r52 = call double @llvm.cos.f64(double %r46)
  %r53 = fmul double %r52, %r7
  %r54 = fmul double %r53, %r51
  %r55 = fadd double %r3, %r54
  %r56 = call double @llvm.sin.f64(double %r46)
  %r57 = fmul double %r56, %r7
  %r58 = fmul double %r57, %r51
  %r59 = fadd double %r4, %r58
  %r60 = fadd double %r44, 0x401C000000000000
  %r61 = fmul double %r60, %r32
  %r62 = fsub double %r61, %r36
  %r63 = fmul double %r44, 0x4000000000000000
  %r64 = fadd double %r63, %r37
  %r65 = call double @llvm.cos.f64(double %r64)
  %r66 = fmul double 0x3FC47AE147AE147B, %r65
  %r67 = fadd double 0x3FF0000000000000, %r66
  %r68 = call double @llvm.cos.f64(double %r62)
  %r69 = fmul double %r68, %r7
  %r70 = fmul double %r69, 0x3FE70A3D70A3D70A
  %r71 = fmul double %r70, %r67
  %r72 = fadd double %r3, %r71
  %r73 = call double @llvm.sin.f64(double %r62)
  %r74 = fmul double %r73, %r7
  %r75 = fmul double %r74, 0x3FE70A3D70A3D70A
  %r76 = fmul double %r75, %r67
  %r77 = fadd double %r4, %r76
  %r78 = icmp eq i64 4, 0
  br i1 %r78, label %rem.zero.15, label %rem.nonzero.16, !prof !10

while.end.12:
  %r91 = fmul double %arg0, 0x4000000000000000
  %r92 = call double @llvm.sin.f64(double %r91)
  %r93 = fmul double 0x4000000000000000, %r92
  %r94 = fadd double 0x401E000000000000, %r93
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r3, double %r4, double %r94, i64 201, i64 61, i64 38, double 0x3FED70A3D70A3D71)
  call void @gc_leave_blocking()
  %r95 = fmul double %arg0, 0x3FF999999999999A
  %r96 = call double @llvm.cos.f64(double %r95)
  %r97 = fmul double 0x400C000000000000, %r96
  %r98 = fadd double 0x4031000000000000, %r97
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_ring(double %r3, double %r4, double %r98, double 0x3FF3333333333333, i64 23, i64 22, i64 21, double 0x3FD3333333333333)
  call void @gc_leave_blocking()
  %r99 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r100 = icmp ne i32 %r99, 0
  br i1 %r100, label %gc.sp.slow.23, label %gc.sp.cont.24, !prof !10

gc.sp.slow.13:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.14

gc.sp.cont.14:
  %r41 = load i64, ptr %r33, !tbaa !13
  %r42 = icmp slt i64 %r41, 28
  br i1 %r42, label %while.body.11, label %while.end.12

rem.zero.15:
  call void @sdr_div_zero_fail()
  unreachable

rem.nonzero.16:
  %r79 = icmp eq i64 %r43, -9223372036854775808
  %r80 = icmp eq i64 4, -1
  %r81 = and i1 %r79, %r80
  br i1 %r81, label %rem.ov.17, label %rem.normal.18, !prof !10

rem.ov.17:
  br label %rem.done.19

rem.normal.18:
  %r82 = srem i64 %r43, 4
  br label %rem.done.19

rem.done.19:
  %r83 = phi i64 [ 0, %rem.ov.17 ], [ %r82, %rem.normal.18 ]
  %r84 = icmp eq i64 %r83, 0
  br i1 %r84, label %if.then.20, label %if.else.21

if.then.20:
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_line(double %r55, double %r59, double %r72, double %r77, double 0x3FF4CCCCCCCCCCCD, i64 201, i64 61, i64 38, double 0x3FE199999999999A)
  call void @gc_leave_blocking()
  %r85 = fadd double %r38, %r44
  %r86 = call double @llvm.sin.f64(double %r85)
  %r87 = fmul double 0x3FF999999999999A, %r86
  %r88 = fadd double 0x4012666666666666, %r87
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r55, double %r59, double %r88, i64 201, i64 61, i64 38, double 0x3FED70A3D70A3D71)
  call void @gc_leave_blocking()
  br label %if.cont.22

if.else.21:
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_line(double %r55, double %r59, double %r72, double %r77, double 0x3FEB333333333333, i64 23, i64 22, i64 21, double 0x3FC47AE147AE147B)
  call void @gc_leave_blocking()
  call void @gc_enter_blocking_capture()
  call void @sdr_canvas_circle(double %r55, double %r59, double 0x4004000000000000, i64 23, i64 22, i64 21, double 0x3FE6666666666666)
  call void @gc_leave_blocking()
  br label %if.cont.22

if.cont.22:
  %r89 = phi i8 [ 0, %if.then.20 ], [ 0, %if.else.21 ]
  %r90 = add i64 %r43, 1
  store i64 %r90, ptr %r33, !tbaa !13
  br label %while.cond.10

gc.sp.slow.23:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.24

gc.sp.cont.24:
  ret void
}

define internal fastcc noundef double @std.math.abs(double noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call double @llvm.fabs.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.absF32(float noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call float @llvm.fabs.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.acos(double noundef %arg0) nounwind {
entry:
  %r1 = call double @acos(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.acosF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @acosf(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.atan2(double noundef %arg0, double noundef %arg1) nounwind {
entry:
  %r1 = call double @atan2(double %arg0, double %arg1)
  ret double %r1
}

define internal fastcc noundef float @std.math.atan2F32(float noundef %arg0, float noundef %arg1) nounwind {
entry:
  %r1 = call float @atan2f(float %arg0, float %arg1)
  ret float %r1
}

define internal fastcc noundef double @std.math.ceil(double noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call double @llvm.ceil.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.ceilF32(float noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call float @llvm.ceil.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.cos(double noundef %arg0) nounwind {
entry:
  %r1 = call double @llvm.cos.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.cosF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @llvm.cos.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.e() nounwind willreturn memory(none) {
entry:
  ret double 0x4005BF0A8B145769
}

define internal fastcc noundef double @std.math.exp(double noundef %arg0) nounwind {
entry:
  %r1 = call double @llvm.exp.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.expF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @llvm.exp.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.floor(double noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call double @llvm.floor.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.floorF32(float noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = call float @llvm.floor.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.fma(double noundef %arg0, double noundef %arg1, double noundef %arg2) nounwind willreturn memory(none) {
entry:
  %r1 = call double @llvm.fma.f64(double %arg0, double %arg1, double %arg2)
  ret double %r1
}

define internal fastcc noundef float @std.math.fmaF32(float noundef %arg0, float noundef %arg1, float noundef %arg2) nounwind willreturn memory(none) {
entry:
  %r1 = call float @llvm.fma.f32(float %arg0, float %arg1, float %arg2)
  ret float %r1
}

define internal fastcc noundef double @std.math.log(double noundef %arg0) nounwind {
entry:
  %r1 = call double @llvm.log.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.logF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @llvm.log.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.pi() nounwind willreturn memory(none) {
entry:
  ret double 0x400921FB54442D18
}

define internal fastcc noundef double @std.math.pow(double noundef %arg0, double noundef %arg1) nounwind {
entry:
  %r1 = call double @llvm.pow.f64(double %arg0, double %arg1)
  ret double %r1
}

define internal fastcc noundef float @std.math.powF32(float noundef %arg0, float noundef %arg1) nounwind {
entry:
  %r1 = call float @llvm.pow.f32(float %arg0, float %arg1)
  ret float %r1
}

define internal fastcc noundef double @std.math.sin(double noundef %arg0) nounwind {
entry:
  %r1 = call double @llvm.sin.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.sinF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @llvm.sin.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.sqrt(double noundef %arg0) nounwind {
entry:
  %r1 = call double @llvm.sqrt.f64(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.sqrtF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @llvm.sqrt.f32(float %arg0)
  ret float %r1
}

define internal fastcc noundef double @std.math.tanh(double noundef %arg0) nounwind {
entry:
  %r1 = call double @tanh(double %arg0)
  ret double %r1
}

define internal fastcc noundef float @std.math.tanhF32(float noundef %arg0) nounwind {
entry:
  %r1 = call float @tanhf(float %arg0)
  ret float %r1
}

define void @sdr_frame(double %carg0, double %carg1, double %carg2) nounwind {
entry:
  %r1 = alloca i64
  store i64 0, ptr %r1, align 8
  %r2 = call i64 @gc_host_enter_atomic(ptr %r1)
  call void @__sdr_fn_sdr_frame(double %carg0, double %carg1, double %carg2, ptr null) noinline
  call void @gc_host_leave(i64 %r2)
  ret void
}

!0 = !{}
!1 = !{!"Sidra TBAA"}
!2 = !{!"omnipotent char", !1, i64 0}
!3 = !{!"sidra_str_len", !2, i64 0}
!4 = !{!3, !3, i64 0}
!5 = !{!"sidra_str_bytes", !2, i64 0}
!6 = !{!5, !5, i64 0}
!7 = !{!"sidra_gc_flag", !2, i64 0}
!8 = !{!7, !7, i64 0}
!9 = !{i64 0, i64 -9223372036854775808}
!10 = !{!"branch_weights", i32 1, i32 2000}
!11 = !{!"branch_weights", i32 2000, i32 1}
!12 = !{!"sidra_cell_scalar", !2, i64 0}
!13 = !{!12, !12, i64 0}

