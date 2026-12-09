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


%st.0 = type { { i64, ptr }, { i64, i64 }, { i64, i64 } }

@.str.0 = private unnamed_addr constant { i64, [3 x i8] } { i64 2, [3 x i8] c"  \00" }, align 8
@.str.1 = private unnamed_addr constant { i64, [14 x i8] } { i64 13, [14 x i8] c"  ->  area = \00" }, align 8
@.str.2 = private unnamed_addr constant { i64, [5 x i8] } { i64 4, [5 x i8] c"true\00" }, align 8
@.str.3 = private unnamed_addr constant { i64, [6 x i8] } { i64 5, [6 x i8] c"false\00" }, align 8
@.str.4 = private unnamed_addr constant { i64, [42 x i8] } { i64 41, [42 x i8] c"-----------------------------------------\00" }, align 8
@.str.5 = private unnamed_addr constant { i64, [29 x i8] } { i64 28, [29 x i8] c"Total area across 3 shapes: \00" }, align 8
@.str.6 = private unnamed_addr constant { i64, [50 x i8] } { i64 49, [50 x i8] c"Generic derived Eq (Circle(3.0) == Circle(3.0)): \00" }, align 8
@.str.7 = private unnamed_addr constant { i64, [10 x i8] } { i64 9, [10 x i8] c"Circle(r=\00" }, align 8
@.str.8 = private unnamed_addr constant { i64, [2 x i8] } { i64 1, [2 x i8] c")\00" }, align 8
@.str.9 = private unnamed_addr constant { i64, [6 x i8] } { i64 5, [6 x i8] c"Rect(\00" }, align 8
@.str.10 = private unnamed_addr constant { i64, [4 x i8] } { i64 3, [4 x i8] c" x \00" }, align 8
@.str.11 = private unnamed_addr constant { i64, [12 x i8] } { i64 11, [12 x i8] c"Triangle(b=\00" }, align 8
@.str.12 = private unnamed_addr constant { i64, [5 x i8] } { i64 4, [5 x i8] c", h=\00" }, align 8
@.str.13 = private unnamed_addr constant { i64, [25 x i8] } { i64 24, [25 x i8] c"Bytes copy out of bounds\00" }, align 8
@.str.14 = private unnamed_addr constant { i64, [26 x i8] } { i64 25, [26 x i8] c"Bytes index out of bounds\00" }, align 8
@.str.15 = private unnamed_addr constant { i64, [21 x i8] } { i64 20, [21 x i8] c"-9223372036854775808\00" }, align 8
@.str.16 = private unnamed_addr constant { i64, [26 x i8] } { i64 25, [26 x i8] c"Bytes slice out of bounds\00" }, align 8
@.str.17 = private unnamed_addr constant { i64, [1 x i8] } { i64 0, [1 x i8] c"\00" }, align 8
@.str.18 = private unnamed_addr constant { i64, [22 x i8] } { i64 21, [22 x i8] c"Bytes negative length\00" }, align 8
@.str.19 = private unnamed_addr constant { i64, [24 x i8] } { i64 23, [24 x i8] c"Bytes capacity overflow\00" }, align 8
@.str.20 = private unnamed_addr constant { i64, [3 x i8] } { i64 2, [3 x i8] c"0x\00" }, align 8
@.str.21 = private unnamed_addr constant { i64, [19 x i8] } { i64 18, [19 x i8] c"empty float string\00" }, align 8
@.str.22 = private unnamed_addr constant { i64, [16 x i8] } { i64 15, [16 x i8] c"invalid float: \00" }, align 8
@.str.23 = private unnamed_addr constant { i64, [21 x i8] } { i64 20, [21 x i8] c"empty integer string\00" }, align 8
@.str.24 = private unnamed_addr constant { i64, [18 x i8] } { i64 17, [18 x i8] c"invalid integer: \00" }, align 8
@.str.25 = private unnamed_addr constant { i64, [19 x i8] } { i64 18, [19 x i8] c"integer overflow: \00" }, align 8

define internal fastcc i64 @__sdr_fmt_i64_tail(i64 noundef %val, ptr noundef nocapture %endPtr) nounwind willreturn memory(argmem: write) {
entry:
  %is_neg = icmp slt i64 %val, 0
  %neg_val = sub i64 0, %val
  %abs_u = select i1 %is_neg, i64 %neg_val, i64 %val
  br label %loop

loop:
  %cur = phi i64 [ %abs_u, %entry ], [ %q, %loop ]
  %p = phi ptr [ %endPtr, %entry ], [ %p_next, %loop ]
  %dlen = phi i64 [ 0, %entry ], [ %dlen_next, %loop ]
  %q = udiv i64 %cur, 10
  %r = urem i64 %cur, 10
  %r8 = trunc i64 %r to i8
  %ch = add i8 %r8, 48
  %p_next = getelementptr inbounds i8, ptr %p, i64 -1
  store i8 %ch, ptr %p_next, align 1
  %dlen_next = add nuw nsw i64 %dlen, 1
  %more = icmp ne i64 %q, 0
  br i1 %more, label %loop, label %after_digits

after_digits:
  br i1 %is_neg, label %write_sign, label %done

write_sign:
  %p_sign = getelementptr inbounds i8, ptr %p_next, i64 -1
  store i8 45, ptr %p_sign, align 1
  %len_neg = add nuw nsw i64 %dlen_next, 1
  br label %done

done:
  %len = phi i64 [ %dlen_next, %after_digits ], [ %len_neg, %write_sign ]
  ret i64 %len
}

define internal void @__sidra_main() noinline nounwind {
entry:
  %r15 = alloca ptr, align 8
  store ptr null, ptr %r15, align 8
  %r44 = alloca [64 x i8]
  %r69 = alloca double, align 8
  %r70 = alloca ptr, align 8
  store ptr null, ptr %r70, align 8
  %r71 = alloca i1, align 8
  %r101 = alloca [64 x i8]
  %r1 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 0, ptr %r1, !invariant.group !0, !tbaa !13
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %r1, i32 0, i32 1
  store double 0x4008000000000000, ptr %r2, !invariant.group !0, !tbaa !15
  %r3 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 1, ptr %r3, !invariant.group !0, !tbaa !13
  %r4 = getelementptr inbounds { i32, [2 x i64] }, ptr %r3, i32 0, i32 1
  store double 0x4012000000000000, ptr %r4, !invariant.group !0, !tbaa !15
  %r5 = getelementptr inbounds { double, double }, ptr %r4, i32 0, i32 1
  store double 0x4000000000000000, ptr %r5, !invariant.group !0, !tbaa !15
  %r6 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 2, ptr %r6, !invariant.group !0, !tbaa !13
  %r7 = getelementptr inbounds { i32, [2 x i64] }, ptr %r6, i32 0, i32 1
  store double 0x4018000000000000, ptr %r7, !invariant.group !0, !tbaa !15
  %r8 = getelementptr inbounds { double, double }, ptr %r7, i32 0, i32 1
  store double 0x400C000000000000, ptr %r8, !invariant.group !0, !tbaa !15
  %r9 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r6, ptr %r9, !tbaa !17
  %r10 = getelementptr inbounds { ptr, ptr }, ptr %r9, i32 0, i32 1
  store ptr null, ptr %r10, !tbaa !17
  %r11 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r3, ptr %r11, !tbaa !17
  %r12 = getelementptr inbounds { ptr, ptr }, ptr %r11, i32 0, i32 1
  store ptr %r9, ptr %r12, !tbaa !17
  %r13 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r1, ptr %r13, !tbaa !17
  %r14 = getelementptr inbounds { ptr, ptr }, ptr %r13, i32 0, i32 1
  store ptr %r11, ptr %r14, !tbaa !17
  store ptr %r13, ptr %r15, !tbaa !19
  br label %while.cond.1

while.cond.1:
  %r16 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r17 = icmp ne i32 %r16, 0
  br i1 %r17, label %gc.sp.slow.4, label %gc.sp.cont.5, !prof !10

while.body.2:
  %r21 = load ptr, ptr %r15, !tbaa !19
  %r22 = icmp eq ptr %r21, null
  br i1 %r22, label %br.cont.14, label %br.some.9

while.end.3:
  store double 0x0000000000000000, ptr %r69, !tbaa !22
  store ptr %r13, ptr %r70, !tbaa !19
  store i1 true, ptr %r71, !tbaa !22
  br label %while.cond.15

gc.sp.slow.4:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.5

gc.sp.cont.5:
  %r18 = load ptr, ptr %r15, !tbaa !19
  %r19 = icmp eq ptr %r18, null
  %r20 = select i1 %r19, i1 false, i1 true
  br i1 %r20, label %while.body.2, label %while.end.3

br.some.9:
  %r23 = load ptr, ptr %r21, !tbaa !17
  %r24 = getelementptr inbounds { ptr, ptr }, ptr %r21, i32 0, i32 1
  %r25 = load ptr, ptr %r24, !tbaa !17
  store ptr %r25, ptr %r15, !tbaa !19
  %r26 = call fastcc ptr @__inst_Describe_Shape_describe(ptr %r23)
  %r27 = load i32, ptr %r23, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r27, label %sw.arm.12 [ i32 0, label %sw.arm.10 i32 1, label %sw.arm.11 ]

sw.arm.10:
  %r28 = getelementptr inbounds { i32, [2 x i64] }, ptr %r23, i32 0, i32 1
  %r29 = load double, ptr %r28, !invariant.group !0, !tbaa !15
  %r30 = fmul double 0x400921FB54442D18, %r29
  %r31 = fmul double %r30, %r29
  br label %sw.cont.13

sw.arm.11:
  %r32 = getelementptr inbounds { i32, [2 x i64] }, ptr %r23, i32 0, i32 1
  %r33 = load double, ptr %r32, !invariant.group !0, !tbaa !15
  %r34 = getelementptr inbounds { double, double }, ptr %r32, i32 0, i32 1
  %r35 = load double, ptr %r34, !invariant.group !0, !tbaa !15
  %r36 = fmul double %r33, %r35
  br label %sw.cont.13

sw.arm.12:
  %r37 = getelementptr inbounds { i32, [2 x i64] }, ptr %r23, i32 0, i32 1
  %r38 = load double, ptr %r37, !invariant.group !0, !tbaa !15
  %r39 = getelementptr inbounds { double, double }, ptr %r37, i32 0, i32 1
  %r40 = load double, ptr %r39, !invariant.group !0, !tbaa !15
  %r41 = fmul double 0x3FE0000000000000, %r38
  %r42 = fmul double %r41, %r40
  br label %sw.cont.13

sw.cont.13:
  %r43 = phi double [ %r31, %sw.arm.10 ], [ %r36, %sw.arm.11 ], [ %r42, %sw.arm.12 ]
  %r45 = call i32 @sdr_fmt_f64(double %r43, ptr %r44, i32 64)
  %r46 = icmp slt i32 %r45, 0
  %r47 = select i1 %r46, i32 0, i32 %r45
  %r48 = icmp sgt i32 %r47, 64
  %r49 = select i1 %r48, i32 64, i32 %r47
  %r50 = zext i32 %r49 to i64
  %r51 = add i64 %r50, 9
  %r52 = call ptr @gc_alloc_atomic_uninit(i64 %r51)
  store i64 %r50, ptr %r52, !invariant.group !0, !tbaa !4
  %r53 = getelementptr i8, ptr %r52, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r53, ptr %r44, i64 %r50, i1 false)
  %r54 = getelementptr i8, ptr %r53, i64 %r50
  store i8 0, ptr %r54, !tbaa !6
  %r55 = load i64, ptr %r26, !invariant.group !0, !tbaa !4, !range !9
  %r56 = load i64, ptr %r52, !invariant.group !0, !tbaa !4, !range !9
  %r57 = add i64 %r55, %r56
  %r58 = add i64 %r57, 15
  %r59 = add i64 %r58, 9
  %r60 = call ptr @gc_alloc_atomic_uninit(i64 %r59)
  store i64 %r58, ptr %r60, !invariant.group !0, !tbaa !4
  %r61 = getelementptr i8, ptr %r60, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r61, ptr getelementptr inbounds (i8, ptr @.str.0, i64 8), i64 2, i1 false)
  %r62 = getelementptr i8, ptr %r60, i64 10
  %r63 = getelementptr i8, ptr %r26, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r62, ptr %r63, i64 %r55, i1 false)
  %r64 = getelementptr i8, ptr %r62, i64 %r55
  call void @llvm.memcpy.p0.p0.i64(ptr %r64, ptr getelementptr inbounds (i8, ptr @.str.1, i64 8), i64 13, i1 false)
  %r65 = getelementptr i8, ptr %r64, i64 13
  %r66 = getelementptr i8, ptr %r52, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r65, ptr %r66, i64 %r56, i1 false)
  %r67 = getelementptr i8, ptr %r65, i64 %r56
  store i8 0, ptr %r67, !tbaa !6
  call void @sdr_print_ln(ptr %r60, ptr null)
  br label %br.cont.14

br.cont.14:
  %r68 = phi i8 [ 0, %while.body.2 ], [ 0, %sw.cont.13 ]
  br label %while.cond.1

while.cond.15:
  %r72 = load i1, ptr %r71, !tbaa !22
  br i1 %r72, label %while.body.16, label %while.end.17

while.body.16:
  %r73 = load ptr, ptr %r70, !tbaa !19
  %r74 = icmp eq ptr %r73, null
  br i1 %r74, label %br.null.18, label %br.some.19

while.end.17:
  %r98 = load double, ptr %r69, !tbaa !22
  %r99 = call fastcc i1 @"__inst_Eq_Shape_$op$eq_eq"(ptr %r1, ptr %r1)
  %r100 = select i1 %r99, ptr @.str.2, ptr @.str.3
  call void @sdr_print_ln(ptr @.str.4, ptr null)
  %r102 = call i32 @sdr_fmt_f64(double %r98, ptr %r101, i32 64)
  %r103 = icmp slt i32 %r102, 0
  %r104 = select i1 %r103, i32 0, i32 %r102
  %r105 = icmp sgt i32 %r104, 64
  %r106 = select i1 %r105, i32 64, i32 %r104
  %r107 = zext i32 %r106 to i64
  %r108 = add i64 %r107, 9
  %r109 = call ptr @gc_alloc_atomic_uninit(i64 %r108)
  store i64 %r107, ptr %r109, !invariant.group !0, !tbaa !4
  %r110 = getelementptr i8, ptr %r109, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r110, ptr %r101, i64 %r107, i1 false)
  %r111 = getelementptr i8, ptr %r110, i64 %r107
  store i8 0, ptr %r111, !tbaa !6
  %r112 = load i64, ptr %r109, !invariant.group !0, !tbaa !4, !range !9
  %r113 = add i64 %r112, 28
  %r114 = add i64 %r113, 9
  %r115 = call ptr @gc_alloc_atomic_uninit(i64 %r114)
  store i64 %r113, ptr %r115, !invariant.group !0, !tbaa !4
  %r116 = getelementptr i8, ptr %r115, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r116, ptr getelementptr inbounds (i8, ptr @.str.5, i64 8), i64 28, i1 false)
  %r117 = getelementptr i8, ptr %r115, i64 36
  %r118 = getelementptr i8, ptr %r109, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r117, ptr %r118, i64 %r112, i1 false)
  %r119 = getelementptr i8, ptr %r117, i64 %r112
  store i8 0, ptr %r119, !tbaa !6
  call void @sdr_print_ln(ptr %r115, ptr null)
  %r120 = load i64, ptr %r100, !invariant.group !0, !tbaa !4, !range !9
  %r121 = add i64 %r120, 49
  %r122 = add i64 %r121, 9
  %r123 = call ptr @gc_alloc_atomic_uninit(i64 %r122)
  store i64 %r121, ptr %r123, !invariant.group !0, !tbaa !4
  %r124 = getelementptr i8, ptr %r123, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r124, ptr getelementptr inbounds (i8, ptr @.str.6, i64 8), i64 49, i1 false)
  %r125 = getelementptr i8, ptr %r123, i64 57
  %r126 = getelementptr i8, ptr %r100, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r125, ptr %r126, i64 %r120, i1 false)
  %r127 = getelementptr i8, ptr %r125, i64 %r120
  store i8 0, ptr %r127, !tbaa !6
  call void @sdr_print_ln(ptr %r123, ptr null)
  ret void

br.null.18:
  store i1 false, ptr %r71, !tbaa !22
  br label %br.cont.24

br.some.19:
  %r75 = load ptr, ptr %r73, !tbaa !17
  %r76 = getelementptr inbounds { ptr, ptr }, ptr %r73, i32 0, i32 1
  %r77 = load ptr, ptr %r76, !tbaa !17
  store ptr %r77, ptr %r70, !tbaa !19
  %r78 = load double, ptr %r69, !tbaa !22
  %r79 = load i32, ptr %r75, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r79, label %sw.arm.22 [ i32 0, label %sw.arm.20 i32 1, label %sw.arm.21 ]

sw.arm.20:
  %r80 = getelementptr inbounds { i32, [2 x i64] }, ptr %r75, i32 0, i32 1
  %r81 = load double, ptr %r80, !invariant.group !0, !tbaa !15
  %r82 = fmul double 0x400921FB54442D18, %r81
  %r83 = fmul double %r82, %r81
  br label %sw.cont.23

sw.arm.21:
  %r84 = getelementptr inbounds { i32, [2 x i64] }, ptr %r75, i32 0, i32 1
  %r85 = load double, ptr %r84, !invariant.group !0, !tbaa !15
  %r86 = getelementptr inbounds { double, double }, ptr %r84, i32 0, i32 1
  %r87 = load double, ptr %r86, !invariant.group !0, !tbaa !15
  %r88 = fmul double %r85, %r87
  br label %sw.cont.23

sw.arm.22:
  %r89 = getelementptr inbounds { i32, [2 x i64] }, ptr %r75, i32 0, i32 1
  %r90 = load double, ptr %r89, !invariant.group !0, !tbaa !15
  %r91 = getelementptr inbounds { double, double }, ptr %r89, i32 0, i32 1
  %r92 = load double, ptr %r91, !invariant.group !0, !tbaa !15
  %r93 = fmul double 0x3FE0000000000000, %r90
  %r94 = fmul double %r93, %r92
  br label %sw.cont.23

sw.cont.23:
  %r95 = phi double [ %r83, %sw.arm.20 ], [ %r88, %sw.arm.21 ], [ %r94, %sw.arm.22 ]
  %r96 = fadd double %r78, %r95
  store double %r96, ptr %r69, !tbaa !22
  br label %br.cont.24

br.cont.24:
  %r97 = phi i8 [ 0, %br.null.18 ], [ 0, %sw.cont.23 ]
  br label %while.cond.15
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

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @__inst_Describe_Shape_describe(ptr noundef nonnull dereferenceable(12) align 8 readonly %arg0) nounwind {
entry:
  %r6 = alloca [64 x i8]
  %r30 = alloca [64 x i8]
  %r41 = alloca [64 x i8]
  %r70 = alloca [64 x i8]
  %r81 = alloca [64 x i8]
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = load i32, ptr %arg0, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r3, label %sw.arm.5 [ i32 0, label %sw.arm.3 i32 1, label %sw.arm.4 ]

sw.arm.3:
  %r4 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r5 = load double, ptr %r4, !invariant.group !0, !tbaa !15
  %r7 = call i32 @sdr_fmt_f64(double %r5, ptr %r6, i32 64)
  %r8 = icmp slt i32 %r7, 0
  %r9 = select i1 %r8, i32 0, i32 %r7
  %r10 = icmp sgt i32 %r9, 64
  %r11 = select i1 %r10, i32 64, i32 %r9
  %r12 = zext i32 %r11 to i64
  %r13 = add i64 %r12, 9
  %r14 = call ptr @gc_alloc_atomic_uninit(i64 %r13)
  store i64 %r12, ptr %r14, !invariant.group !0, !tbaa !4
  %r15 = getelementptr i8, ptr %r14, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r15, ptr %r6, i64 %r12, i1 false)
  %r16 = getelementptr i8, ptr %r15, i64 %r12
  store i8 0, ptr %r16, !tbaa !6
  %r17 = load i64, ptr %r14, !invariant.group !0, !tbaa !4, !range !9
  %r18 = add i64 %r17, 10
  %r19 = add i64 %r18, 9
  %r20 = call ptr @gc_alloc_atomic_uninit(i64 %r19)
  store i64 %r18, ptr %r20, !invariant.group !0, !tbaa !4
  %r21 = getelementptr i8, ptr %r20, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr getelementptr inbounds (i8, ptr @.str.7, i64 8), i64 9, i1 false)
  %r22 = getelementptr i8, ptr %r20, i64 17
  %r23 = getelementptr i8, ptr %r14, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r23, i64 %r17, i1 false)
  %r24 = getelementptr i8, ptr %r22, i64 %r17
  call void @llvm.memcpy.p0.p0.i64(ptr %r24, ptr getelementptr inbounds (i8, ptr @.str.8, i64 8), i64 1, i1 false)
  %r25 = getelementptr i8, ptr %r24, i64 1
  store i8 0, ptr %r25, !tbaa !6
  br label %sw.cont.6

sw.arm.4:
  %r26 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r27 = load double, ptr %r26, !invariant.group !0, !tbaa !15
  %r28 = getelementptr inbounds { double, double }, ptr %r26, i32 0, i32 1
  %r29 = load double, ptr %r28, !invariant.group !0, !tbaa !15
  %r31 = call i32 @sdr_fmt_f64(double %r27, ptr %r30, i32 64)
  %r32 = icmp slt i32 %r31, 0
  %r33 = select i1 %r32, i32 0, i32 %r31
  %r34 = icmp sgt i32 %r33, 64
  %r35 = select i1 %r34, i32 64, i32 %r33
  %r36 = zext i32 %r35 to i64
  %r37 = add i64 %r36, 9
  %r38 = call ptr @gc_alloc_atomic_uninit(i64 %r37)
  store i64 %r36, ptr %r38, !invariant.group !0, !tbaa !4
  %r39 = getelementptr i8, ptr %r38, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r39, ptr %r30, i64 %r36, i1 false)
  %r40 = getelementptr i8, ptr %r39, i64 %r36
  store i8 0, ptr %r40, !tbaa !6
  %r42 = call i32 @sdr_fmt_f64(double %r29, ptr %r41, i32 64)
  %r43 = icmp slt i32 %r42, 0
  %r44 = select i1 %r43, i32 0, i32 %r42
  %r45 = icmp sgt i32 %r44, 64
  %r46 = select i1 %r45, i32 64, i32 %r44
  %r47 = zext i32 %r46 to i64
  %r48 = add i64 %r47, 9
  %r49 = call ptr @gc_alloc_atomic_uninit(i64 %r48)
  store i64 %r47, ptr %r49, !invariant.group !0, !tbaa !4
  %r50 = getelementptr i8, ptr %r49, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r50, ptr %r41, i64 %r47, i1 false)
  %r51 = getelementptr i8, ptr %r50, i64 %r47
  store i8 0, ptr %r51, !tbaa !6
  %r52 = load i64, ptr %r38, !invariant.group !0, !tbaa !4, !range !9
  %r53 = load i64, ptr %r49, !invariant.group !0, !tbaa !4, !range !9
  %r54 = add i64 %r52, %r53
  %r55 = add i64 %r54, 9
  %r56 = add i64 %r55, 9
  %r57 = call ptr @gc_alloc_atomic_uninit(i64 %r56)
  store i64 %r55, ptr %r57, !invariant.group !0, !tbaa !4
  %r58 = getelementptr i8, ptr %r57, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r58, ptr getelementptr inbounds (i8, ptr @.str.9, i64 8), i64 5, i1 false)
  %r59 = getelementptr i8, ptr %r57, i64 13
  %r60 = getelementptr i8, ptr %r38, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r59, ptr %r60, i64 %r52, i1 false)
  %r61 = getelementptr i8, ptr %r59, i64 %r52
  call void @llvm.memcpy.p0.p0.i64(ptr %r61, ptr getelementptr inbounds (i8, ptr @.str.10, i64 8), i64 3, i1 false)
  %r62 = getelementptr i8, ptr %r61, i64 3
  %r63 = getelementptr i8, ptr %r49, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r62, ptr %r63, i64 %r53, i1 false)
  %r64 = getelementptr i8, ptr %r62, i64 %r53
  call void @llvm.memcpy.p0.p0.i64(ptr %r64, ptr getelementptr inbounds (i8, ptr @.str.8, i64 8), i64 1, i1 false)
  %r65 = getelementptr i8, ptr %r64, i64 1
  store i8 0, ptr %r65, !tbaa !6
  br label %sw.cont.6

sw.arm.5:
  %r66 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r67 = load double, ptr %r66, !invariant.group !0, !tbaa !15
  %r68 = getelementptr inbounds { double, double }, ptr %r66, i32 0, i32 1
  %r69 = load double, ptr %r68, !invariant.group !0, !tbaa !15
  %r71 = call i32 @sdr_fmt_f64(double %r67, ptr %r70, i32 64)
  %r72 = icmp slt i32 %r71, 0
  %r73 = select i1 %r72, i32 0, i32 %r71
  %r74 = icmp sgt i32 %r73, 64
  %r75 = select i1 %r74, i32 64, i32 %r73
  %r76 = zext i32 %r75 to i64
  %r77 = add i64 %r76, 9
  %r78 = call ptr @gc_alloc_atomic_uninit(i64 %r77)
  store i64 %r76, ptr %r78, !invariant.group !0, !tbaa !4
  %r79 = getelementptr i8, ptr %r78, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r79, ptr %r70, i64 %r76, i1 false)
  %r80 = getelementptr i8, ptr %r79, i64 %r76
  store i8 0, ptr %r80, !tbaa !6
  %r82 = call i32 @sdr_fmt_f64(double %r69, ptr %r81, i32 64)
  %r83 = icmp slt i32 %r82, 0
  %r84 = select i1 %r83, i32 0, i32 %r82
  %r85 = icmp sgt i32 %r84, 64
  %r86 = select i1 %r85, i32 64, i32 %r84
  %r87 = zext i32 %r86 to i64
  %r88 = add i64 %r87, 9
  %r89 = call ptr @gc_alloc_atomic_uninit(i64 %r88)
  store i64 %r87, ptr %r89, !invariant.group !0, !tbaa !4
  %r90 = getelementptr i8, ptr %r89, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r90, ptr %r81, i64 %r87, i1 false)
  %r91 = getelementptr i8, ptr %r90, i64 %r87
  store i8 0, ptr %r91, !tbaa !6
  %r92 = load i64, ptr %r78, !invariant.group !0, !tbaa !4, !range !9
  %r93 = load i64, ptr %r89, !invariant.group !0, !tbaa !4, !range !9
  %r94 = add i64 %r92, %r93
  %r95 = add i64 %r94, 16
  %r96 = add i64 %r95, 9
  %r97 = call ptr @gc_alloc_atomic_uninit(i64 %r96)
  store i64 %r95, ptr %r97, !invariant.group !0, !tbaa !4
  %r98 = getelementptr i8, ptr %r97, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r98, ptr getelementptr inbounds (i8, ptr @.str.11, i64 8), i64 11, i1 false)
  %r99 = getelementptr i8, ptr %r97, i64 19
  %r100 = getelementptr i8, ptr %r78, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r99, ptr %r100, i64 %r92, i1 false)
  %r101 = getelementptr i8, ptr %r99, i64 %r92
  call void @llvm.memcpy.p0.p0.i64(ptr %r101, ptr getelementptr inbounds (i8, ptr @.str.12, i64 8), i64 4, i1 false)
  %r102 = getelementptr i8, ptr %r101, i64 4
  %r103 = getelementptr i8, ptr %r89, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r102, ptr %r103, i64 %r93, i1 false)
  %r104 = getelementptr i8, ptr %r102, i64 %r93
  call void @llvm.memcpy.p0.p0.i64(ptr %r104, ptr getelementptr inbounds (i8, ptr @.str.8, i64 8), i64 1, i1 false)
  %r105 = getelementptr i8, ptr %r104, i64 1
  store i8 0, ptr %r105, !tbaa !6
  br label %sw.cont.6

sw.cont.6:
  %r106 = phi ptr [ %r20, %sw.arm.3 ], [ %r57, %sw.arm.4 ], [ %r97, %sw.arm.5 ]
  ret ptr %r106
}

define internal fastcc noundef i1 @"__inst_Eq_$A$$A$$Q15_7374642e67656e657269632e53756d$$B$$X1_61$$E$B$$X1_62$$E_$op$eq_eq_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L4_52656374$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_77$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_68$$E$B$Float$E$E$E_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L8_547269616e676c65$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L4_62617365$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L6_686569676874$$E$B$Float$E$E$E"(ptr noundef nonnull dereferenceable(20) align 8 readonly %arg0, ptr noundef nonnull dereferenceable(20) align 8 readonly %arg1) nounwind willreturn memory(read) {
entry:
  %r1 = load i32, ptr %arg0, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r1, label %sw.arm.2 [ i32 0, label %sw.arm.1 ]

sw.arm.1:
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r3 = load { { { double }, { double } } }, ptr %r2, !invariant.group !0, !tbaa !15
  %r4 = load i32, ptr %arg1, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r4, label %sw.arm.4 [ i32 0, label %sw.arm.3 ]

sw.arm.2:
  %r22 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r23 = load { { { double }, { double } } }, ptr %r22, !invariant.group !0, !tbaa !15
  %r24 = load i32, ptr %arg1, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r24, label %sw.arm.9 [ i32 1, label %sw.arm.8 ]

sw.arm.3:
  %r5 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  %r6 = load { { { double }, { double } } }, ptr %r5, !invariant.group !0, !tbaa !15
  %r7 = extractvalue { { { double }, { double } } } %r3, 0
  %r8 = extractvalue { { { double }, { double } } } %r6, 0
  %r9 = extractvalue { { double }, { double } } %r7, 0
  %r10 = extractvalue { { double }, { double } } %r7, 1
  %r11 = extractvalue { { double }, { double } } %r8, 0
  %r12 = extractvalue { { double }, { double } } %r8, 1
  %r13 = extractvalue { double } %r9, 0
  %r14 = extractvalue { double } %r11, 0
  %r15 = fcmp oeq double %r13, %r14
  br i1 %r15, label %and.rhs.5, label %and.end.6

sw.arm.4:
  %r20 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  br label %sw.cont.7

and.rhs.5:
  %r16 = extractvalue { double } %r10, 0
  %r17 = extractvalue { double } %r12, 0
  %r18 = fcmp oeq double %r16, %r17
  br label %and.end.6

and.end.6:
  %r19 = phi i1 [ false, %sw.arm.3 ], [ %r18, %and.rhs.5 ]
  br label %sw.cont.7

sw.cont.7:
  %r21 = phi i1 [ %r19, %and.end.6 ], [ false, %sw.arm.4 ]
  br label %sw.cont.13

sw.arm.8:
  %r25 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  %r26 = load { { { double }, { double } } }, ptr %r25, !invariant.group !0, !tbaa !15
  %r27 = extractvalue { { { double }, { double } } } %r23, 0
  %r28 = extractvalue { { { double }, { double } } } %r26, 0
  %r29 = extractvalue { { double }, { double } } %r27, 0
  %r30 = extractvalue { { double }, { double } } %r27, 1
  %r31 = extractvalue { { double }, { double } } %r28, 0
  %r32 = extractvalue { { double }, { double } } %r28, 1
  %r33 = extractvalue { double } %r29, 0
  %r34 = extractvalue { double } %r31, 0
  %r35 = fcmp oeq double %r33, %r34
  br i1 %r35, label %and.rhs.10, label %and.end.11

sw.arm.9:
  %r40 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  br label %sw.cont.12

and.rhs.10:
  %r36 = extractvalue { double } %r30, 0
  %r37 = extractvalue { double } %r32, 0
  %r38 = fcmp oeq double %r36, %r37
  br label %and.end.11

and.end.11:
  %r39 = phi i1 [ false, %sw.arm.8 ], [ %r38, %and.rhs.10 ]
  br label %sw.cont.12

sw.cont.12:
  %r41 = phi i1 [ %r39, %and.end.11 ], [ false, %sw.arm.9 ]
  br label %sw.cont.13

sw.cont.13:
  %r42 = phi i1 [ %r21, %sw.cont.7 ], [ %r41, %sw.cont.12 ]
  ret i1 %r42
}

define internal fastcc noundef i1 @"__inst_Eq_$A$$A$$Q15_7374642e67656e657269632e53756d$$B$$X1_61$$E$B$$X1_62$$E_$op$eq_eq_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L6_436972636c65$$E$B$Float$E_$A$$A$$Q15_7374642e67656e657269632e53756d$$B$$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L4_52656374$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_77$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_68$$E$B$Float$E$E$E$E$B$$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L8_547269616e676c65$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L4_62617365$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L6_686569676874$$E$B$Float$E$E$E$E"({ i32, { double }, ptr } noundef %arg0, { i32, { double }, ptr } noundef %arg1) nounwind willreturn memory(read) {
entry:
  %r1 = extractvalue { i32, { double }, ptr } %arg0, 0
  switch i32 %r1, label %sw.arm.2 [ i32 0, label %sw.arm.1 ]

sw.arm.1:
  %r2 = extractvalue { i32, { double }, ptr } %arg0, 1
  %r3 = extractvalue { i32, { double }, ptr } %arg1, 0
  switch i32 %r3, label %sw.cont.5 [ i32 0, label %sw.arm.3 ]

sw.arm.2:
  %r9 = extractvalue { i32, { double }, ptr } %arg0, 2
  %r10 = extractvalue { i32, { double }, ptr } %arg1, 0
  switch i32 %r10, label %sw.cont.21 [ i32 1, label %sw.arm.6 ]

sw.arm.3:
  %r4 = extractvalue { i32, { double }, ptr } %arg1, 1
  %r5 = extractvalue { double } %r2, 0
  %r6 = extractvalue { double } %r4, 0
  %r7 = fcmp oeq double %r5, %r6
  br label %sw.cont.5

sw.cont.5:
  %r8 = phi i1 [ %r7, %sw.arm.3 ], [ false, %sw.arm.1 ]
  br label %sw.cont.22

sw.arm.6:
  %r11 = extractvalue { i32, { double }, ptr } %arg1, 2
  %r12 = load i32, ptr %r9, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r12, label %sw.arm.9 [ i32 0, label %sw.arm.8 ]

sw.arm.8:
  %r13 = getelementptr inbounds { i32, [2 x i64] }, ptr %r9, i32 0, i32 1
  %r14 = load { { { double }, { double } } }, ptr %r13, !invariant.group !0, !tbaa !15
  %r15 = load i32, ptr %r11, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r15, label %sw.arm.11 [ i32 0, label %sw.arm.10 ]

sw.arm.9:
  %r33 = getelementptr inbounds { i32, [2 x i64] }, ptr %r9, i32 0, i32 1
  %r34 = load { { { double }, { double } } }, ptr %r33, !invariant.group !0, !tbaa !15
  %r35 = load i32, ptr %r11, !invariant.group !0, !tbaa !13, !range !23
  switch i32 %r35, label %sw.arm.16 [ i32 1, label %sw.arm.15 ]

sw.arm.10:
  %r16 = getelementptr inbounds { i32, [2 x i64] }, ptr %r11, i32 0, i32 1
  %r17 = load { { { double }, { double } } }, ptr %r16, !invariant.group !0, !tbaa !15
  %r18 = extractvalue { { { double }, { double } } } %r14, 0
  %r19 = extractvalue { { { double }, { double } } } %r17, 0
  %r20 = extractvalue { { double }, { double } } %r18, 0
  %r21 = extractvalue { { double }, { double } } %r18, 1
  %r22 = extractvalue { { double }, { double } } %r19, 0
  %r23 = extractvalue { { double }, { double } } %r19, 1
  %r24 = extractvalue { double } %r20, 0
  %r25 = extractvalue { double } %r22, 0
  %r26 = fcmp oeq double %r24, %r25
  br i1 %r26, label %and.rhs.12, label %and.end.13

sw.arm.11:
  %r31 = getelementptr inbounds { i32, [2 x i64] }, ptr %r11, i32 0, i32 1
  br label %sw.cont.14

and.rhs.12:
  %r27 = extractvalue { double } %r21, 0
  %r28 = extractvalue { double } %r23, 0
  %r29 = fcmp oeq double %r27, %r28
  br label %and.end.13

and.end.13:
  %r30 = phi i1 [ false, %sw.arm.10 ], [ %r29, %and.rhs.12 ]
  br label %sw.cont.14

sw.cont.14:
  %r32 = phi i1 [ %r30, %and.end.13 ], [ false, %sw.arm.11 ]
  br label %sw.cont.20

sw.arm.15:
  %r36 = getelementptr inbounds { i32, [2 x i64] }, ptr %r11, i32 0, i32 1
  %r37 = load { { { double }, { double } } }, ptr %r36, !invariant.group !0, !tbaa !15
  %r38 = extractvalue { { { double }, { double } } } %r34, 0
  %r39 = extractvalue { { { double }, { double } } } %r37, 0
  %r40 = extractvalue { { double }, { double } } %r38, 0
  %r41 = extractvalue { { double }, { double } } %r38, 1
  %r42 = extractvalue { { double }, { double } } %r39, 0
  %r43 = extractvalue { { double }, { double } } %r39, 1
  %r44 = extractvalue { double } %r40, 0
  %r45 = extractvalue { double } %r42, 0
  %r46 = fcmp oeq double %r44, %r45
  br i1 %r46, label %and.rhs.17, label %and.end.18

sw.arm.16:
  %r51 = getelementptr inbounds { i32, [2 x i64] }, ptr %r11, i32 0, i32 1
  br label %sw.cont.19

and.rhs.17:
  %r47 = extractvalue { double } %r41, 0
  %r48 = extractvalue { double } %r43, 0
  %r49 = fcmp oeq double %r47, %r48
  br label %and.end.18

and.end.18:
  %r50 = phi i1 [ false, %sw.arm.15 ], [ %r49, %and.rhs.17 ]
  br label %sw.cont.19

sw.cont.19:
  %r52 = phi i1 [ %r50, %and.end.18 ], [ false, %sw.arm.16 ]
  br label %sw.cont.20

sw.cont.20:
  %r53 = phi i1 [ %r32, %sw.cont.14 ], [ %r52, %sw.cont.19 ]
  br label %sw.cont.21

sw.cont.21:
  %r54 = phi i1 [ %r53, %sw.cont.20 ], [ false, %sw.arm.2 ]
  br label %sw.cont.22

sw.cont.22:
  %r55 = phi i1 [ %r8, %sw.cont.5 ], [ %r54, %sw.cont.21 ]
  ret i1 %r55
}

define internal fastcc noundef i1 @"__inst_Eq_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$X1_6c$$E$B$$X1_61$$E_$op$eq_eq_$L4_52656374$_$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_77$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_68$$E$B$Float$E$E"({ { { double }, { double } } } noundef %arg0, { { { double }, { double } } } noundef %arg1) nounwind willreturn memory(none) {
entry:
  %r1 = extractvalue { { { double }, { double } } } %arg0, 0
  %r2 = extractvalue { { { double }, { double } } } %arg1, 0
  %r3 = extractvalue { { double }, { double } } %r1, 0
  %r4 = extractvalue { { double }, { double } } %r1, 1
  %r5 = extractvalue { { double }, { double } } %r2, 0
  %r6 = extractvalue { { double }, { double } } %r2, 1
  %r7 = extractvalue { double } %r3, 0
  %r8 = extractvalue { double } %r5, 0
  %r9 = fcmp oeq double %r7, %r8
  br i1 %r9, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r10 = extractvalue { double } %r4, 0
  %r11 = extractvalue { double } %r6, 0
  %r12 = fcmp oeq double %r10, %r11
  br label %and.end.2

and.end.2:
  %r13 = phi i1 [ false, %entry ], [ %r12, %and.rhs.1 ]
  ret i1 %r13
}

define internal fastcc noundef i1 @"__inst_Eq_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$X1_6c$$E$B$$X1_61$$E_$op$eq_eq_$L6_436972636c65$_Float"({ double } noundef %arg0, { double } noundef %arg1) nounwind willreturn memory(none) {
entry:
  %r1 = extractvalue { double } %arg0, 0
  %r2 = extractvalue { double } %arg1, 0
  %r3 = fcmp oeq double %r1, %r2
  ret i1 %r3
}

define internal fastcc noundef i1 @"__inst_Eq_$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$X1_61$$E$B$$X1_62$$E_$op$eq_eq_$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_77$$E$B$Float$E_$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_68$$E$B$Float$E"({ { double }, { double } } noundef %arg0, { { double }, { double } } noundef %arg1) nounwind willreturn memory(none) {
entry:
  %r1 = extractvalue { { double }, { double } } %arg0, 0
  %r2 = extractvalue { { double }, { double } } %arg0, 1
  %r3 = extractvalue { { double }, { double } } %arg1, 0
  %r4 = extractvalue { { double }, { double } } %arg1, 1
  %r5 = extractvalue { double } %r1, 0
  %r6 = extractvalue { double } %r3, 0
  %r7 = fcmp oeq double %r5, %r6
  br i1 %r7, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r8 = extractvalue { double } %r2, 0
  %r9 = extractvalue { double } %r4, 0
  %r10 = fcmp oeq double %r8, %r9
  br label %and.end.2

and.end.2:
  %r11 = phi i1 [ false, %entry ], [ %r10, %and.rhs.1 ]
  ret i1 %r11
}

define internal fastcc noundef i1 @"__inst_Eq_$Q15_7374642e62797465732e4279746573$_$op$eq_eq"(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef nonnull dereferenceable(24) align 8 %arg1) nounwind {
entry:
  %r10 = alloca i64, align 8
  %r11 = alloca i1, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg1, i32 0, i32 1
  %r7 = getelementptr inbounds { ptr, i64, i64 }, ptr %r6, i32 0, i32 1
  %r8 = load i64, ptr %r7, !tbaa !22
  %r9 = icmp ne i64 %r5, %r8
  br i1 %r9, label %if.cont.15, label %if.else.4

if.else.4:
  store i64 0, ptr %r10, !tbaa !22
  store i1 true, ptr %r11, !tbaa !22
  br label %while.cond.5

while.cond.5:
  %r12 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r13 = icmp ne i32 %r12, 0
  br i1 %r13, label %gc.sp.slow.8, label %gc.sp.cont.9, !prof !10

while.body.6:
  %r18 = load i64, ptr %r10, !tbaa !22
  %r19 = call fastcc i64 @std.bytes.bytesGet(ptr %arg0, i64 %r18)
  %r20 = call fastcc i64 @std.bytes.bytesGet(ptr %arg1, i64 %r18)
  %r21 = icmp ne i64 %r19, %r20
  br i1 %r21, label %if.then.12, label %if.cont.14

while.end.7:
  %r24 = load i1, ptr %r11, !tbaa !22
  br label %if.cont.15

gc.sp.slow.8:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.9

gc.sp.cont.9:
  %r14 = load i1, ptr %r11, !tbaa !22
  br i1 %r14, label %and.rhs.10, label %and.end.11

and.rhs.10:
  %r15 = load i64, ptr %r10, !tbaa !22
  %r16 = icmp slt i64 %r15, %r5
  br label %and.end.11

and.end.11:
  %r17 = phi i1 [ false, %gc.sp.cont.9 ], [ %r16, %and.rhs.10 ]
  br i1 %r17, label %while.body.6, label %while.end.7

if.then.12:
  store i1 false, ptr %r11, !tbaa !22
  br label %if.cont.14

if.cont.14:
  %r22 = phi i8 [ 0, %if.then.12 ], [ 0, %while.body.6 ]
  %r23 = add i64 %r18, 1
  store i64 %r23, ptr %r10, !tbaa !22
  br label %while.cond.5

if.cont.15:
  %r25 = phi i1 [ false, %gc.sp.cont.2 ], [ %r24, %while.end.7 ]
  ret i1 %r25
}

define internal fastcc noundef i1 @"__inst_Eq_$Q16_7374642e67656e657269632e556e6974$_$op$eq_eq"(ptr noundef nonnull dereferenceable(4) align 8 readonly nocapture %arg0, ptr noundef nonnull dereferenceable(4) align 8 readonly nocapture %arg1) nounwind willreturn memory(none) {
entry:
  ret i1 true
}

define internal fastcc noundef i1 @"__inst_Eq_Shape_$op$eq_eq"(ptr noundef nonnull dereferenceable(12) align 8 readonly nocapture %arg0, ptr noundef nonnull dereferenceable(12) align 8 readonly nocapture %arg1) nounwind {
entry:
  %r1 = load i32, ptr %arg0, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r1, label %sw.arm.3 [ i32 0, label %sw.arm.1 i32 1, label %sw.arm.2 ]

sw.arm.1:
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r3 = load double, ptr %r2, !invariant.group !0, !tbaa !15
  %r4 = insertvalue { double } undef, double %r3, 0
  %r5 = insertvalue { i32, { double }, ptr } zeroinitializer, { double } %r4, 1
  br label %sw.cont.4

sw.arm.2:
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r7 = load double, ptr %r6, !invariant.group !0, !tbaa !15
  %r8 = getelementptr inbounds { double, double }, ptr %r6, i32 0, i32 1
  %r9 = load double, ptr %r8, !invariant.group !0, !tbaa !15
  %r10 = insertvalue { double } undef, double %r7, 0
  %r11 = insertvalue { double } undef, double %r9, 0
  %r12 = insertvalue { { double }, { double } } undef, { double } %r10, 0
  %r13 = insertvalue { { double }, { double } } %r12, { double } %r11, 1
  %r14 = insertvalue { { { double }, { double } } } undef, { { double }, { double } } %r13, 0
  %r15 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 0, ptr %r15, !invariant.group !0, !tbaa !13
  %r16 = getelementptr inbounds { i32, [2 x i64] }, ptr %r15, i32 0, i32 1
  store { { { double }, { double } } } %r14, ptr %r16, !invariant.group !0, !tbaa !15
  %r17 = insertvalue { i32, { double }, ptr } zeroinitializer, i32 1, 0
  %r18 = insertvalue { i32, { double }, ptr } %r17, ptr %r15, 2
  br label %sw.cont.4

sw.arm.3:
  %r19 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r20 = load double, ptr %r19, !invariant.group !0, !tbaa !15
  %r21 = getelementptr inbounds { double, double }, ptr %r19, i32 0, i32 1
  %r22 = load double, ptr %r21, !invariant.group !0, !tbaa !15
  %r23 = insertvalue { double } undef, double %r20, 0
  %r24 = insertvalue { double } undef, double %r22, 0
  %r25 = insertvalue { { double }, { double } } undef, { double } %r23, 0
  %r26 = insertvalue { { double }, { double } } %r25, { double } %r24, 1
  %r27 = insertvalue { { { double }, { double } } } undef, { { double }, { double } } %r26, 0
  %r28 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 1, ptr %r28, !invariant.group !0, !tbaa !13
  %r29 = getelementptr inbounds { i32, [2 x i64] }, ptr %r28, i32 0, i32 1
  store { { { double }, { double } } } %r27, ptr %r29, !invariant.group !0, !tbaa !15
  %r30 = insertvalue { i32, { double }, ptr } zeroinitializer, i32 1, 0
  %r31 = insertvalue { i32, { double }, ptr } %r30, ptr %r28, 2
  br label %sw.cont.4

sw.cont.4:
  %r32 = phi { i32, { double }, ptr } [ %r5, %sw.arm.1 ], [ %r18, %sw.arm.2 ], [ %r31, %sw.arm.3 ]
  %r33 = load i32, ptr %arg1, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r33, label %sw.arm.7 [ i32 0, label %sw.arm.5 i32 1, label %sw.arm.6 ]

sw.arm.5:
  %r34 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  %r35 = load double, ptr %r34, !invariant.group !0, !tbaa !15
  %r36 = insertvalue { double } undef, double %r35, 0
  %r37 = insertvalue { i32, { double }, ptr } zeroinitializer, { double } %r36, 1
  br label %sw.cont.8

sw.arm.6:
  %r38 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  %r39 = load double, ptr %r38, !invariant.group !0, !tbaa !15
  %r40 = getelementptr inbounds { double, double }, ptr %r38, i32 0, i32 1
  %r41 = load double, ptr %r40, !invariant.group !0, !tbaa !15
  %r42 = insertvalue { double } undef, double %r39, 0
  %r43 = insertvalue { double } undef, double %r41, 0
  %r44 = insertvalue { { double }, { double } } undef, { double } %r42, 0
  %r45 = insertvalue { { double }, { double } } %r44, { double } %r43, 1
  %r46 = insertvalue { { { double }, { double } } } undef, { { double }, { double } } %r45, 0
  %r47 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 0, ptr %r47, !invariant.group !0, !tbaa !13
  %r48 = getelementptr inbounds { i32, [2 x i64] }, ptr %r47, i32 0, i32 1
  store { { { double }, { double } } } %r46, ptr %r48, !invariant.group !0, !tbaa !15
  %r49 = insertvalue { i32, { double }, ptr } zeroinitializer, i32 1, 0
  %r50 = insertvalue { i32, { double }, ptr } %r49, ptr %r47, 2
  br label %sw.cont.8

sw.arm.7:
  %r51 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg1, i32 0, i32 1
  %r52 = load double, ptr %r51, !invariant.group !0, !tbaa !15
  %r53 = getelementptr inbounds { double, double }, ptr %r51, i32 0, i32 1
  %r54 = load double, ptr %r53, !invariant.group !0, !tbaa !15
  %r55 = insertvalue { double } undef, double %r52, 0
  %r56 = insertvalue { double } undef, double %r54, 0
  %r57 = insertvalue { { double }, { double } } undef, { double } %r55, 0
  %r58 = insertvalue { { double }, { double } } %r57, { double } %r56, 1
  %r59 = insertvalue { { { double }, { double } } } undef, { { double }, { double } } %r58, 0
  %r60 = call ptr @__sdr_tlab_alloc_atomic(i64 272, i64 32, i64 25, i64 24)
  store i32 1, ptr %r60, !invariant.group !0, !tbaa !13
  %r61 = getelementptr inbounds { i32, [2 x i64] }, ptr %r60, i32 0, i32 1
  store { { { double }, { double } } } %r59, ptr %r61, !invariant.group !0, !tbaa !15
  %r62 = insertvalue { i32, { double }, ptr } zeroinitializer, i32 1, 0
  %r63 = insertvalue { i32, { double }, ptr } %r62, ptr %r60, 2
  br label %sw.cont.8

sw.cont.8:
  %r64 = phi { i32, { double }, ptr } [ %r37, %sw.arm.5 ], [ %r50, %sw.arm.6 ], [ %r63, %sw.arm.7 ]
  %r65 = tail call fastcc i1 @"__inst_Eq_$A$$A$$Q15_7374642e67656e657269632e53756d$$B$$X1_61$$E$B$$X1_62$$E_$op$eq_eq_$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L6_436972636c65$$E$B$Float$E_$A$$A$$Q15_7374642e67656e657269632e53756d$$B$$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L4_52656374$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_77$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L1_68$$E$B$Float$E$E$E$E$B$$A$$A$$Q16_7374642e67656e657269632e43746f72$$B$$L8_547269616e676c65$$E$B$$A$$A$$Q16_7374642e67656e657269632e50726f64$$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L4_62617365$$E$B$Float$E$E$B$$A$$A$$Q17_7374642e67656e657269632e4669656c64$$B$$L6_686569676874$$E$B$Float$E$E$E$E"({ i32, { double }, ptr } %r32, { i32, { double }, ptr } %r64)
  ret i1 %r65
}

define internal fastcc noundef i64 @"__inst_Ord_$Q16_7374642e67656e657269632e556e6974$_compare"(ptr noundef nonnull dereferenceable(4) align 8 readonly nocapture %arg0, ptr noundef nonnull dereferenceable(4) align 8 readonly nocapture %arg1) nounwind willreturn memory(none) {
entry:
  ret i64 0
}

define internal fastcc noundef double @area(ptr noundef nonnull dereferenceable(12) align 8 readonly %arg0) nounwind willreturn memory(read) {
entry:
  %r1 = load i32, ptr %arg0, !invariant.group !0, !tbaa !13, !range !20
  switch i32 %r1, label %sw.arm.3 [ i32 0, label %sw.arm.1 i32 1, label %sw.arm.2 ]

sw.arm.1:
  %r2 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r3 = load double, ptr %r2, !invariant.group !0, !tbaa !15
  %r4 = fmul double 0x400921FB54442D18, %r3
  %r5 = fmul double %r4, %r3
  br label %sw.cont.4

sw.arm.2:
  %r6 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r7 = load double, ptr %r6, !invariant.group !0, !tbaa !15
  %r8 = getelementptr inbounds { double, double }, ptr %r6, i32 0, i32 1
  %r9 = load double, ptr %r8, !invariant.group !0, !tbaa !15
  %r10 = fmul double %r7, %r9
  br label %sw.cont.4

sw.arm.3:
  %r11 = getelementptr inbounds { i32, [2 x i64] }, ptr %arg0, i32 0, i32 1
  %r12 = load double, ptr %r11, !invariant.group !0, !tbaa !15
  %r13 = getelementptr inbounds { double, double }, ptr %r11, i32 0, i32 1
  %r14 = load double, ptr %r13, !invariant.group !0, !tbaa !15
  %r15 = fmul double 0x3FE0000000000000, %r12
  %r16 = fmul double %r15, %r14
  br label %sw.cont.4

sw.cont.4:
  %r17 = phi double [ %r5, %sw.arm.1 ], [ %r10, %sw.arm.2 ], [ %r16, %sw.arm.3 ]
  ret double %r17
}

define internal fastcc void @std.bytes.bytesClear(ptr noundef nonnull dereferenceable(24) align 8 %arg0) nounwind {
entry:
  %r1 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r2 = getelementptr inbounds { ptr, i64, i64 }, ptr %r1, i32 0, i32 1
  store i64 0, ptr %r2, !tbaa !22
  ret void
}

define internal fastcc void @std.bytes.bytesCopy(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1, ptr noundef nonnull dereferenceable(24) align 8 %arg2, i64 noundef %arg3, i64 noundef %arg4) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg2, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 1
  %r7 = load i64, ptr %r4, !tbaa !22
  %r8 = load i64, ptr %r6, !tbaa !22
  %r9 = icmp slt i64 %arg4, 0
  br i1 %r9, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r10 = icmp slt i64 %arg1, 0
  br label %or.end.4

or.end.4:
  %r11 = phi i1 [ true, %gc.sp.cont.2 ], [ %r10, %or.rhs.3 ]
  br i1 %r11, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r12 = icmp slt i64 %arg3, 0
  br label %or.end.6

or.end.6:
  %r13 = phi i1 [ true, %or.end.4 ], [ %r12, %or.rhs.5 ]
  br i1 %r13, label %or.end.8, label %or.rhs.7

or.rhs.7:
  %r14 = sub i64 %r7, %arg4
  %r15 = icmp sgt i64 %arg1, %r14
  br label %or.end.8

or.end.8:
  %r16 = phi i1 [ true, %or.end.6 ], [ %r15, %or.rhs.7 ]
  br i1 %r16, label %or.end.10, label %or.rhs.9

or.rhs.9:
  %r17 = sub i64 %r8, %arg4
  %r18 = icmp sgt i64 %arg3, %r17
  br label %or.end.10

or.end.10:
  %r19 = phi i1 [ true, %or.end.8 ], [ %r18, %or.rhs.9 ]
  br i1 %r19, label %if.then.11, label %if.else.13

if.then.11:
  call void @sdr_panic_len(ptr @.str.13)
  unreachable

panic.after.12:
  br label %if.cont.17

if.else.13:
  %r20 = icmp sgt i64 %arg4, 0
  br i1 %r20, label %if.then.14, label %if.cont.16

if.then.14:
  %r21 = load ptr, ptr %r3, !tbaa !19
  %r22 = load ptr, ptr %r5, !tbaa !19
  %r23 = getelementptr i8, ptr %r21, i64 %arg1
  %r24 = getelementptr i8, ptr %r22, i64 %arg3
  call void @llvm.memmove.p0.p0.i64(ptr %r23, ptr %r24, i64 %arg4, i1 false)
  br label %if.cont.16

if.cont.16:
  %r25 = phi i8 [ 0, %if.then.14 ], [ 0, %if.else.13 ]
  br label %if.cont.17

if.cont.17:
  %r26 = phi i8 [ 0, %panic.after.12 ], [ %r25, %if.cont.16 ]
  ret void
}

define internal fastcc noundef nonnull dereferenceable(24) align 8 ptr @std.bytes.bytesFromString(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0) nounwind {
entry:
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = icmp eq i64 %r1, 0
  br i1 %r2, label %if.then.1, label %if.else.2

if.then.1:
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 1)
  %r4 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r4, !invariant.group !0, !tbaa !13
  %r5 = getelementptr inbounds { i32, [3 x i64] }, ptr %r4, i32 0, i32 1
  store atomic ptr %r3, ptr %r5 monotonic, align 8, !tbaa !19
  %r6 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 1
  store i64 0, ptr %r6, !tbaa !22
  %r7 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 2
  store i64 1, ptr %r7, !tbaa !22
  br label %if.cont.3

if.else.2:
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 %r1)
  %r9 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r8, ptr %r9, i64 %r1, i1 false)
  %r10 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r10, !invariant.group !0, !tbaa !13
  %r11 = getelementptr inbounds { i32, [3 x i64] }, ptr %r10, i32 0, i32 1
  store atomic ptr %r8, ptr %r11 monotonic, align 8, !tbaa !19
  %r12 = getelementptr inbounds { ptr, i64, i64 }, ptr %r11, i32 0, i32 1
  store i64 %r1, ptr %r12, !tbaa !22
  %r13 = getelementptr inbounds { ptr, i64, i64 }, ptr %r11, i32 0, i32 2
  store i64 %r1, ptr %r13, !tbaa !22
  br label %if.cont.3

if.cont.3:
  %r14 = phi ptr [ %r4, %if.then.1 ], [ %r10, %if.else.2 ]
  ret ptr %r14
}

define internal fastcc noundef i64 @std.bytes.bytesGet(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = icmp slt i64 %arg1, 0
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = icmp sge i64 %arg1, %r5
  br label %or.end.4

or.end.4:
  %r8 = phi i1 [ true, %gc.sp.cont.2 ], [ %r7, %or.rhs.3 ]
  br i1 %r8, label %if.then.5, label %if.else.7

if.then.5:
  call void @sdr_panic_len(ptr @.str.14)
  unreachable

panic.after.6:
  br label %if.cont.8

if.else.7:
  %r9 = load ptr, ptr %r3, !tbaa !19
  %r10 = getelementptr i8, ptr %r9, i64 %arg1
  %r11 = load i8, ptr %r10
  %r12 = zext i8 %r11 to i64
  %r13 = and i64 %r12, 255
  br label %if.cont.8

if.cont.8:
  %r14 = phi i64 [ 0, %panic.after.6 ], [ %r13, %if.else.7 ]
  ret i64 %r14
}

define internal fastcc noundef i64 @std.bytes.bytesLen(ptr noundef nonnull dereferenceable(24) align 8 %arg0) nounwind willreturn memory(read) {
entry:
  %r1 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r2 = getelementptr inbounds { ptr, i64, i64 }, ptr %r1, i32 0, i32 1
  %r3 = load i64, ptr %r2, !tbaa !22
  ret i64 %r3
}

define internal fastcc noundef nonnull dereferenceable(24) align 8 ptr @std.bytes.bytesNew() nounwind {
entry:
  %r1 = call ptr @gc_alloc_atomic_uninit(i64 32)
  %r2 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r2, !invariant.group !0, !tbaa !13
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %r2, i32 0, i32 1
  store atomic ptr %r1, ptr %r3 monotonic, align 8, !tbaa !19
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  store i64 0, ptr %r4, !tbaa !22
  %r5 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 2
  store i64 32, ptr %r5, !tbaa !22
  ret ptr %r2
}

define internal fastcc void @std.bytes.bytesPushByte(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  call fastcc void @std.bytes.ensureExtra(ptr %arg0, i64 1)
  %r1 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r2 = getelementptr inbounds { ptr, i64, i64 }, ptr %r1, i32 0, i32 1
  %r3 = load i64, ptr %r2, !tbaa !22
  %r4 = load ptr, ptr %r1, !tbaa !19
  %r5 = trunc i64 %arg1 to i8
  %r6 = getelementptr i8, ptr %r4, i64 %r3
  store i8 %r5, ptr %r6
  %r7 = add i64 %r3, 1
  store i64 %r7, ptr %r2, !tbaa !22
  ret void
}

define internal fastcc void @std.bytes.bytesPushBytes(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef nonnull dereferenceable(24) align 8 %arg1) nounwind {
entry:
  %r1 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg1, i32 0, i32 1
  %r2 = getelementptr inbounds { ptr, i64, i64 }, ptr %r1, i32 0, i32 1
  %r3 = load i64, ptr %r2, !tbaa !22
  tail call fastcc void @std.bytes.bytesPushSlice(ptr %arg0, ptr %arg1, i64 0, i64 %r3)
  ret void
}

define internal fastcc void @std.bytes.bytesPushChar(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i8 noundef %arg1) nounwind {
entry:
  %r1 = zext i8 %arg1 to i64
  tail call fastcc void @std.bytes.bytesPushByte(ptr %arg0, i64 %r1)
  ret void
}

define internal fastcc void @std.bytes.bytesPushInt(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  %r10 = alloca i64, align 8
  %r11 = alloca [3 x i64]
  %r13 = alloca i64, align 8
  %r42 = alloca i64, align 8
  %r44 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = and i64 63, 63
  %r4 = shl i64 1, %r3
  %r5 = icmp eq i64 %arg1, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  call fastcc void @std.bytes.bytesPushByte(ptr %arg0, i64 48)
  br label %if.cont.29

if.else.4:
  %r6 = icmp eq i64 %arg1, %r4
  br i1 %r6, label %if.then.5, label %if.else.6

if.then.5:
  call fastcc void @std.bytes.bytesPushStr(ptr %arg0, ptr @.str.15)
  br label %if.cont.28

if.else.6:
  %r7 = icmp slt i64 %arg1, 0
  br i1 %r7, label %if.then.7, label %if.cont.9

if.then.7:
  call fastcc void @std.bytes.bytesPushByte(ptr %arg0, i64 45)
  %r8 = sub i64 0, %arg1
  br label %if.cont.9

if.cont.9:
  %r9 = phi i64 [ %r8, %if.then.7 ], [ %arg1, %if.else.6 ]
  store i64 %r9, ptr %r10, !tbaa !22
  %r12 = call ptr @llvm.launder.invariant.group.p0(ptr %r11)
  store i64 0, ptr %r13, !tbaa !22
  br label %while.cond.10

while.cond.10:
  %r14 = load i64, ptr %r10, !tbaa !22
  %r15 = icmp sgt i64 %r14, 0
  br i1 %r15, label %and.rhs.13, label %and.end.14

while.body.11:
  %r19 = load i64, ptr %r10, !tbaa !22
  %r20 = load i64, ptr %r13, !tbaa !22
  %r21 = icmp eq i64 10, 0
  br i1 %r21, label %rem.zero.15, label %rem.nonzero.16, !prof !10

while.end.12:
  %r37 = load i64, ptr %r13, !tbaa !22
  call fastcc void @std.bytes.ensureExtra(ptr %arg0, i64 %r37)
  %r38 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r39 = getelementptr inbounds { ptr, i64, i64 }, ptr %r38, i32 0, i32 1
  %r40 = load ptr, ptr %r38, !tbaa !19
  %r41 = load i64, ptr %r39, !tbaa !22
  store i64 %r41, ptr %r42, !tbaa !22
  %r43 = sub i64 %r37, 1
  store i64 %r43, ptr %r44, !tbaa !22
  br label %while.cond.25

and.rhs.13:
  %r16 = load i64, ptr %r13, !tbaa !22
  %r17 = icmp slt i64 %r16, 24
  br label %and.end.14

and.end.14:
  %r18 = phi i1 [ false, %while.cond.10 ], [ %r17, %and.rhs.13 ]
  br i1 %r18, label %while.body.11, label %while.end.12

rem.zero.15:
  call void @sdr_div_zero_fail()
  unreachable

rem.nonzero.16:
  %r22 = icmp eq i64 %r19, -9223372036854775808
  %r23 = icmp eq i64 10, -1
  %r24 = and i1 %r22, %r23
  br i1 %r24, label %rem.ov.17, label %rem.normal.18, !prof !10

rem.ov.17:
  br label %rem.done.19

rem.normal.18:
  %r25 = srem i64 %r19, 10
  br label %rem.done.19

rem.done.19:
  %r26 = phi i64 [ 0, %rem.ov.17 ], [ %r25, %rem.normal.18 ]
  %r27 = add i64 48, %r26
  %r28 = trunc i64 %r27 to i8
  %r29 = getelementptr i8, ptr %r12, i64 %r20
  store i8 %r28, ptr %r29
  %r30 = add i64 %r20, 1
  store i64 %r30, ptr %r13, !tbaa !22
  %r31 = icmp eq i64 10, 0
  br i1 %r31, label %div.zero.20, label %div.nonzero.21, !prof !10

div.zero.20:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.21:
  %r32 = icmp eq i64 %r19, -9223372036854775808
  %r33 = icmp eq i64 10, -1
  %r34 = and i1 %r32, %r33
  br i1 %r34, label %div.ov.22, label %div.normal.23, !prof !10

div.ov.22:
  br label %div.done.24

div.normal.23:
  %r35 = sdiv i64 %r19, 10
  br label %div.done.24

div.done.24:
  %r36 = phi i64 [ -9223372036854775808, %div.ov.22 ], [ %r35, %div.normal.23 ]
  store i64 %r36, ptr %r10, !tbaa !22
  br label %while.cond.10

while.cond.25:
  %r45 = load i64, ptr %r44, !tbaa !22
  %r46 = icmp sge i64 %r45, 0
  br i1 %r46, label %while.body.26, label %while.end.27

while.body.26:
  %r47 = load i64, ptr %r44, !tbaa !22
  %r48 = load i64, ptr %r42, !tbaa !22
  %r49 = getelementptr i8, ptr %r12, i64 %r47
  %r50 = load i8, ptr %r49
  %r51 = zext i8 %r50 to i64
  %r52 = trunc i64 %r51 to i8
  %r53 = getelementptr i8, ptr %r40, i64 %r48
  store i8 %r52, ptr %r53
  %r54 = add i64 %r48, 1
  store i64 %r54, ptr %r42, !tbaa !22
  %r55 = sub i64 %r47, 1
  store i64 %r55, ptr %r44, !tbaa !22
  br label %while.cond.25

while.end.27:
  %r56 = load i64, ptr %r42, !tbaa !22
  store i64 %r56, ptr %r39, !tbaa !22
  br label %if.cont.28

if.cont.28:
  %r57 = phi i8 [ 0, %if.then.5 ], [ 0, %while.end.27 ]
  br label %if.cont.29

if.cont.29:
  %r58 = phi i8 [ 0, %if.then.3 ], [ %r57, %if.cont.28 ]
  ret void
}

define internal fastcc void @std.bytes.bytesPushLine(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly %arg1) nounwind {
entry:
  call fastcc void @std.bytes.bytesPushStr(ptr %arg0, ptr %arg1)
  tail call fastcc void @std.bytes.bytesPushByte(ptr %arg0, i64 10)
  ret void
}

define internal fastcc void @std.bytes.bytesPushPtr(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr %arg1, i64 noundef %arg2) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = icmp sgt i64 %arg2, 0
  br i1 %r3, label %if.then.3, label %if.cont.5

if.then.3:
  call fastcc void @std.bytes.ensureExtra(ptr %arg0, i64 %arg2)
  %r4 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r5 = getelementptr inbounds { ptr, i64, i64 }, ptr %r4, i32 0, i32 1
  %r6 = load i64, ptr %r5, !tbaa !22
  %r7 = load ptr, ptr %r4, !tbaa !19
  %r8 = getelementptr i8, ptr %r7, i64 %r6
  call void @llvm.memmove.p0.p0.i64(ptr %r8, ptr %arg1, i64 %arg2, i1 false)
  %r9 = add i64 %r6, %arg2
  store i64 %r9, ptr %r5, !tbaa !22
  br label %if.cont.5

if.cont.5:
  %r10 = phi i8 [ 0, %if.then.3 ], [ 0, %gc.sp.cont.2 ]
  ret void
}

define internal fastcc void @std.bytes.bytesPushSlice(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef nonnull dereferenceable(24) align 8 %arg1, i64 noundef %arg2, i64 noundef %arg3) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg1, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = icmp slt i64 %arg2, 0
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = icmp slt i64 %arg3, 0
  br label %or.end.4

or.end.4:
  %r8 = phi i1 [ true, %gc.sp.cont.2 ], [ %r7, %or.rhs.3 ]
  br i1 %r8, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r9 = sub i64 %r5, %arg3
  %r10 = icmp sgt i64 %arg2, %r9
  br label %or.end.6

or.end.6:
  %r11 = phi i1 [ true, %or.end.4 ], [ %r10, %or.rhs.5 ]
  br i1 %r11, label %if.then.7, label %if.else.9

if.then.7:
  call void @sdr_panic_len(ptr @.str.16)
  unreachable

panic.after.8:
  br label %if.cont.13

if.else.9:
  %r12 = icmp sgt i64 %arg3, 0
  br i1 %r12, label %if.then.10, label %if.cont.12

if.then.10:
  %r13 = load ptr, ptr %r3, !tbaa !19
  call fastcc void @std.bytes.ensureExtra(ptr %arg0, i64 %arg3)
  %r14 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r15 = getelementptr inbounds { ptr, i64, i64 }, ptr %r14, i32 0, i32 1
  %r16 = load i64, ptr %r15, !tbaa !22
  %r17 = load ptr, ptr %r14, !tbaa !19
  %r18 = getelementptr i8, ptr %r17, i64 %r16
  %r19 = getelementptr i8, ptr %r13, i64 %arg2
  call void @llvm.memmove.p0.p0.i64(ptr %r18, ptr %r19, i64 %arg3, i1 false)
  %r20 = add i64 %r16, %arg3
  store i64 %r20, ptr %r15, !tbaa !22
  br label %if.cont.12

if.cont.12:
  %r21 = phi i8 [ 0, %if.then.10 ], [ 0, %if.else.9 ]
  br label %if.cont.13

if.cont.13:
  %r22 = phi i8 [ 0, %panic.after.8 ], [ %r21, %if.cont.12 ]
  ret void
}

define internal fastcc void @std.bytes.bytesPushStr(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly %arg1) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = load i64, ptr %arg1, !invariant.group !0, !tbaa !4, !range !9
  %r4 = icmp sgt i64 %r3, 0
  br i1 %r4, label %if.then.3, label %if.cont.5

if.then.3:
  call fastcc void @std.bytes.ensureExtra(ptr %arg0, i64 %r3)
  %r5 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r6 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 1
  %r7 = load i64, ptr %r6, !tbaa !22
  %r8 = load ptr, ptr %r5, !tbaa !19
  %r9 = getelementptr i8, ptr %arg1, i64 8
  %r10 = getelementptr i8, ptr %r8, i64 %r7
  call void @llvm.memcpy.p0.p0.i64(ptr %r10, ptr %r9, i64 %r3, i1 false)
  %r11 = add i64 %r7, %r3
  store i64 %r11, ptr %r6, !tbaa !22
  br label %if.cont.5

if.cont.5:
  %r12 = phi i8 [ 0, %if.then.3 ], [ 0, %gc.sp.cont.2 ]
  ret void
}

define internal fastcc void @std.bytes.bytesSet(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1, i64 noundef %arg2) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = icmp slt i64 %arg1, 0
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = icmp sge i64 %arg1, %r5
  br label %or.end.4

or.end.4:
  %r8 = phi i1 [ true, %gc.sp.cont.2 ], [ %r7, %or.rhs.3 ]
  br i1 %r8, label %if.then.5, label %if.else.7

if.then.5:
  call void @sdr_panic_len(ptr @.str.14)
  unreachable

panic.after.6:
  br label %if.cont.8

if.else.7:
  %r9 = load ptr, ptr %r3, !tbaa !19
  %r10 = trunc i64 %arg2 to i8
  %r11 = getelementptr i8, ptr %r9, i64 %arg1
  store i8 %r10, ptr %r11
  br label %if.cont.8

if.cont.8:
  %r12 = phi i8 [ 0, %panic.after.6 ], [ 0, %if.else.7 ]
  ret void
}

define internal fastcc noundef nonnull dereferenceable(24) align 8 ptr @std.bytes.bytesSlice(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1, i64 noundef %arg2) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = icmp slt i64 %arg1, 0
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = icmp slt i64 %arg2, %arg1
  br label %or.end.4

or.end.4:
  %r8 = phi i1 [ true, %gc.sp.cont.2 ], [ %r7, %or.rhs.3 ]
  br i1 %r8, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r9 = icmp sgt i64 %arg2, %r5
  br label %or.end.6

or.end.6:
  %r10 = phi i1 [ true, %or.end.4 ], [ %r9, %or.rhs.5 ]
  br i1 %r10, label %if.then.7, label %if.else.9

if.then.7:
  call void @sdr_panic_len(ptr @.str.16)
  unreachable

panic.after.8:
  br label %if.cont.13

if.else.9:
  %r11 = sub i64 %arg2, %arg1
  %r12 = icmp eq i64 %r11, 0
  br i1 %r12, label %if.then.10, label %if.else.11

if.then.10:
  %r13 = call ptr @gc_alloc_atomic_uninit(i64 1)
  %r14 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r14, !invariant.group !0, !tbaa !13
  %r15 = getelementptr inbounds { i32, [3 x i64] }, ptr %r14, i32 0, i32 1
  store atomic ptr %r13, ptr %r15 monotonic, align 8, !tbaa !19
  %r16 = getelementptr inbounds { ptr, i64, i64 }, ptr %r15, i32 0, i32 1
  store i64 0, ptr %r16, !tbaa !22
  %r17 = getelementptr inbounds { ptr, i64, i64 }, ptr %r15, i32 0, i32 2
  store i64 1, ptr %r17, !tbaa !22
  br label %if.cont.12

if.else.11:
  %r18 = call ptr @gc_alloc_atomic_uninit(i64 %r11)
  %r19 = load ptr, ptr %r3, !tbaa !19
  %r20 = getelementptr i8, ptr %r19, i64 %arg1
  call void @llvm.memmove.p0.p0.i64(ptr %r18, ptr %r20, i64 %r11, i1 false)
  %r21 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r21, !invariant.group !0, !tbaa !13
  %r22 = getelementptr inbounds { i32, [3 x i64] }, ptr %r21, i32 0, i32 1
  store atomic ptr %r18, ptr %r22 monotonic, align 8, !tbaa !19
  %r23 = getelementptr inbounds { ptr, i64, i64 }, ptr %r22, i32 0, i32 1
  store i64 %r11, ptr %r23, !tbaa !22
  %r24 = getelementptr inbounds { ptr, i64, i64 }, ptr %r22, i32 0, i32 2
  store i64 %r11, ptr %r24, !tbaa !22
  br label %if.cont.12

if.cont.12:
  %r25 = phi ptr [ %r14, %if.then.10 ], [ %r21, %if.else.11 ]
  br label %if.cont.13

if.cont.13:
  %r26 = phi ptr [ null, %panic.after.8 ], [ %r25, %if.cont.12 ]
  ret ptr %r26
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.bytes.bytesSliceToString(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1, i64 noundef %arg2) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = load i64, ptr %r4, !tbaa !22
  %r6 = icmp slt i64 %arg1, 0
  br i1 %r6, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r7 = icmp slt i64 %arg2, 0
  br label %or.end.4

or.end.4:
  %r8 = phi i1 [ true, %gc.sp.cont.2 ], [ %r7, %or.rhs.3 ]
  br i1 %r8, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r9 = sub i64 %r5, %arg2
  %r10 = icmp sgt i64 %arg1, %r9
  br label %or.end.6

or.end.6:
  %r11 = phi i1 [ true, %or.end.4 ], [ %r10, %or.rhs.5 ]
  br i1 %r11, label %if.then.7, label %if.else.9

if.then.7:
  call void @sdr_panic_len(ptr @.str.16)
  unreachable

panic.after.8:
  br label %if.cont.13

if.else.9:
  %r12 = icmp eq i64 %arg2, 0
  br i1 %r12, label %if.cont.12, label %if.else.11

if.else.11:
  %r13 = load ptr, ptr %r3, !tbaa !19
  %r14 = getelementptr i8, ptr %r13, i64 %arg1
  %r15 = add i64 %arg2, 9
  %r16 = call ptr @gc_alloc_atomic_uninit(i64 %r15)
  store i64 %arg2, ptr %r16, !invariant.group !0, !tbaa !4
  %r17 = getelementptr i8, ptr %r16, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r17, ptr %r14, i64 %arg2, i1 false)
  %r18 = getelementptr i8, ptr %r17, i64 %arg2
  store i8 0, ptr %r18, !tbaa !6
  br label %if.cont.12

if.cont.12:
  %r19 = phi ptr [ @.str.17, %if.else.9 ], [ %r16, %if.else.11 ]
  br label %if.cont.13

if.cont.13:
  %r20 = phi ptr [ null, %panic.after.8 ], [ %r19, %if.cont.12 ]
  ret ptr %r20
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.bytes.bytesToString(ptr noundef nonnull dereferenceable(24) align 8 %arg0) nounwind {
entry:
  %r1 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r2 = getelementptr inbounds { ptr, i64, i64 }, ptr %r1, i32 0, i32 1
  %r3 = load ptr, ptr %r1, !tbaa !19
  %r4 = load i64, ptr %r2, !tbaa !22
  %r5 = add i64 %r4, 9
  %r6 = call ptr @gc_alloc_atomic_uninit(i64 %r5)
  store i64 %r4, ptr %r6, !invariant.group !0, !tbaa !4
  %r7 = getelementptr i8, ptr %r6, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r7, ptr %r3, i64 %r4, i1 false)
  %r8 = getelementptr i8, ptr %r7, i64 %r4
  store i8 0, ptr %r8, !tbaa !6
  ret ptr %r6
}

define internal fastcc noundef nonnull dereferenceable(24) align 8 ptr @std.bytes.bytesWithCap(i64 noundef %arg0) nounwind {
entry:
  %r1 = icmp slt i64 %arg0, 32
  %r2 = select i1 %r1, i64 32, i64 %arg0
  %r3 = call ptr @gc_alloc_atomic_uninit(i64 %r2)
  %r4 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r4, !invariant.group !0, !tbaa !13
  %r5 = getelementptr inbounds { i32, [3 x i64] }, ptr %r4, i32 0, i32 1
  store atomic ptr %r3, ptr %r5 monotonic, align 8, !tbaa !19
  %r6 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 1
  store i64 0, ptr %r6, !tbaa !22
  %r7 = getelementptr inbounds { ptr, i64, i64 }, ptr %r5, i32 0, i32 2
  store i64 %r2, ptr %r7, !tbaa !22
  ret ptr %r4
}

define internal fastcc noundef nonnull dereferenceable(24) align 8 ptr @std.bytes.bytesZeroed(i64 noundef %arg0) nounwind {
entry:
  %r11 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = icmp slt i64 %arg0, 0
  br i1 %r3, label %if.then.3, label %if.else.5

if.then.3:
  call void @sdr_panic_len(ptr @.str.18)
  unreachable

panic.after.4:
  br label %if.cont.12

if.else.5:
  %r4 = icmp eq i64 %arg0, 0
  br i1 %r4, label %if.then.6, label %if.else.7

if.then.6:
  %r5 = call ptr @gc_alloc_atomic_uninit(i64 1)
  %r6 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r6, !invariant.group !0, !tbaa !13
  %r7 = getelementptr inbounds { i32, [3 x i64] }, ptr %r6, i32 0, i32 1
  store atomic ptr %r5, ptr %r7 monotonic, align 8, !tbaa !19
  %r8 = getelementptr inbounds { ptr, i64, i64 }, ptr %r7, i32 0, i32 1
  store i64 0, ptr %r8, !tbaa !22
  %r9 = getelementptr inbounds { ptr, i64, i64 }, ptr %r7, i32 0, i32 2
  store i64 1, ptr %r9, !tbaa !22
  br label %if.cont.11

if.else.7:
  %r10 = call ptr @gc_alloc_atomic_uninit(i64 %arg0)
  store i64 0, ptr %r11, !tbaa !22
  br label %while.cond.8

while.cond.8:
  %r12 = load i64, ptr %r11, !tbaa !22
  %r13 = icmp slt i64 %r12, %arg0
  br i1 %r13, label %while.body.9, label %while.end.10

while.body.9:
  %r14 = load i64, ptr %r11, !tbaa !22
  %r15 = trunc i64 0 to i8
  %r16 = getelementptr i8, ptr %r10, i64 %r14
  store i8 %r15, ptr %r16
  %r17 = add i64 %r14, 1
  store i64 %r17, ptr %r11, !tbaa !22
  br label %while.cond.8

while.end.10:
  %r18 = call ptr @__sdr_tlab_alloc_masked(i64 40, i64 33554468, i64 32, i64 2)
  store i32 0, ptr %r18, !invariant.group !0, !tbaa !13
  %r19 = getelementptr inbounds { i32, [3 x i64] }, ptr %r18, i32 0, i32 1
  store atomic ptr %r10, ptr %r19 monotonic, align 8, !tbaa !19
  %r20 = getelementptr inbounds { ptr, i64, i64 }, ptr %r19, i32 0, i32 1
  store i64 %arg0, ptr %r20, !tbaa !22
  %r21 = getelementptr inbounds { ptr, i64, i64 }, ptr %r19, i32 0, i32 2
  store i64 %arg0, ptr %r21, !tbaa !22
  br label %if.cont.11

if.cont.11:
  %r22 = phi ptr [ %r6, %if.then.6 ], [ %r18, %while.end.10 ]
  br label %if.cont.12

if.cont.12:
  %r23 = phi ptr [ null, %panic.after.4 ], [ %r22, %if.cont.11 ]
  ret ptr %r23
}

define internal fastcc void @std.bytes.ensureExtra(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  %r28 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = getelementptr inbounds { i32, [3 x i64] }, ptr %arg0, i32 0, i32 1
  %r4 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 1
  %r5 = getelementptr inbounds { ptr, i64, i64 }, ptr %r3, i32 0, i32 2
  %r6 = load i64, ptr %r4, !tbaa !22
  %r7 = load i64, ptr %r5, !tbaa !22
  %r8 = and i64 62, 63
  %r9 = shl i64 1, %r8
  %r10 = sub i64 %r9, 1
  %r11 = icmp eq i64 2, 0
  br i1 %r11, label %div.zero.3, label %div.nonzero.4, !prof !10

div.zero.3:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.4:
  %r12 = icmp eq i64 %r10, -9223372036854775808
  %r13 = icmp eq i64 2, -1
  %r14 = and i1 %r12, %r13
  br i1 %r14, label %div.ov.5, label %div.normal.6, !prof !10

div.ov.5:
  br label %div.done.7

div.normal.6:
  %r15 = sdiv i64 %r10, 2
  br label %div.done.7

div.done.7:
  %r16 = phi i64 [ -9223372036854775808, %div.ov.5 ], [ %r15, %div.normal.6 ]
  %r17 = icmp slt i64 %arg1, 0
  br i1 %r17, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r18 = sub i64 %r10, %r6
  %r19 = icmp sgt i64 %arg1, %r18
  br label %or.end.9

or.end.9:
  %r20 = phi i1 [ true, %div.done.7 ], [ %r19, %or.rhs.8 ]
  br i1 %r20, label %if.then.10, label %if.else.12

if.then.10:
  call void @sdr_panic_len(ptr @.str.19)
  unreachable

panic.after.11:
  br label %if.cont.33

if.else.12:
  %r21 = add i64 %r6, %arg1
  %r22 = icmp sgt i64 %r21, %r7
  br i1 %r22, label %if.then.13, label %if.cont.32

if.then.13:
  %r23 = icmp slt i64 %r7, 32
  br i1 %r23, label %if.cont.19, label %if.else.15

if.else.15:
  %r24 = icmp sge i64 %r7, %r16
  br i1 %r24, label %if.cont.18, label %if.else.17

if.else.17:
  %r25 = mul i64 %r7, 2
  br label %if.cont.18

if.cont.18:
  %r26 = phi i64 [ %r10, %if.else.15 ], [ %r25, %if.else.17 ]
  br label %if.cont.19

if.cont.19:
  %r27 = phi i64 [ 32, %if.then.13 ], [ %r26, %if.cont.18 ]
  store i64 %r27, ptr %r28, !tbaa !22
  br label %while.cond.20

while.cond.20:
  %r29 = load i64, ptr %r28, !tbaa !22
  %r30 = icmp slt i64 %r29, %r21
  br i1 %r30, label %while.body.21, label %while.end.22

while.body.21:
  %r31 = load i64, ptr %r28, !tbaa !22
  %r32 = icmp sge i64 %r31, %r16
  br i1 %r32, label %if.cont.25, label %if.else.24

while.end.22:
  %r35 = load i64, ptr %r28, !tbaa !22
  %r36 = call ptr @gc_alloc_atomic_uninit(i64 %r35)
  %r37 = icmp sgt i64 %r6, 0
  br i1 %r37, label %if.then.26, label %if.cont.28

if.else.24:
  %r33 = mul i64 %r31, 2
  br label %if.cont.25

if.cont.25:
  %r34 = phi i64 [ %r10, %while.body.21 ], [ %r33, %if.else.24 ]
  store i64 %r34, ptr %r28, !tbaa !22
  br label %while.cond.20

if.then.26:
  %r38 = load ptr, ptr %r3, !tbaa !19
  call void @llvm.memmove.p0.p0.i64(ptr %r36, ptr %r38, i64 %r6, i1 false)
  br label %if.cont.28

if.cont.28:
  %r39 = phi i8 [ 0, %if.then.26 ], [ 0, %while.end.22 ]
  store atomic ptr %r36, ptr %r3 monotonic, align 8, !tbaa !19
  %r40 = getelementptr i8, ptr %arg0, i64 -8
  %r41 = load atomic i64, ptr %r40 monotonic, align 8, !tbaa !8
  %r42 = and i64 %r41, 8388610
  %r43 = icmp eq i64 %r42, 8388608
  br i1 %r43, label %wb.slow.29, label %wb.done.30, !prof !10

wb.slow.29:
  call void @gc_write_barrier_slot(ptr %arg0, ptr %r3, i64 8)
  br label %wb.done.30

wb.done.30:
  store i64 %r35, ptr %r5, !tbaa !22
  br label %if.cont.32

if.cont.32:
  %r44 = phi i8 [ 0, %wb.done.30 ], [ 0, %if.else.12 ]
  br label %if.cont.33

if.cont.33:
  %r45 = phi i8 [ 0, %panic.after.11 ], [ %r44, %if.cont.32 ]
  ret void
}

define internal fastcc noundef double @std.list.listFold_Shape_Float(ptr noundef readonly %arg0, double noundef %arg1, ptr noundef nocapture %arg2) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = icmp eq ptr %arg0, null
  br i1 %r3, label %br.cont.5, label %br.some.4

br.some.4:
  %r4 = load ptr, ptr %arg0, !tbaa !17
  %r5 = getelementptr inbounds { ptr, ptr }, ptr %arg0, i32 0, i32 1
  %r6 = load ptr, ptr %r5, !tbaa !17
  %r7 = getelementptr inbounds { ptr, ptr }, ptr %arg2, i32 0, i32 1
  %r8 = load ptr, ptr %arg2, !invariant.group !0, !tbaa !25
  %r9 = call double %r8(double %arg1, ptr %r4, ptr %r7)
  %r10 = tail call fastcc double @std.list.listFold_Shape_Float(ptr %r6, double %r9, ptr %arg2)
  br label %br.cont.5

br.cont.5:
  %r11 = phi double [ %arg1, %gc.sp.cont.2 ], [ %r10, %br.some.4 ]
  ret double %r11
}

define internal fastcc noundef ptr @std.list.listRev_String(ptr noundef readonly %arg0) nounwind {
entry:
  %r1 = tail call fastcc ptr @std.list.revLoop_String(ptr %arg0, ptr null)
  ret ptr %r1
}

define internal fastcc noundef ptr @std.list.revLoop_String(ptr noundef readonly %arg0, ptr noundef readonly %arg1) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = icmp eq ptr %arg0, null
  br i1 %r3, label %br.cont.5, label %br.some.4

br.some.4:
  %r4 = load ptr, ptr %arg0, !tbaa !17
  %r5 = getelementptr inbounds { ptr, ptr }, ptr %arg0, i32 0, i32 1
  %r6 = load ptr, ptr %r5, !tbaa !17
  %r7 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r4, ptr %r7, !tbaa !17
  %r8 = getelementptr inbounds { ptr, ptr }, ptr %r7, i32 0, i32 1
  store ptr %arg1, ptr %r8, !tbaa !17
  %r9 = tail call fastcc ptr @std.list.revLoop_String(ptr %r6, ptr %r7)
  br label %br.cont.5

br.cont.5:
  %r10 = phi ptr [ %arg1, %gc.sp.cont.2 ], [ %r9, %br.some.4 ]
  ret ptr %r10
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

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.boolToStr(i1 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = select i1 %arg0, ptr @.str.2, ptr @.str.3
  ret ptr %r1
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.floatToHex16(double noundef %arg0) nounwind {
entry:
  %r1 = bitcast double %arg0 to i64
  %r2 = tail call fastcc ptr @std.str.i64ToHex16(i64 %r1)
  ret ptr %r2
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.floatToStr(double noundef %arg0) nounwind {
entry:
  %r3 = alloca [64 x i8]
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = call i32 @sdr_fmt_f64(double %arg0, ptr %r3, i32 64)
  %r5 = icmp slt i32 %r4, 0
  %r6 = select i1 %r5, i32 0, i32 %r4
  %r7 = icmp sgt i32 %r6, 64
  %r8 = select i1 %r7, i32 64, i32 %r6
  %r9 = zext i32 %r8 to i64
  %r10 = add i64 %r9, 9
  %r11 = call ptr @gc_alloc_atomic_uninit(i64 %r10)
  store i64 %r9, ptr %r11, !invariant.group !0, !tbaa !4
  %r12 = getelementptr i8, ptr %r11, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r12, ptr %r3, i64 %r9, i1 false)
  %r13 = getelementptr i8, ptr %r12, i64 %r9
  store i8 0, ptr %r13, !tbaa !6
  ret ptr %r11
}

define internal fastcc noundef i64 @std.str.hexDigitByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp slt i64 %arg0, 10
  br i1 %r1, label %if.then.1, label %if.else.2

if.then.1:
  %r2 = add i64 48, %arg0
  br label %if.cont.3

if.else.2:
  %r3 = add i64 55, %arg0
  br label %if.cont.3

if.cont.3:
  %r4 = phi i64 [ %r2, %if.then.1 ], [ %r3, %if.else.2 ]
  ret i64 %r4
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.i32ToStr(i32 noundef %arg0) nounwind {
entry:
  %r4 = alloca [24 x i8], align 1
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = sext i32 %arg0 to i64
  %r5 = getelementptr inbounds [24 x i8], ptr %r4, i64 0, i64 24
  %r6 = call fastcc i64 @__sdr_fmt_i64_tail(i64 %r3, ptr %r5), !range !26
  %r7 = add i64 %r6, 9
  %r8 = call ptr @gc_alloc_atomic_uninit(i64 %r7)
  store i64 %r6, ptr %r8, !invariant.group !0, !tbaa !4
  %r9 = getelementptr i8, ptr %r8, i64 8
  %r10 = sub i64 0, %r6
  %r11 = getelementptr inbounds i8, ptr %r5, i64 %r10
  call void @llvm.memcpy.p0.p0.i64(ptr %r9, ptr %r11, i64 %r6, i1 false)
  %r12 = getelementptr i8, ptr %r9, i64 %r6
  store i8 0, ptr %r12, !tbaa !6
  ret ptr %r8
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.i64ToHex16(i64 noundef %arg0) nounwind {
entry:
  %r1 = alloca %st.0
  %r13 = alloca { ptr, ptr, ptr }, align 8
  %r16 = alloca i64, align 8
  %r2 = getelementptr inbounds { i64, ptr }, ptr %r1, i32 0, i32 1
  %r3 = getelementptr i8, ptr %r2, i64 -8
  store i64 0, ptr %r3
  %r4 = getelementptr inbounds %st.0, ptr %r1, i32 0, i32 1
  %r5 = getelementptr inbounds { i64, i64 }, ptr %r4, i32 0, i32 1
  %r6 = getelementptr i8, ptr %r5, i64 -8
  store i64 0, ptr %r6
  %r7 = getelementptr inbounds %st.0, ptr %r1, i32 0, i32 2
  %r8 = getelementptr inbounds { i64, i64 }, ptr %r7, i32 0, i32 1
  %r9 = getelementptr i8, ptr %r8, i64 -8
  store i64 0, ptr %r9
  %r10 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r11 = icmp ne i32 %r10, 0
  br i1 %r11, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r12 = call ptr @gc_alloc_atomic_uninit(i64 32)
  store ptr %r12, ptr %r2, !tbaa !19
  store i64 0, ptr %r5, !tbaa !22
  store i64 32, ptr %r8, !tbaa !22
  store ptr %r2, ptr %r13, !tbaa !15
  %r14 = getelementptr inbounds { ptr, ptr, ptr }, ptr %r13, i32 0, i32 1
  store ptr %r5, ptr %r14, !tbaa !15
  %r15 = getelementptr inbounds { ptr, ptr, ptr }, ptr %r13, i32 0, i32 2
  store ptr %r8, ptr %r15, !tbaa !15
  call fastcc void @"$gs$borrow$0$std.bytes.bytesPushStr"(ptr %r13, ptr @.str.20)
  store i64 60, ptr %r16, !tbaa !22
  br label %while.cond.3

while.cond.3:
  %r17 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r18 = icmp ne i32 %r17, 0
  br i1 %r18, label %gc.sp.slow.6, label %gc.sp.cont.7, !prof !10

while.body.4:
  %r21 = load i64, ptr %r16, !tbaa !22
  %r22 = and i64 %r21, 63
  %r23 = lshr i64 %arg0, %r22
  %r24 = and i64 %r23, 15
  %r25 = icmp slt i64 %r24, 10
  br i1 %r25, label %if.then.8, label %if.else.9

while.end.5:
  %r30 = load ptr, ptr %r2, !tbaa !19
  %r31 = load i64, ptr %r5, !tbaa !22
  %r32 = add i64 %r31, 9
  %r33 = call ptr @gc_alloc_atomic_uninit(i64 %r32)
  store i64 %r31, ptr %r33, !invariant.group !0, !tbaa !4
  %r34 = getelementptr i8, ptr %r33, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r34, ptr %r30, i64 %r31, i1 false)
  %r35 = getelementptr i8, ptr %r34, i64 %r31
  store i8 0, ptr %r35, !tbaa !6
  ret ptr %r33

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r19 = load i64, ptr %r16, !tbaa !22
  %r20 = icmp sge i64 %r19, 0
  br i1 %r20, label %while.body.4, label %while.end.5

if.then.8:
  %r26 = add i64 48, %r24
  br label %if.cont.10

if.else.9:
  %r27 = add i64 55, %r24
  br label %if.cont.10

if.cont.10:
  %r28 = phi i64 [ %r26, %if.then.8 ], [ %r27, %if.else.9 ]
  call fastcc void @"$gs$borrow$0$std.bytes.bytesPushByte"(ptr %r13, i64 %r28)
  %r29 = sub i64 %r21, 4
  store i64 %r29, ptr %r16, !tbaa !22
  br label %while.cond.3
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.i64ToStr(i64 noundef %arg0) nounwind {
entry:
  %r3 = alloca [24 x i8], align 1
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = getelementptr inbounds [24 x i8], ptr %r3, i64 0, i64 24
  %r5 = call fastcc i64 @__sdr_fmt_i64_tail(i64 %arg0, ptr %r4), !range !26
  %r6 = add i64 %r5, 9
  %r7 = call ptr @gc_alloc_atomic_uninit(i64 %r6)
  store i64 %r5, ptr %r7, !invariant.group !0, !tbaa !4
  %r8 = getelementptr i8, ptr %r7, i64 8
  %r9 = sub i64 0, %r5
  %r10 = getelementptr inbounds i8, ptr %r4, i64 %r9
  call void @llvm.memcpy.p0.p0.i64(ptr %r8, ptr %r10, i64 %r5, i1 false)
  %r11 = getelementptr i8, ptr %r8, i64 %r5
  store i8 0, ptr %r11, !tbaa !6
  ret ptr %r7
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.intToStr(i64 noundef %arg0) nounwind {
entry:
  %r3 = alloca [24 x i8], align 1
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r4 = getelementptr inbounds [24 x i8], ptr %r3, i64 0, i64 24
  %r5 = call fastcc i64 @__sdr_fmt_i64_tail(i64 %arg0, ptr %r4), !range !26
  %r6 = add i64 %r5, 9
  %r7 = call ptr @gc_alloc_atomic_uninit(i64 %r6)
  store i64 %r5, ptr %r7, !invariant.group !0, !tbaa !4
  %r8 = getelementptr i8, ptr %r7, i64 8
  %r9 = sub i64 0, %r5
  %r10 = getelementptr inbounds i8, ptr %r4, i64 %r9
  call void @llvm.memcpy.p0.p0.i64(ptr %r8, ptr %r10, i64 %r5, i1 false)
  %r11 = getelementptr i8, ptr %r8, i64 %r5
  store i8 0, ptr %r11, !tbaa !6
  ret ptr %r7
}

define internal fastcc noundef i1 @std.str.isAlpha(i8 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = zext i8 %arg0 to i64
  %r2 = icmp sge i64 %r1, 65
  br i1 %r2, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r3 = icmp sle i64 %r1, 90
  br label %and.end.2

and.end.2:
  %r4 = phi i1 [ false, %entry ], [ %r3, %and.rhs.1 ]
  br i1 %r4, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r5 = icmp sge i64 %r1, 97
  br i1 %r5, label %and.rhs.5, label %and.end.6

or.end.4:
  %r8 = phi i1 [ true, %and.end.2 ], [ %r7, %and.end.6 ]
  ret i1 %r8

and.rhs.5:
  %r6 = icmp sle i64 %r1, 122
  br label %and.end.6

and.end.6:
  %r7 = phi i1 [ false, %or.rhs.3 ], [ %r6, %and.rhs.5 ]
  br label %or.end.4
}

define internal fastcc noundef i1 @std.str.isAlphaByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 65
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 90
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  br i1 %r3, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r4 = icmp sge i64 %arg0, 97
  br i1 %r4, label %and.rhs.5, label %and.end.6

or.end.4:
  %r7 = phi i1 [ true, %and.end.2 ], [ %r6, %and.end.6 ]
  ret i1 %r7

and.rhs.5:
  %r5 = icmp sle i64 %arg0, 122
  br label %and.end.6

and.end.6:
  %r6 = phi i1 [ false, %or.rhs.3 ], [ %r5, %and.rhs.5 ]
  br label %or.end.4
}

define internal fastcc noundef i1 @std.str.isAlphaNumByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 65
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 90
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  br i1 %r3, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r4 = icmp sge i64 %arg0, 97
  br i1 %r4, label %and.rhs.5, label %and.end.6

or.end.4:
  %r7 = phi i1 [ true, %and.end.2 ], [ %r6, %and.end.6 ]
  br i1 %r7, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r5 = icmp sle i64 %arg0, 122
  br label %and.end.6

and.end.6:
  %r6 = phi i1 [ false, %or.rhs.3 ], [ %r5, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r8 = icmp sge i64 %arg0, 48
  br i1 %r8, label %and.rhs.9, label %and.end.10

or.end.8:
  %r11 = phi i1 [ true, %or.end.4 ], [ %r10, %and.end.10 ]
  ret i1 %r11

and.rhs.9:
  %r9 = icmp sle i64 %arg0, 57
  br label %and.end.10

and.end.10:
  %r10 = phi i1 [ false, %or.rhs.7 ], [ %r9, %and.rhs.9 ]
  br label %or.end.8
}

define internal fastcc noundef i1 @std.str.isDigit(i8 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = zext i8 %arg0 to i64
  %r2 = icmp sge i64 %r1, 48
  br i1 %r2, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r3 = icmp sle i64 %r1, 57
  br label %and.end.2

and.end.2:
  %r4 = phi i1 [ false, %entry ], [ %r3, %and.rhs.1 ]
  ret i1 %r4
}

define internal fastcc noundef i1 @std.str.isDigitByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 48
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 57
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  ret i1 %r3
}

define internal fastcc noundef i1 @std.str.isIdentContByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 65
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 90
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  br i1 %r3, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r4 = icmp sge i64 %arg0, 97
  br i1 %r4, label %and.rhs.5, label %and.end.6

or.end.4:
  %r7 = phi i1 [ true, %and.end.2 ], [ %r6, %and.end.6 ]
  br i1 %r7, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r5 = icmp sle i64 %arg0, 122
  br label %and.end.6

and.end.6:
  %r6 = phi i1 [ false, %or.rhs.3 ], [ %r5, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r8 = icmp sge i64 %arg0, 48
  br i1 %r8, label %and.rhs.9, label %and.end.10

or.end.8:
  %r11 = phi i1 [ true, %or.end.4 ], [ %r10, %and.end.10 ]
  br i1 %r11, label %or.end.12, label %or.rhs.11

and.rhs.9:
  %r9 = icmp sle i64 %arg0, 57
  br label %and.end.10

and.end.10:
  %r10 = phi i1 [ false, %or.rhs.7 ], [ %r9, %and.rhs.9 ]
  br label %or.end.8

or.rhs.11:
  %r12 = icmp eq i64 %arg0, 95
  br label %or.end.12

or.end.12:
  %r13 = phi i1 [ true, %or.end.8 ], [ %r12, %or.rhs.11 ]
  ret i1 %r13
}

define internal fastcc noundef i1 @std.str.isIdentStartByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 65
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 90
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  br i1 %r3, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r4 = icmp sge i64 %arg0, 97
  br i1 %r4, label %and.rhs.5, label %and.end.6

or.end.4:
  %r7 = phi i1 [ true, %and.end.2 ], [ %r6, %and.end.6 ]
  br i1 %r7, label %or.end.8, label %or.rhs.7

and.rhs.5:
  %r5 = icmp sle i64 %arg0, 122
  br label %and.end.6

and.end.6:
  %r6 = phi i1 [ false, %or.rhs.3 ], [ %r5, %and.rhs.5 ]
  br label %or.end.4

or.rhs.7:
  %r8 = icmp eq i64 %arg0, 95
  br label %or.end.8

or.end.8:
  %r9 = phi i1 [ true, %or.end.4 ], [ %r8, %or.rhs.7 ]
  ret i1 %r9
}

define internal fastcc noundef i1 @std.str.isLowerByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 97
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 122
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  ret i1 %r3
}

define internal fastcc noundef i1 @std.str.isSpace(i8 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = zext i8 %arg0 to i64
  %r2 = icmp eq i64 %r1, 32
  br i1 %r2, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r3 = icmp eq i64 %r1, 9
  br label %or.end.2

or.end.2:
  %r4 = phi i1 [ true, %entry ], [ %r3, %or.rhs.1 ]
  br i1 %r4, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r5 = icmp eq i64 %r1, 10
  br label %or.end.4

or.end.4:
  %r6 = phi i1 [ true, %or.end.2 ], [ %r5, %or.rhs.3 ]
  br i1 %r6, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r7 = icmp eq i64 %r1, 13
  br label %or.end.6

or.end.6:
  %r8 = phi i1 [ true, %or.end.4 ], [ %r7, %or.rhs.5 ]
  ret i1 %r8
}

define internal fastcc noundef i1 @std.str.isSpaceByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp eq i64 %arg0, 32
  br i1 %r1, label %or.end.2, label %or.rhs.1

or.rhs.1:
  %r2 = icmp eq i64 %arg0, 9
  br label %or.end.2

or.end.2:
  %r3 = phi i1 [ true, %entry ], [ %r2, %or.rhs.1 ]
  br i1 %r3, label %or.end.4, label %or.rhs.3

or.rhs.3:
  %r4 = icmp eq i64 %arg0, 10
  br label %or.end.4

or.end.4:
  %r5 = phi i1 [ true, %or.end.2 ], [ %r4, %or.rhs.3 ]
  br i1 %r5, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r6 = icmp eq i64 %arg0, 13
  br label %or.end.6

or.end.6:
  %r7 = phi i1 [ true, %or.end.4 ], [ %r6, %or.rhs.5 ]
  ret i1 %r7
}

define internal fastcc noundef i1 @std.str.isUpperByte(i64 noundef %arg0) nounwind willreturn memory(none) {
entry:
  %r1 = icmp sge i64 %arg0, 65
  br i1 %r1, label %and.rhs.1, label %and.end.2

and.rhs.1:
  %r2 = icmp sle i64 %arg0, 90
  br label %and.end.2

and.end.2:
  %r3 = phi i1 [ false, %entry ], [ %r2, %and.rhs.1 ]
  ret i1 %r3
}

define internal fastcc noundef { i32, double, ptr } @std.str.parseFloat(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0) nounwind {
entry:
  %r8 = alloca i64, align 8
  %r17 = alloca i64, align 8
  %r37 = alloca i64, align 8
  %r116 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = call fastcc ptr @std.str.strTrim(ptr %arg0)
  %r4 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r5 = icmp eq i64 %r4, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  %r6 = insertvalue { i32, double, ptr } zeroinitializer, i32 1, 0
  %r7 = insertvalue { i32, double, ptr } %r6, ptr @.str.21, 2
  br label %if.cont.89

if.else.4:
  store i64 0, ptr %r8, !tbaa !22
  %r9 = add i64 0, 8
  %r10 = getelementptr i8, ptr %r3, i64 %r9
  %r11 = load i8, ptr %r10, !tbaa !6
  %r12 = zext i8 %r11 to i64
  %r13 = icmp eq i64 %r12, 45
  br i1 %r13, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r14 = icmp eq i64 %r12, 43
  br label %or.end.6

or.end.6:
  %r15 = phi i1 [ true, %if.else.4 ], [ %r14, %or.rhs.5 ]
  br i1 %r15, label %if.then.7, label %if.cont.9

if.then.7:
  store i64 1, ptr %r8, !tbaa !22
  br label %if.cont.9

if.cont.9:
  %r16 = phi i8 [ 0, %if.then.7 ], [ 0, %or.end.6 ]
  store i64 0, ptr %r17, !tbaa !22
  br label %while.cond.10

while.cond.10:
  %r18 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r19 = icmp ne i32 %r18, 0
  br i1 %r19, label %gc.sp.slow.13, label %gc.sp.cont.14, !prof !10

while.body.11:
  %r33 = load i64, ptr %r17, !tbaa !22
  %r34 = add i64 %r33, 1
  store i64 %r34, ptr %r17, !tbaa !22
  %r35 = load i64, ptr %r8, !tbaa !22
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r8, !tbaa !22
  br label %while.cond.10

while.end.12:
  store i64 0, ptr %r37, !tbaa !22
  %r38 = load i64, ptr %r8, !tbaa !22
  %r39 = icmp slt i64 %r38, %r4
  br i1 %r39, label %and.rhs.21, label %and.end.22

gc.sp.slow.13:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.14

gc.sp.cont.14:
  %r20 = load i64, ptr %r8, !tbaa !22
  %r21 = icmp slt i64 %r20, %r4
  br i1 %r21, label %and.rhs.15, label %and.end.16

and.rhs.15:
  %r22 = load i64, ptr %r8, !tbaa !22
  %r23 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r24 = icmp uge i64 %r22, %r23
  br i1 %r24, label %str.oob_trap.17, label %str.ok.18, !prof !10

and.end.16:
  %r32 = phi i1 [ false, %gc.sp.cont.14 ], [ %r31, %and.end.20 ]
  br i1 %r32, label %while.body.11, label %while.end.12

str.oob_trap.17:
  call void @sdr_bounds_fail64(i64 %r22, i64 %r23)
  unreachable

str.ok.18:
  %r25 = add i64 %r22, 8
  %r26 = getelementptr i8, ptr %r3, i64 %r25
  %r27 = load i8, ptr %r26, !tbaa !6
  %r28 = zext i8 %r27 to i64
  %r29 = icmp sge i64 %r28, 48
  br i1 %r29, label %and.rhs.19, label %and.end.20

and.rhs.19:
  %r30 = icmp sle i64 %r28, 57
  br label %and.end.20

and.end.20:
  %r31 = phi i1 [ false, %str.ok.18 ], [ %r30, %and.rhs.19 ]
  br label %and.end.16

and.rhs.21:
  %r40 = load i64, ptr %r8, !tbaa !22
  %r41 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r42 = icmp uge i64 %r40, %r41
  br i1 %r42, label %str.oob_trap.23, label %str.ok.24, !prof !10

and.end.22:
  %r48 = phi i1 [ false, %while.end.12 ], [ %r47, %str.ok.24 ]
  br i1 %r48, label %if.then.25, label %if.cont.38

str.oob_trap.23:
  call void @sdr_bounds_fail64(i64 %r40, i64 %r41)
  unreachable

str.ok.24:
  %r43 = add i64 %r40, 8
  %r44 = getelementptr i8, ptr %r3, i64 %r43
  %r45 = load i8, ptr %r44, !tbaa !6
  %r46 = zext i8 %r45 to i64
  %r47 = icmp eq i64 %r46, 46
  br label %and.end.22

if.then.25:
  %r49 = load i64, ptr %r8, !tbaa !22
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r8, !tbaa !22
  br label %while.cond.26

while.cond.26:
  %r51 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r52 = icmp ne i32 %r51, 0
  br i1 %r52, label %gc.sp.slow.29, label %gc.sp.cont.30, !prof !10

while.body.27:
  %r66 = load i64, ptr %r37, !tbaa !22
  %r67 = add i64 %r66, 1
  store i64 %r67, ptr %r37, !tbaa !22
  %r68 = load i64, ptr %r8, !tbaa !22
  %r69 = add i64 %r68, 1
  store i64 %r69, ptr %r8, !tbaa !22
  br label %while.cond.26

while.end.28:
  br label %if.cont.38

gc.sp.slow.29:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.30

gc.sp.cont.30:
  %r53 = load i64, ptr %r8, !tbaa !22
  %r54 = icmp slt i64 %r53, %r4
  br i1 %r54, label %and.rhs.31, label %and.end.32

and.rhs.31:
  %r55 = load i64, ptr %r8, !tbaa !22
  %r56 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r57 = icmp uge i64 %r55, %r56
  br i1 %r57, label %str.oob_trap.33, label %str.ok.34, !prof !10

and.end.32:
  %r65 = phi i1 [ false, %gc.sp.cont.30 ], [ %r64, %and.end.36 ]
  br i1 %r65, label %while.body.27, label %while.end.28

str.oob_trap.33:
  call void @sdr_bounds_fail64(i64 %r55, i64 %r56)
  unreachable

str.ok.34:
  %r58 = add i64 %r55, 8
  %r59 = getelementptr i8, ptr %r3, i64 %r58
  %r60 = load i8, ptr %r59, !tbaa !6
  %r61 = zext i8 %r60 to i64
  %r62 = icmp sge i64 %r61, 48
  br i1 %r62, label %and.rhs.35, label %and.end.36

and.rhs.35:
  %r63 = icmp sle i64 %r61, 57
  br label %and.end.36

and.end.36:
  %r64 = phi i1 [ false, %str.ok.34 ], [ %r63, %and.rhs.35 ]
  br label %and.end.32

if.cont.38:
  %r70 = phi i1 [ true, %while.end.28 ], [ false, %and.end.22 ]
  %r71 = load i64, ptr %r8, !tbaa !22
  %r72 = icmp slt i64 %r71, %r4
  br i1 %r72, label %and.rhs.39, label %and.end.40

and.rhs.39:
  %r73 = load i64, ptr %r8, !tbaa !22
  %r74 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r75 = icmp uge i64 %r73, %r74
  br i1 %r75, label %str.oob_trap.41, label %str.ok.42, !prof !10

and.end.40:
  %r90 = phi i1 [ false, %if.cont.38 ], [ %r89, %or.end.44 ]
  br i1 %r90, label %if.then.47, label %if.cont.71

str.oob_trap.41:
  call void @sdr_bounds_fail64(i64 %r73, i64 %r74)
  unreachable

str.ok.42:
  %r76 = add i64 %r73, 8
  %r77 = getelementptr i8, ptr %r3, i64 %r76
  %r78 = load i8, ptr %r77, !tbaa !6
  %r79 = zext i8 %r78 to i64
  %r80 = icmp eq i64 %r79, 101
  br i1 %r80, label %or.end.44, label %or.rhs.43

or.rhs.43:
  %r81 = load i64, ptr %r8, !tbaa !22
  %r82 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r83 = icmp uge i64 %r81, %r82
  br i1 %r83, label %str.oob_trap.45, label %str.ok.46, !prof !10

or.end.44:
  %r89 = phi i1 [ true, %str.ok.42 ], [ %r88, %str.ok.46 ]
  br label %and.end.40

str.oob_trap.45:
  call void @sdr_bounds_fail64(i64 %r81, i64 %r82)
  unreachable

str.ok.46:
  %r84 = add i64 %r81, 8
  %r85 = getelementptr i8, ptr %r3, i64 %r84
  %r86 = load i8, ptr %r85, !tbaa !6
  %r87 = zext i8 %r86 to i64
  %r88 = icmp eq i64 %r87, 69
  br label %or.end.44

if.then.47:
  %r91 = load i64, ptr %r8, !tbaa !22
  %r92 = add i64 %r91, 1
  store i64 %r92, ptr %r8, !tbaa !22
  %r93 = load i64, ptr %r8, !tbaa !22
  %r94 = icmp slt i64 %r93, %r4
  br i1 %r94, label %and.rhs.48, label %and.end.49

and.rhs.48:
  %r95 = load i64, ptr %r8, !tbaa !22
  %r96 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r97 = icmp uge i64 %r95, %r96
  br i1 %r97, label %str.oob_trap.50, label %str.ok.51, !prof !10

and.end.49:
  %r112 = phi i1 [ false, %if.then.47 ], [ %r111, %or.end.53 ]
  br i1 %r112, label %if.then.56, label %if.cont.58

str.oob_trap.50:
  call void @sdr_bounds_fail64(i64 %r95, i64 %r96)
  unreachable

str.ok.51:
  %r98 = add i64 %r95, 8
  %r99 = getelementptr i8, ptr %r3, i64 %r98
  %r100 = load i8, ptr %r99, !tbaa !6
  %r101 = zext i8 %r100 to i64
  %r102 = icmp eq i64 %r101, 45
  br i1 %r102, label %or.end.53, label %or.rhs.52

or.rhs.52:
  %r103 = load i64, ptr %r8, !tbaa !22
  %r104 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r105 = icmp uge i64 %r103, %r104
  br i1 %r105, label %str.oob_trap.54, label %str.ok.55, !prof !10

or.end.53:
  %r111 = phi i1 [ true, %str.ok.51 ], [ %r110, %str.ok.55 ]
  br label %and.end.49

str.oob_trap.54:
  call void @sdr_bounds_fail64(i64 %r103, i64 %r104)
  unreachable

str.ok.55:
  %r106 = add i64 %r103, 8
  %r107 = getelementptr i8, ptr %r3, i64 %r106
  %r108 = load i8, ptr %r107, !tbaa !6
  %r109 = zext i8 %r108 to i64
  %r110 = icmp eq i64 %r109, 43
  br label %or.end.53

if.then.56:
  %r113 = load i64, ptr %r8, !tbaa !22
  %r114 = add i64 %r113, 1
  store i64 %r114, ptr %r8, !tbaa !22
  br label %if.cont.58

if.cont.58:
  %r115 = phi i8 [ 0, %if.then.56 ], [ 0, %and.end.49 ]
  store i64 0, ptr %r116, !tbaa !22
  br label %while.cond.59

while.cond.59:
  %r117 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r118 = icmp ne i32 %r117, 0
  br i1 %r118, label %gc.sp.slow.62, label %gc.sp.cont.63, !prof !10

while.body.60:
  %r132 = load i64, ptr %r116, !tbaa !22
  %r133 = add i64 %r132, 1
  store i64 %r133, ptr %r116, !tbaa !22
  %r134 = load i64, ptr %r8, !tbaa !22
  %r135 = add i64 %r134, 1
  store i64 %r135, ptr %r8, !tbaa !22
  br label %while.cond.59

while.end.61:
  %r136 = load i64, ptr %r116, !tbaa !22
  %r137 = icmp sgt i64 %r136, 0
  br label %if.cont.71

gc.sp.slow.62:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.63

gc.sp.cont.63:
  %r119 = load i64, ptr %r8, !tbaa !22
  %r120 = icmp slt i64 %r119, %r4
  br i1 %r120, label %and.rhs.64, label %and.end.65

and.rhs.64:
  %r121 = load i64, ptr %r8, !tbaa !22
  %r122 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r123 = icmp uge i64 %r121, %r122
  br i1 %r123, label %str.oob_trap.66, label %str.ok.67, !prof !10

and.end.65:
  %r131 = phi i1 [ false, %gc.sp.cont.63 ], [ %r130, %and.end.69 ]
  br i1 %r131, label %while.body.60, label %while.end.61

str.oob_trap.66:
  call void @sdr_bounds_fail64(i64 %r121, i64 %r122)
  unreachable

str.ok.67:
  %r124 = add i64 %r121, 8
  %r125 = getelementptr i8, ptr %r3, i64 %r124
  %r126 = load i8, ptr %r125, !tbaa !6
  %r127 = zext i8 %r126 to i64
  %r128 = icmp sge i64 %r127, 48
  br i1 %r128, label %and.rhs.68, label %and.end.69

and.rhs.68:
  %r129 = icmp sle i64 %r127, 57
  br label %and.end.69

and.end.69:
  %r130 = phi i1 [ false, %str.ok.67 ], [ %r129, %and.rhs.68 ]
  br label %and.end.65

if.cont.71:
  %r138 = phi i1 [ %r137, %while.end.61 ], [ true, %and.end.40 ]
  %r139 = load i64, ptr %r8, !tbaa !22
  %r140 = icmp eq i64 %r139, %r4
  br i1 %r140, label %and.rhs.72, label %and.end.73

and.rhs.72:
  %r141 = load i64, ptr %r17, !tbaa !22
  %r142 = icmp sgt i64 %r141, 0
  br i1 %r142, label %or.end.75, label %or.rhs.74

and.end.73:
  %r147 = phi i1 [ false, %if.cont.71 ], [ %r146, %or.end.75 ]
  br i1 %r147, label %and.rhs.78, label %and.end.79

or.rhs.74:
  br i1 %r70, label %and.rhs.76, label %and.end.77

or.end.75:
  %r146 = phi i1 [ true, %and.rhs.72 ], [ %r145, %and.end.77 ]
  br label %and.end.73

and.rhs.76:
  %r143 = load i64, ptr %r37, !tbaa !22
  %r144 = icmp sgt i64 %r143, 0
  br label %and.end.77

and.end.77:
  %r145 = phi i1 [ false, %or.rhs.74 ], [ %r144, %and.rhs.76 ]
  br label %or.end.75

and.rhs.78:
  %r148 = xor i1 %r70, true
  br i1 %r148, label %or.end.81, label %or.rhs.80

and.end.79:
  %r155 = phi i1 [ false, %and.end.73 ], [ %r154, %or.end.83 ]
  br i1 %r155, label %and.rhs.84, label %and.end.85

or.rhs.80:
  %r149 = load i64, ptr %r37, !tbaa !22
  %r150 = icmp sgt i64 %r149, 0
  br label %or.end.81

or.end.81:
  %r151 = phi i1 [ true, %and.rhs.78 ], [ %r150, %or.rhs.80 ]
  br i1 %r151, label %or.end.83, label %or.rhs.82

or.rhs.82:
  %r152 = load i64, ptr %r17, !tbaa !22
  %r153 = icmp sgt i64 %r152, 0
  br label %or.end.83

or.end.83:
  %r154 = phi i1 [ true, %or.end.81 ], [ %r153, %or.rhs.82 ]
  br label %and.end.79

and.rhs.84:
  br label %and.end.85

and.end.85:
  %r156 = phi i1 [ false, %and.end.79 ], [ %r138, %and.rhs.84 ]
  br i1 %r156, label %if.then.86, label %if.else.87

if.then.86:
  %r157 = getelementptr i8, ptr %r3, i64 8
  %r158 = call double @strtod(ptr %r157, ptr null)
  %r159 = insertvalue { i32, double, ptr } zeroinitializer, double %r158, 1
  br label %if.cont.88

if.else.87:
  %r160 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r161 = add i64 %r160, 15
  %r162 = add i64 %r161, 9
  %r163 = call ptr @gc_alloc_atomic_uninit(i64 %r162)
  store i64 %r161, ptr %r163, !invariant.group !0, !tbaa !4
  %r164 = getelementptr i8, ptr %r163, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r164, ptr getelementptr inbounds (i8, ptr @.str.22, i64 8), i64 15, i1 false)
  %r165 = getelementptr i8, ptr %r163, i64 23
  %r166 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r165, ptr %r166, i64 %r160, i1 false)
  %r167 = getelementptr i8, ptr %r165, i64 %r160
  store i8 0, ptr %r167, !tbaa !6
  %r168 = insertvalue { i32, double, ptr } zeroinitializer, i32 1, 0
  %r169 = insertvalue { i32, double, ptr } %r168, ptr %r163, 2
  br label %if.cont.88

if.cont.88:
  %r170 = phi { i32, double, ptr } [ %r159, %if.then.86 ], [ %r169, %if.else.87 ]
  br label %if.cont.89

if.cont.89:
  %r171 = phi { i32, double, ptr } [ %r7, %if.then.3 ], [ %r170, %if.cont.88 ]
  ret { i32, double, ptr } %r171
}

define internal fastcc noundef { i32, i64, ptr } @std.str.parseInt(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0) nounwind {
entry:
  %r27 = alloca i64, align 8
  %r28 = alloca i64, align 8
  %r29 = alloca i1, align 8
  %r30 = alloca i1, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = call fastcc ptr @std.str.strTrim(ptr %arg0)
  %r4 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r5 = icmp eq i64 %r4, 0
  br i1 %r5, label %if.then.3, label %if.else.4

if.then.3:
  %r6 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r7 = insertvalue { i32, i64, ptr } %r6, ptr @.str.23, 2
  br label %if.cont.57

if.else.4:
  %r8 = add i64 0, 8
  %r9 = getelementptr i8, ptr %r3, i64 %r8
  %r10 = load i8, ptr %r9, !tbaa !6
  %r11 = zext i8 %r10 to i64
  %r12 = icmp eq i64 %r11, 45
  br i1 %r12, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r13 = icmp eq i64 %r11, 43
  br label %or.end.6

or.end.6:
  %r14 = phi i1 [ true, %if.else.4 ], [ %r13, %or.rhs.5 ]
  %r15 = select i1 %r14, i64 1, i64 0
  %r16 = icmp sge i64 %r15, %r4
  br i1 %r16, label %if.then.9, label %if.else.10

if.then.9:
  %r17 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r18 = add i64 %r17, 17
  %r19 = add i64 %r18, 9
  %r20 = call ptr @gc_alloc_atomic_uninit(i64 %r19)
  store i64 %r18, ptr %r20, !invariant.group !0, !tbaa !4
  %r21 = getelementptr i8, ptr %r20, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r21, ptr getelementptr inbounds (i8, ptr @.str.24, i64 8), i64 17, i1 false)
  %r22 = getelementptr i8, ptr %r20, i64 25
  %r23 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r22, ptr %r23, i64 %r17, i1 false)
  %r24 = getelementptr i8, ptr %r22, i64 %r17
  store i8 0, ptr %r24, !tbaa !6
  %r25 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r26 = insertvalue { i32, i64, ptr } %r25, ptr %r20, 2
  br label %if.cont.56

if.else.10:
  store i64 0, ptr %r27, !tbaa !22
  store i64 %r15, ptr %r28, !tbaa !22
  store i1 false, ptr %r29, !tbaa !22
  store i1 false, ptr %r30, !tbaa !22
  %r31 = icmp eq i64 10, 0
  br i1 %r31, label %div.zero.11, label %div.nonzero.12, !prof !10

div.zero.11:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.12:
  %r32 = icmp eq i64 9223372036854775807, -9223372036854775808
  %r33 = icmp eq i64 10, -1
  %r34 = and i1 %r32, %r33
  br i1 %r34, label %div.ov.13, label %div.normal.14, !prof !10

div.ov.13:
  br label %div.done.15

div.normal.14:
  %r35 = sdiv i64 9223372036854775807, 10
  br label %div.done.15

div.done.15:
  %r36 = phi i64 [ -9223372036854775808, %div.ov.13 ], [ %r35, %div.normal.14 ]
  %r37 = sub i64 0, %r36
  br label %while.cond.16

while.cond.16:
  %r38 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r39 = icmp ne i32 %r38, 0
  br i1 %r39, label %gc.sp.slow.19, label %gc.sp.cont.20, !prof !10

while.body.17:
  %r45 = load i64, ptr %r28, !tbaa !22
  %r46 = load i64, ptr %r3, !invariant.group !0, !tbaa !4, !range !9
  %r47 = icmp uge i64 %r45, %r46
  br i1 %r47, label %str.oob_trap.23, label %str.ok.24, !prof !10

while.end.18:
  %r81 = load i1, ptr %r29, !tbaa !22
  br i1 %r81, label %if.then.50, label %if.else.51

gc.sp.slow.19:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.20

gc.sp.cont.20:
  %r40 = load i64, ptr %r28, !tbaa !22
  %r41 = icmp slt i64 %r40, %r4
  br i1 %r41, label %and.rhs.21, label %and.end.22

and.rhs.21:
  %r42 = load i1, ptr %r29, !tbaa !22
  %r43 = xor i1 %r42, true
  br label %and.end.22

and.end.22:
  %r44 = phi i1 [ false, %gc.sp.cont.20 ], [ %r43, %and.rhs.21 ]
  br i1 %r44, label %while.body.17, label %while.end.18

str.oob_trap.23:
  call void @sdr_bounds_fail64(i64 %r45, i64 %r46)
  unreachable

str.ok.24:
  %r48 = add i64 %r45, 8
  %r49 = getelementptr i8, ptr %r3, i64 %r48
  %r50 = load i8, ptr %r49, !tbaa !6
  %r51 = zext i8 %r50 to i64
  %r52 = icmp sge i64 %r51, 48
  br i1 %r52, label %and.rhs.25, label %and.end.26

and.rhs.25:
  %r53 = icmp sle i64 %r51, 57
  br label %and.end.26

and.end.26:
  %r54 = phi i1 [ false, %str.ok.24 ], [ %r53, %and.rhs.25 ]
  %r55 = xor i1 %r54, true
  br i1 %r55, label %if.then.27, label %if.else.28

if.then.27:
  store i1 true, ptr %r29, !tbaa !22
  br label %if.cont.49

if.else.28:
  %r56 = load i1, ptr %r30, !tbaa !22
  %r57 = xor i1 %r56, true
  br i1 %r57, label %if.then.29, label %if.cont.48

if.then.29:
  %r58 = sub i64 %r51, 48
  %r59 = load i64, ptr %r27, !tbaa !22
  br i1 %r12, label %if.then.30, label %if.else.38

if.then.30:
  %r60 = icmp slt i64 %r59, %r37
  br i1 %r60, label %or.end.32, label %or.rhs.31

or.rhs.31:
  %r61 = icmp eq i64 %r59, %r37
  br i1 %r61, label %and.rhs.33, label %and.end.34

or.end.32:
  %r64 = phi i1 [ true, %if.then.30 ], [ %r63, %and.end.34 ]
  br i1 %r64, label %if.then.35, label %if.else.36

and.rhs.33:
  %r62 = icmp sgt i64 %r58, 8
  br label %and.end.34

and.end.34:
  %r63 = phi i1 [ false, %or.rhs.31 ], [ %r62, %and.rhs.33 ]
  br label %or.end.32

if.then.35:
  store i1 true, ptr %r30, !tbaa !22
  br label %if.cont.37

if.else.36:
  %r65 = mul i64 %r59, 10
  %r66 = sub i64 %r65, %r58
  store i64 %r66, ptr %r27, !tbaa !22
  br label %if.cont.37

if.cont.37:
  %r67 = phi i8 [ 0, %if.then.35 ], [ 0, %if.else.36 ]
  br label %if.cont.46

if.else.38:
  %r68 = icmp sgt i64 %r59, %r36
  br i1 %r68, label %or.end.40, label %or.rhs.39

or.rhs.39:
  %r69 = icmp eq i64 %r59, %r36
  br i1 %r69, label %and.rhs.41, label %and.end.42

or.end.40:
  %r72 = phi i1 [ true, %if.else.38 ], [ %r71, %and.end.42 ]
  br i1 %r72, label %if.then.43, label %if.else.44

and.rhs.41:
  %r70 = icmp sgt i64 %r58, 7
  br label %and.end.42

and.end.42:
  %r71 = phi i1 [ false, %or.rhs.39 ], [ %r70, %and.rhs.41 ]
  br label %or.end.40

if.then.43:
  store i1 true, ptr %r30, !tbaa !22
  br label %if.cont.45

if.else.44:
  %r73 = mul i64 %r59, 10
  %r74 = add i64 %r73, %r58
  store i64 %r74, ptr %r27, !tbaa !22
  br label %if.cont.45

if.cont.45:
  %r75 = phi i8 [ 0, %if.then.43 ], [ 0, %if.else.44 ]
  br label %if.cont.46

if.cont.46:
  %r76 = phi i8 [ %r67, %if.cont.37 ], [ %r75, %if.cont.45 ]
  br label %if.cont.48

if.cont.48:
  %r77 = phi i8 [ %r76, %if.cont.46 ], [ 0, %if.else.28 ]
  %r78 = load i64, ptr %r28, !tbaa !22
  %r79 = add i64 %r78, 1
  store i64 %r79, ptr %r28, !tbaa !22
  br label %if.cont.49

if.cont.49:
  %r80 = phi i8 [ 0, %if.then.27 ], [ 0, %if.cont.48 ]
  br label %while.cond.16

if.then.50:
  %r82 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r83 = add i64 %r82, 17
  %r84 = add i64 %r83, 9
  %r85 = call ptr @gc_alloc_atomic_uninit(i64 %r84)
  store i64 %r83, ptr %r85, !invariant.group !0, !tbaa !4
  %r86 = getelementptr i8, ptr %r85, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r86, ptr getelementptr inbounds (i8, ptr @.str.24, i64 8), i64 17, i1 false)
  %r87 = getelementptr i8, ptr %r85, i64 25
  %r88 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r87, ptr %r88, i64 %r82, i1 false)
  %r89 = getelementptr i8, ptr %r87, i64 %r82
  store i8 0, ptr %r89, !tbaa !6
  %r90 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r91 = insertvalue { i32, i64, ptr } %r90, ptr %r85, 2
  br label %if.cont.55

if.else.51:
  %r92 = load i1, ptr %r30, !tbaa !22
  br i1 %r92, label %if.then.52, label %if.else.53

if.then.52:
  %r93 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r94 = add i64 %r93, 18
  %r95 = add i64 %r94, 9
  %r96 = call ptr @gc_alloc_atomic_uninit(i64 %r95)
  store i64 %r94, ptr %r96, !invariant.group !0, !tbaa !4
  %r97 = getelementptr i8, ptr %r96, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r97, ptr getelementptr inbounds (i8, ptr @.str.25, i64 8), i64 18, i1 false)
  %r98 = getelementptr i8, ptr %r96, i64 26
  %r99 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r98, ptr %r99, i64 %r93, i1 false)
  %r100 = getelementptr i8, ptr %r98, i64 %r93
  store i8 0, ptr %r100, !tbaa !6
  %r101 = insertvalue { i32, i64, ptr } zeroinitializer, i32 1, 0
  %r102 = insertvalue { i32, i64, ptr } %r101, ptr %r96, 2
  br label %if.cont.54

if.else.53:
  %r103 = load i64, ptr %r27, !tbaa !22
  %r104 = insertvalue { i32, i64, ptr } zeroinitializer, i64 %r103, 1
  br label %if.cont.54

if.cont.54:
  %r105 = phi { i32, i64, ptr } [ %r102, %if.then.52 ], [ %r104, %if.else.53 ]
  br label %if.cont.55

if.cont.55:
  %r106 = phi { i32, i64, ptr } [ %r91, %if.then.50 ], [ %r105, %if.cont.54 ]
  br label %if.cont.56

if.cont.56:
  %r107 = phi { i32, i64, ptr } [ %r26, %if.then.9 ], [ %r106, %if.cont.55 ]
  br label %if.cont.57

if.cont.57:
  %r108 = phi { i32, i64, ptr } [ %r7, %if.then.3 ], [ %r107, %if.cont.56 ]
  ret { i32, i64, ptr } %r108
}

define internal fastcc noundef { i32, i32, ptr } @std.str.parseInt32(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = call fastcc { i32, i64, ptr } @std.str.parseInt(ptr %arg0)
  %r4 = extractvalue { i32, i64, ptr } %r3, 0
  switch i32 %r4, label %sw.arm.4 [ i32 1, label %sw.arm.3 ]

sw.arm.3:
  %r5 = extractvalue { i32, i64, ptr } %r3, 2
  %r6 = insertvalue { i32, i32, ptr } zeroinitializer, i32 1, 0
  %r7 = insertvalue { i32, i32, ptr } %r6, ptr %r5, 2
  br label %sw.cont.10

sw.arm.4:
  %r8 = extractvalue { i32, i64, ptr } %r3, 1
  %r9 = icmp slt i64 %r8, -2147483648
  br i1 %r9, label %or.end.6, label %or.rhs.5

or.rhs.5:
  %r10 = icmp sgt i64 %r8, 2147483647
  br label %or.end.6

or.end.6:
  %r11 = phi i1 [ true, %sw.arm.4 ], [ %r10, %or.rhs.5 ]
  br i1 %r11, label %if.then.7, label %if.else.8

if.then.7:
  %r12 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r13 = add i64 %r12, 18
  %r14 = add i64 %r13, 9
  %r15 = call ptr @gc_alloc_atomic_uninit(i64 %r14)
  store i64 %r13, ptr %r15, !invariant.group !0, !tbaa !4
  %r16 = getelementptr i8, ptr %r15, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r16, ptr getelementptr inbounds (i8, ptr @.str.25, i64 8), i64 18, i1 false)
  %r17 = getelementptr i8, ptr %r15, i64 26
  %r18 = getelementptr i8, ptr %arg0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r17, ptr %r18, i64 %r12, i1 false)
  %r19 = getelementptr i8, ptr %r17, i64 %r12
  store i8 0, ptr %r19, !tbaa !6
  %r20 = insertvalue { i32, i32, ptr } zeroinitializer, i32 1, 0
  %r21 = insertvalue { i32, i32, ptr } %r20, ptr %r15, 2
  br label %if.cont.9

if.else.8:
  %r22 = trunc i64 %r8 to i32
  %r23 = insertvalue { i32, i32, ptr } zeroinitializer, i32 %r22, 1
  br label %if.cont.9

if.cont.9:
  %r24 = phi { i32, i32, ptr } [ %r21, %if.then.7 ], [ %r23, %if.else.8 ]
  br label %sw.cont.10

sw.cont.10:
  %r25 = phi { i32, i32, ptr } [ %r7, %sw.arm.3 ], [ %r24, %if.cont.9 ]
  ret { i32, i32, ptr } %r25
}

define internal fastcc noundef { i32, i64, ptr } @std.str.parseInt64(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0) nounwind {
entry:
  %r1 = tail call fastcc { i32, i64, ptr } @std.str.parseInt(ptr %arg0)
  ret { i32, i64, ptr } %r1
}

define internal fastcc noundef i1 @std.str.strContains(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg1) nounwind {
entry:
  %r5 = alloca i64, align 8
  %r6 = alloca i1, align 8
  %r16 = alloca i64, align 8
  %r17 = alloca i1, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = load i64, ptr %arg1, !invariant.group !0, !tbaa !4, !range !9
  %r3 = icmp eq i64 %r2, 0
  br i1 %r3, label %if.cont.28, label %if.else.2

if.else.2:
  %r4 = icmp sgt i64 %r2, %r1
  br i1 %r4, label %if.cont.27, label %if.else.4

if.else.4:
  store i64 0, ptr %r5, !tbaa !22
  store i1 false, ptr %r6, !tbaa !22
  %r7 = sub i64 %r1, %r2
  br label %while.cond.5

while.cond.5:
  %r8 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r9 = icmp ne i32 %r8, 0
  br i1 %r9, label %gc.sp.slow.8, label %gc.sp.cont.9, !prof !10

while.body.6:
  %r15 = load i64, ptr %r5, !tbaa !22
  store i64 0, ptr %r16, !tbaa !22
  store i1 true, ptr %r17, !tbaa !22
  br label %while.cond.12

while.end.7:
  %r44 = load i1, ptr %r6, !tbaa !22
  br label %if.cont.27

gc.sp.slow.8:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.9

gc.sp.cont.9:
  %r10 = load i64, ptr %r5, !tbaa !22
  %r11 = icmp sle i64 %r10, %r7
  br i1 %r11, label %and.rhs.10, label %and.end.11

and.rhs.10:
  %r12 = load i1, ptr %r6, !tbaa !22
  %r13 = xor i1 %r12, true
  br label %and.end.11

and.end.11:
  %r14 = phi i1 [ false, %gc.sp.cont.9 ], [ %r13, %and.rhs.10 ]
  br i1 %r14, label %while.body.6, label %while.end.7

while.cond.12:
  %r18 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r19 = icmp ne i32 %r18, 0
  br i1 %r19, label %gc.sp.slow.15, label %gc.sp.cont.16, !prof !10

while.body.13:
  %r24 = load i64, ptr %r16, !tbaa !22
  %r25 = add i64 %r15, %r24
  %r26 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r27 = icmp uge i64 %r25, %r26
  br i1 %r27, label %str.oob_trap.19, label %str.ok.20, !prof !10

while.end.14:
  %r41 = load i1, ptr %r17, !tbaa !22
  br i1 %r41, label %if.then.24, label %if.else.25

gc.sp.slow.15:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.16

gc.sp.cont.16:
  %r20 = load i64, ptr %r16, !tbaa !22
  %r21 = icmp slt i64 %r20, %r2
  br i1 %r21, label %and.rhs.17, label %and.end.18

and.rhs.17:
  %r22 = load i1, ptr %r17, !tbaa !22
  br label %and.end.18

and.end.18:
  %r23 = phi i1 [ false, %gc.sp.cont.16 ], [ %r22, %and.rhs.17 ]
  br i1 %r23, label %while.body.13, label %while.end.14

str.oob_trap.19:
  call void @sdr_bounds_fail64(i64 %r25, i64 %r26)
  unreachable

str.ok.20:
  %r28 = add i64 %r25, 8
  %r29 = getelementptr i8, ptr %arg0, i64 %r28
  %r30 = load i8, ptr %r29, !tbaa !6
  %r31 = zext i8 %r30 to i64
  %r32 = load i64, ptr %r16, !tbaa !22
  %r33 = add i64 %r32, 8
  %r34 = getelementptr i8, ptr %arg1, i64 %r33
  %r35 = load i8, ptr %r34, !tbaa !6
  %r36 = zext i8 %r35 to i64
  %r37 = icmp ne i64 %r31, %r36
  br i1 %r37, label %if.then.21, label %if.cont.23

if.then.21:
  store i1 false, ptr %r17, !tbaa !22
  br label %if.cont.23

if.cont.23:
  %r38 = phi i8 [ 0, %if.then.21 ], [ 0, %str.ok.20 ]
  %r39 = load i64, ptr %r16, !tbaa !22
  %r40 = add i64 %r39, 1
  store i64 %r40, ptr %r16, !tbaa !22
  br label %while.cond.12

if.then.24:
  store i1 true, ptr %r6, !tbaa !22
  br label %if.cont.26

if.else.25:
  %r42 = add i64 %r15, 1
  store i64 %r42, ptr %r5, !tbaa !22
  br label %if.cont.26

if.cont.26:
  %r43 = phi i8 [ 0, %if.then.24 ], [ 0, %if.else.25 ]
  br label %while.cond.5

if.cont.27:
  %r45 = phi i1 [ false, %if.else.2 ], [ %r44, %while.end.7 ]
  br label %if.cont.28

if.cont.28:
  %r46 = phi i1 [ true, %entry ], [ %r45, %if.cont.27 ]
  ret i1 %r46
}

define internal fastcc noundef i1 @std.str.strEndsWith(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg1) nounwind {
entry:
  %r5 = alloca i64, align 8
  %r6 = alloca i1, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = load i64, ptr %arg1, !invariant.group !0, !tbaa !4, !range !9
  %r3 = icmp sgt i64 %r2, %r1
  br i1 %r3, label %if.cont.15, label %if.else.2

if.else.2:
  %r4 = sub i64 %r1, %r2
  store i64 0, ptr %r5, !tbaa !22
  store i1 true, ptr %r6, !tbaa !22
  br label %while.cond.3

while.cond.3:
  %r7 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r8 = icmp ne i32 %r7, 0
  br i1 %r8, label %gc.sp.slow.6, label %gc.sp.cont.7, !prof !10

while.body.4:
  %r13 = load i64, ptr %r5, !tbaa !22
  %r14 = add i64 %r4, %r13
  %r15 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r16 = icmp uge i64 %r14, %r15
  br i1 %r16, label %str.oob_trap.10, label %str.ok.11, !prof !10

while.end.5:
  %r28 = load i1, ptr %r6, !tbaa !22
  br label %if.cont.15

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r9 = load i64, ptr %r5, !tbaa !22
  %r10 = icmp slt i64 %r9, %r2
  br i1 %r10, label %and.rhs.8, label %and.end.9

and.rhs.8:
  %r11 = load i1, ptr %r6, !tbaa !22
  br label %and.end.9

and.end.9:
  %r12 = phi i1 [ false, %gc.sp.cont.7 ], [ %r11, %and.rhs.8 ]
  br i1 %r12, label %while.body.4, label %while.end.5

str.oob_trap.10:
  call void @sdr_bounds_fail64(i64 %r14, i64 %r15)
  unreachable

str.ok.11:
  %r17 = add i64 %r14, 8
  %r18 = getelementptr i8, ptr %arg0, i64 %r17
  %r19 = load i8, ptr %r18, !tbaa !6
  %r20 = zext i8 %r19 to i64
  %r21 = add i64 %r13, 8
  %r22 = getelementptr i8, ptr %arg1, i64 %r21
  %r23 = load i8, ptr %r22, !tbaa !6
  %r24 = zext i8 %r23 to i64
  %r25 = icmp ne i64 %r20, %r24
  br i1 %r25, label %if.then.12, label %if.cont.14

if.then.12:
  store i1 false, ptr %r6, !tbaa !22
  br label %if.cont.14

if.cont.14:
  %r26 = phi i8 [ 0, %if.then.12 ], [ 0, %str.ok.11 ]
  %r27 = add i64 %r13, 1
  store i64 %r27, ptr %r5, !tbaa !22
  br label %while.cond.3

if.cont.15:
  %r29 = phi i1 [ false, %entry ], [ %r28, %while.end.5 ]
  ret i1 %r29
}

define internal fastcc noundef i64 @std.str.strHash(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0) nounwind {
entry:
  %r2 = alloca i64, align 8
  %r3 = alloca i64, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  store i64 5381, ptr %r2, !tbaa !22
  store i64 0, ptr %r3, !tbaa !22
  br label %while.cond.1

while.cond.1:
  %r4 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r5 = icmp ne i32 %r4, 0
  br i1 %r5, label %gc.sp.slow.4, label %gc.sp.cont.5, !prof !10

while.body.2:
  %r8 = load i64, ptr %r3, !tbaa !22
  %r9 = load i64, ptr %r2, !tbaa !22
  %r10 = mul i64 %r9, 33
  %r11 = add i64 %r8, 8
  %r12 = getelementptr i8, ptr %arg0, i64 %r11
  %r13 = load i8, ptr %r12, !tbaa !6
  %r14 = zext i8 %r13 to i64
  %r15 = xor i64 %r10, %r14
  %r16 = and i64 %r15, 2147483647
  store i64 %r16, ptr %r2, !tbaa !22
  %r17 = add i64 %r8, 1
  store i64 %r17, ptr %r3, !tbaa !22
  br label %while.cond.1

while.end.3:
  %r18 = load i64, ptr %r2, !tbaa !22
  %r19 = and i64 %r18, 2147483647
  ret i64 %r19

gc.sp.slow.4:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.5

gc.sp.cont.5:
  %r6 = load i64, ptr %r3, !tbaa !22
  %r7 = icmp slt i64 %r6, %r1
  br i1 %r7, label %while.body.2, label %while.end.3
}

define internal fastcc noundef { i32, i64 } @std.str.strIndexOfByte(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0, i64 noundef %arg1, i64 noundef %arg2) nounwind {
entry:
  %r6 = alloca i64, align 8
  %r7 = alloca i64, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = icmp slt i64 %arg2, 0
  br i1 %r2, label %if.cont.5, label %if.else.2

if.else.2:
  %r3 = icmp sgt i64 %arg2, %r1
  %r4 = select i1 %r3, i64 %r1, i64 %arg2
  br label %if.cont.5

if.cont.5:
  %r5 = phi i64 [ 0, %entry ], [ %r4, %if.else.2 ]
  store i64 %r5, ptr %r6, !tbaa !22
  store i64 -1, ptr %r7, !tbaa !22
  br label %while.cond.6

while.cond.6:
  %r8 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r9 = icmp ne i32 %r8, 0
  br i1 %r9, label %gc.sp.slow.9, label %gc.sp.cont.10, !prof !10

while.body.7:
  %r15 = load i64, ptr %r6, !tbaa !22
  %r16 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r17 = icmp uge i64 %r15, %r16
  br i1 %r17, label %str.oob_trap.13, label %str.ok.14, !prof !10

while.end.8:
  %r25 = load i64, ptr %r7, !tbaa !22
  %r26 = icmp sge i64 %r25, 0
  br i1 %r26, label %if.then.18, label %if.cont.20

gc.sp.slow.9:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.10

gc.sp.cont.10:
  %r10 = load i64, ptr %r6, !tbaa !22
  %r11 = icmp slt i64 %r10, %r1
  br i1 %r11, label %and.rhs.11, label %and.end.12

and.rhs.11:
  %r12 = load i64, ptr %r7, !tbaa !22
  %r13 = icmp slt i64 %r12, 0
  br label %and.end.12

and.end.12:
  %r14 = phi i1 [ false, %gc.sp.cont.10 ], [ %r13, %and.rhs.11 ]
  br i1 %r14, label %while.body.7, label %while.end.8

str.oob_trap.13:
  call void @sdr_bounds_fail64(i64 %r15, i64 %r16)
  unreachable

str.ok.14:
  %r18 = add i64 %r15, 8
  %r19 = getelementptr i8, ptr %arg0, i64 %r18
  %r20 = load i8, ptr %r19, !tbaa !6
  %r21 = zext i8 %r20 to i64
  %r22 = icmp eq i64 %r21, %arg1
  br i1 %r22, label %if.then.15, label %if.else.16

if.then.15:
  store i64 %r15, ptr %r7, !tbaa !22
  br label %if.cont.17

if.else.16:
  %r23 = add i64 %r15, 1
  store i64 %r23, ptr %r6, !tbaa !22
  br label %if.cont.17

if.cont.17:
  %r24 = phi i8 [ 0, %if.then.15 ], [ 0, %if.else.16 ]
  br label %while.cond.6

if.then.18:
  %r27 = load i64, ptr %r7, !tbaa !22
  %r28 = insertvalue { i32, i64 } zeroinitializer, i32 1, 0
  %r29 = insertvalue { i32, i64 } %r28, i64 %r27, 1
  br label %if.cont.20

if.cont.20:
  %r30 = phi { i32, i64 } [ %r29, %if.then.18 ], [ zeroinitializer, %while.end.8 ]
  ret { i32, i64 } %r30
}

define internal fastcc noundef i1 @std.str.strIsEmpty(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0) nounwind willreturn memory(read) {
entry:
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = icmp eq i64 %r1, 0
  ret i1 %r2
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.strJoin(ptr noundef readonly %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly %arg1) nounwind {
entry:
  %r1 = alloca %st.0
  %r13 = alloca { ptr, ptr, ptr }, align 8
  %r16 = alloca ptr, align 8
  store ptr null, ptr %r16, align 8
  %r17 = alloca i1, align 8
  %r18 = alloca i1, align 8
  %r2 = getelementptr inbounds { i64, ptr }, ptr %r1, i32 0, i32 1
  %r3 = getelementptr i8, ptr %r2, i64 -8
  store i64 0, ptr %r3
  %r4 = getelementptr inbounds %st.0, ptr %r1, i32 0, i32 1
  %r5 = getelementptr inbounds { i64, i64 }, ptr %r4, i32 0, i32 1
  %r6 = getelementptr i8, ptr %r5, i64 -8
  store i64 0, ptr %r6
  %r7 = getelementptr inbounds %st.0, ptr %r1, i32 0, i32 2
  %r8 = getelementptr inbounds { i64, i64 }, ptr %r7, i32 0, i32 1
  %r9 = getelementptr i8, ptr %r8, i64 -8
  store i64 0, ptr %r9
  %r10 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r11 = icmp ne i32 %r10, 0
  br i1 %r11, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r12 = call ptr @gc_alloc_atomic_uninit(i64 32)
  store ptr %r12, ptr %r2, !tbaa !19
  store i64 0, ptr %r5, !tbaa !22
  store i64 32, ptr %r8, !tbaa !22
  store ptr %r2, ptr %r13, !tbaa !15
  %r14 = getelementptr inbounds { ptr, ptr, ptr }, ptr %r13, i32 0, i32 1
  store ptr %r5, ptr %r14, !tbaa !15
  %r15 = getelementptr inbounds { ptr, ptr, ptr }, ptr %r13, i32 0, i32 2
  store ptr %r8, ptr %r15, !tbaa !15
  store ptr %arg0, ptr %r16, !tbaa !19
  store i1 true, ptr %r17, !tbaa !22
  store i1 true, ptr %r18, !tbaa !22
  br label %while.cond.3

while.cond.3:
  %r19 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r20 = icmp ne i32 %r19, 0
  br i1 %r20, label %gc.sp.slow.6, label %gc.sp.cont.7, !prof !10

while.body.4:
  %r22 = load ptr, ptr %r16, !tbaa !19
  %r23 = icmp eq ptr %r22, null
  br i1 %r23, label %br.null.8, label %br.some.9

while.end.5:
  %r31 = load ptr, ptr %r2, !tbaa !19
  %r32 = load i64, ptr %r5, !tbaa !22
  %r33 = add i64 %r32, 9
  %r34 = call ptr @gc_alloc_atomic_uninit(i64 %r33)
  store i64 %r32, ptr %r34, !invariant.group !0, !tbaa !4
  %r35 = getelementptr i8, ptr %r34, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %r35, ptr %r31, i64 %r32, i1 false)
  %r36 = getelementptr i8, ptr %r35, i64 %r32
  store i8 0, ptr %r36, !tbaa !6
  ret ptr %r34

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r21 = load i1, ptr %r18, !tbaa !22
  br i1 %r21, label %while.body.4, label %while.end.5

br.null.8:
  store i1 false, ptr %r18, !tbaa !22
  br label %br.cont.13

br.some.9:
  %r24 = load ptr, ptr %r22, !tbaa !17
  %r25 = getelementptr inbounds { ptr, ptr }, ptr %r22, i32 0, i32 1
  %r26 = load ptr, ptr %r25, !tbaa !17
  %r27 = load i1, ptr %r17, !tbaa !22
  %r28 = xor i1 %r27, true
  br i1 %r28, label %if.then.10, label %if.else.11

if.then.10:
  call fastcc void @"$gs$borrow$0$std.bytes.bytesPushStr"(ptr %r13, ptr %arg1)
  br label %if.cont.12

if.else.11:
  store i1 false, ptr %r17, !tbaa !22
  br label %if.cont.12

if.cont.12:
  %r29 = phi i8 [ 0, %if.then.10 ], [ 0, %if.else.11 ]
  call fastcc void @"$gs$borrow$0$std.bytes.bytesPushStr"(ptr %r13, ptr %r24)
  store ptr %r26, ptr %r16, !tbaa !19
  br label %br.cont.13

br.cont.13:
  %r30 = phi i8 [ 0, %br.null.8 ], [ 0, %if.cont.12 ]
  br label %while.cond.3
}

define internal fastcc noundef ptr @std.str.strSplitChar(ptr noundef dereferenceable_or_null(8) align 8 readonly %arg0, i8 noundef %arg1) nounwind {
entry:
  %r5 = alloca i64, align 8
  %r6 = alloca i64, align 8
  %r7 = alloca ptr, align 8
  store ptr null, ptr %r7, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = zext i8 %arg1 to i64
  %r4 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  store i64 0, ptr %r5, !tbaa !22
  store i64 0, ptr %r6, !tbaa !22
  store ptr null, ptr %r7, !tbaa !19
  br label %while.cond.3

while.cond.3:
  %r8 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r9 = icmp ne i32 %r8, 0
  br i1 %r9, label %gc.sp.slow.6, label %gc.sp.cont.7, !prof !10

while.body.4:
  %r12 = load i64, ptr %r6, !tbaa !22
  %r13 = add i64 %r12, 8
  %r14 = getelementptr i8, ptr %arg0, i64 %r13
  %r15 = load i8, ptr %r14, !tbaa !6
  %r16 = zext i8 %r15 to i64
  %r17 = icmp eq i64 %r16, %r3
  br i1 %r17, label %if.then.8, label %if.cont.12

while.end.5:
  %r38 = load i64, ptr %r5, !tbaa !22
  %r39 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r40 = icmp slt i64 %r38, 0
  %r41 = icmp slt i64 %r4, %r38
  %r42 = icmp sgt i64 %r4, %r39
  %r43 = or i1 %r40, %r41
  %r44 = or i1 %r43, %r42
  br i1 %r44, label %sl.oob.13, label %sl.ok.14, !prof !10

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r10 = load i64, ptr %r6, !tbaa !22
  %r11 = icmp slt i64 %r10, %r4
  br i1 %r11, label %while.body.4, label %while.end.5

if.then.8:
  %r18 = load i64, ptr %r5, !tbaa !22
  %r19 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r20 = icmp slt i64 %r18, 0
  %r21 = icmp slt i64 %r12, %r18
  %r22 = icmp sgt i64 %r12, %r19
  %r23 = or i1 %r20, %r21
  %r24 = or i1 %r23, %r22
  br i1 %r24, label %sl.oob.9, label %sl.ok.10, !prof !10

sl.oob.9:
  call void @sdr_bounds_fail64(i64 %r12, i64 %r19)
  unreachable

sl.ok.10:
  %r25 = sub i64 %r12, %r18
  %r26 = add i64 %r25, 9
  %r27 = call ptr @gc_alloc_atomic_uninit(i64 %r26)
  store i64 %r25, ptr %r27, !invariant.group !0, !tbaa !4
  %r28 = getelementptr i8, ptr %r27, i64 8
  %r29 = add i64 %r18, 8
  %r30 = getelementptr i8, ptr %arg0, i64 %r29
  call void @llvm.memcpy.p0.p0.i64(ptr %r28, ptr %r30, i64 %r25, i1 false)
  %r31 = getelementptr i8, ptr %r28, i64 %r25
  store i8 0, ptr %r31, !tbaa !6
  %r32 = load ptr, ptr %r7, !tbaa !19
  %r33 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r27, ptr %r33, !tbaa !17
  %r34 = getelementptr inbounds { ptr, ptr }, ptr %r33, i32 0, i32 1
  store ptr %r32, ptr %r34, !tbaa !17
  store ptr %r33, ptr %r7, !tbaa !19
  %r35 = add i64 %r12, 1
  store i64 %r35, ptr %r5, !tbaa !22
  br label %if.cont.12

if.cont.12:
  %r36 = phi i8 [ 0, %sl.ok.10 ], [ 0, %while.body.4 ]
  %r37 = add i64 %r12, 1
  store i64 %r37, ptr %r6, !tbaa !22
  br label %while.cond.3

sl.oob.13:
  call void @sdr_bounds_fail64(i64 %r4, i64 %r39)
  unreachable

sl.ok.14:
  %r45 = sub i64 %r4, %r38
  %r46 = add i64 %r45, 9
  %r47 = call ptr @gc_alloc_atomic_uninit(i64 %r46)
  store i64 %r45, ptr %r47, !invariant.group !0, !tbaa !4
  %r48 = getelementptr i8, ptr %r47, i64 8
  %r49 = add i64 %r38, 8
  %r50 = getelementptr i8, ptr %arg0, i64 %r49
  call void @llvm.memcpy.p0.p0.i64(ptr %r48, ptr %r50, i64 %r45, i1 false)
  %r51 = getelementptr i8, ptr %r48, i64 %r45
  store i8 0, ptr %r51, !tbaa !6
  %r52 = load ptr, ptr %r7, !tbaa !19
  %r53 = call ptr @__sdr_tlab_alloc_masked(i64 24, i64 50331668, i64 16, i64 3)
  store ptr %r47, ptr %r53, !tbaa !17
  %r54 = getelementptr inbounds { ptr, ptr }, ptr %r53, i32 0, i32 1
  store ptr %r52, ptr %r54, !tbaa !17
  %r55 = call fastcc ptr @std.list.revLoop_String(ptr %r53, ptr null)
  ret ptr %r55
}

define internal fastcc noundef i1 @std.str.strStartsWith(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg1) nounwind {
entry:
  %r4 = alloca i64, align 8
  %r5 = alloca i1, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r2 = load i64, ptr %arg1, !invariant.group !0, !tbaa !4, !range !9
  %r3 = icmp sgt i64 %r2, %r1
  br i1 %r3, label %if.cont.13, label %if.else.2

if.else.2:
  store i64 0, ptr %r4, !tbaa !22
  store i1 true, ptr %r5, !tbaa !22
  br label %while.cond.3

while.cond.3:
  %r6 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r7 = icmp ne i32 %r6, 0
  br i1 %r7, label %gc.sp.slow.6, label %gc.sp.cont.7, !prof !10

while.body.4:
  %r12 = load i64, ptr %r4, !tbaa !22
  %r13 = add i64 %r12, 8
  %r14 = getelementptr i8, ptr %arg0, i64 %r13
  %r15 = load i8, ptr %r14, !tbaa !6
  %r16 = zext i8 %r15 to i64
  %r17 = add i64 %r12, 8
  %r18 = getelementptr i8, ptr %arg1, i64 %r17
  %r19 = load i8, ptr %r18, !tbaa !6
  %r20 = zext i8 %r19 to i64
  %r21 = icmp ne i64 %r16, %r20
  br i1 %r21, label %if.then.10, label %if.cont.12

while.end.5:
  %r24 = load i1, ptr %r5, !tbaa !22
  br label %if.cont.13

gc.sp.slow.6:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.7

gc.sp.cont.7:
  %r8 = load i64, ptr %r4, !tbaa !22
  %r9 = icmp slt i64 %r8, %r2
  br i1 %r9, label %and.rhs.8, label %and.end.9

and.rhs.8:
  %r10 = load i1, ptr %r5, !tbaa !22
  br label %and.end.9

and.end.9:
  %r11 = phi i1 [ false, %gc.sp.cont.7 ], [ %r10, %and.rhs.8 ]
  br i1 %r11, label %while.body.4, label %while.end.5

if.then.10:
  store i1 false, ptr %r5, !tbaa !22
  br label %if.cont.12

if.cont.12:
  %r22 = phi i8 [ 0, %if.then.10 ], [ 0, %while.body.4 ]
  %r23 = add i64 %r12, 1
  store i64 %r23, ptr %r4, !tbaa !22
  br label %while.cond.3

if.cont.13:
  %r25 = phi i1 [ false, %entry ], [ %r24, %while.end.5 ]
  ret i1 %r25
}

define internal fastcc noundef dereferenceable_or_null(8) align 8 ptr @std.str.strTrim(ptr noundef dereferenceable_or_null(8) align 8 readonly nocapture %arg0) nounwind {
entry:
  %r2 = alloca i64, align 8
  %r22 = alloca i64, align 8
  %r1 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  store i64 0, ptr %r2, !tbaa !22
  br label %while.cond.1

while.cond.1:
  %r3 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r4 = icmp ne i32 %r3, 0
  br i1 %r4, label %gc.sp.slow.4, label %gc.sp.cont.5, !prof !10

while.body.2:
  %r20 = load i64, ptr %r2, !tbaa !22
  %r21 = add i64 %r20, 1
  store i64 %r21, ptr %r2, !tbaa !22
  br label %while.cond.1

while.end.3:
  store i64 %r1, ptr %r22, !tbaa !22
  br label %while.cond.14

gc.sp.slow.4:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.5

gc.sp.cont.5:
  %r5 = load i64, ptr %r2, !tbaa !22
  %r6 = icmp slt i64 %r5, %r1
  br i1 %r6, label %and.rhs.6, label %and.end.7

and.rhs.6:
  %r7 = load i64, ptr %r2, !tbaa !22
  %r8 = add i64 %r7, 8
  %r9 = getelementptr i8, ptr %arg0, i64 %r8
  %r10 = load i8, ptr %r9, !tbaa !6
  %r11 = zext i8 %r10 to i64
  %r12 = icmp eq i64 %r11, 32
  br i1 %r12, label %or.end.9, label %or.rhs.8

and.end.7:
  %r19 = phi i1 [ false, %gc.sp.cont.5 ], [ %r18, %or.end.13 ]
  br i1 %r19, label %while.body.2, label %while.end.3

or.rhs.8:
  %r13 = icmp eq i64 %r11, 9
  br label %or.end.9

or.end.9:
  %r14 = phi i1 [ true, %and.rhs.6 ], [ %r13, %or.rhs.8 ]
  br i1 %r14, label %or.end.11, label %or.rhs.10

or.rhs.10:
  %r15 = icmp eq i64 %r11, 10
  br label %or.end.11

or.end.11:
  %r16 = phi i1 [ true, %or.end.9 ], [ %r15, %or.rhs.10 ]
  br i1 %r16, label %or.end.13, label %or.rhs.12

or.rhs.12:
  %r17 = icmp eq i64 %r11, 13
  br label %or.end.13

or.end.13:
  %r18 = phi i1 [ true, %or.end.11 ], [ %r17, %or.rhs.12 ]
  br label %and.end.7

while.cond.14:
  %r23 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r24 = icmp ne i32 %r23, 0
  br i1 %r24, label %gc.sp.slow.17, label %gc.sp.cont.18, !prof !10

while.body.15:
  %r44 = load i64, ptr %r22, !tbaa !22
  %r45 = sub i64 %r44, 1
  store i64 %r45, ptr %r22, !tbaa !22
  br label %while.cond.14

while.end.16:
  %r46 = load i64, ptr %r2, !tbaa !22
  %r47 = load i64, ptr %r22, !tbaa !22
  %r48 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r49 = icmp slt i64 %r46, 0
  %r50 = icmp slt i64 %r47, %r46
  %r51 = icmp sgt i64 %r47, %r48
  %r52 = or i1 %r49, %r50
  %r53 = or i1 %r52, %r51
  br i1 %r53, label %sl.oob.29, label %sl.ok.30, !prof !10

gc.sp.slow.17:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.18

gc.sp.cont.18:
  %r25 = load i64, ptr %r22, !tbaa !22
  %r26 = load i64, ptr %r2, !tbaa !22
  %r27 = icmp sgt i64 %r25, %r26
  br i1 %r27, label %and.rhs.19, label %and.end.20

and.rhs.19:
  %r28 = load i64, ptr %r22, !tbaa !22
  %r29 = sub i64 %r28, 1
  %r30 = load i64, ptr %arg0, !invariant.group !0, !tbaa !4, !range !9
  %r31 = icmp uge i64 %r29, %r30
  br i1 %r31, label %str.oob_trap.21, label %str.ok.22, !prof !10

and.end.20:
  %r43 = phi i1 [ false, %gc.sp.cont.18 ], [ %r42, %or.end.28 ]
  br i1 %r43, label %while.body.15, label %while.end.16

str.oob_trap.21:
  call void @sdr_bounds_fail64(i64 %r29, i64 %r30)
  unreachable

str.ok.22:
  %r32 = add i64 %r29, 8
  %r33 = getelementptr i8, ptr %arg0, i64 %r32
  %r34 = load i8, ptr %r33, !tbaa !6
  %r35 = zext i8 %r34 to i64
  %r36 = icmp eq i64 %r35, 32
  br i1 %r36, label %or.end.24, label %or.rhs.23

or.rhs.23:
  %r37 = icmp eq i64 %r35, 9
  br label %or.end.24

or.end.24:
  %r38 = phi i1 [ true, %str.ok.22 ], [ %r37, %or.rhs.23 ]
  br i1 %r38, label %or.end.26, label %or.rhs.25

or.rhs.25:
  %r39 = icmp eq i64 %r35, 10
  br label %or.end.26

or.end.26:
  %r40 = phi i1 [ true, %or.end.24 ], [ %r39, %or.rhs.25 ]
  br i1 %r40, label %or.end.28, label %or.rhs.27

or.rhs.27:
  %r41 = icmp eq i64 %r35, 13
  br label %or.end.28

or.end.28:
  %r42 = phi i1 [ true, %or.end.26 ], [ %r41, %or.rhs.27 ]
  br label %and.end.20

sl.oob.29:
  call void @sdr_bounds_fail64(i64 %r47, i64 %r48)
  unreachable

sl.ok.30:
  %r54 = sub i64 %r47, %r46
  %r55 = add i64 %r54, 9
  %r56 = call ptr @gc_alloc_atomic_uninit(i64 %r55)
  store i64 %r54, ptr %r56, !invariant.group !0, !tbaa !4
  %r57 = getelementptr i8, ptr %r56, i64 8
  %r58 = add i64 %r46, 8
  %r59 = getelementptr i8, ptr %arg0, i64 %r58
  call void @llvm.memcpy.p0.p0.i64(ptr %r57, ptr %r59, i64 %r54, i1 false)
  %r60 = getelementptr i8, ptr %r57, i64 %r54
  store i8 0, ptr %r60, !tbaa !6
  ret ptr %r56
}

define internal fastcc void @"$gs$borrow$0$std.bytes.ensureExtra"(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  %r30 = alloca i64, align 8
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = load ptr, ptr %arg0, !tbaa !15
  %r4 = getelementptr inbounds { ptr, ptr, ptr }, ptr %arg0, i32 0, i32 1
  %r5 = load ptr, ptr %r4, !tbaa !15
  %r6 = getelementptr inbounds { ptr, ptr, ptr }, ptr %arg0, i32 0, i32 2
  %r7 = load ptr, ptr %r6, !tbaa !15
  %r8 = load i64, ptr %r5, !tbaa !22
  %r9 = load i64, ptr %r7, !tbaa !22
  %r10 = and i64 62, 63
  %r11 = shl i64 1, %r10
  %r12 = sub i64 %r11, 1
  %r13 = icmp eq i64 2, 0
  br i1 %r13, label %div.zero.3, label %div.nonzero.4, !prof !10

div.zero.3:
  call void @sdr_div_zero_fail()
  unreachable

div.nonzero.4:
  %r14 = icmp eq i64 %r12, -9223372036854775808
  %r15 = icmp eq i64 2, -1
  %r16 = and i1 %r14, %r15
  br i1 %r16, label %div.ov.5, label %div.normal.6, !prof !10

div.ov.5:
  br label %div.done.7

div.normal.6:
  %r17 = sdiv i64 %r12, 2
  br label %div.done.7

div.done.7:
  %r18 = phi i64 [ -9223372036854775808, %div.ov.5 ], [ %r17, %div.normal.6 ]
  %r19 = icmp slt i64 %arg1, 0
  br i1 %r19, label %or.end.9, label %or.rhs.8

or.rhs.8:
  %r20 = sub i64 %r12, %r8
  %r21 = icmp sgt i64 %arg1, %r20
  br label %or.end.9

or.end.9:
  %r22 = phi i1 [ true, %div.done.7 ], [ %r21, %or.rhs.8 ]
  br i1 %r22, label %if.then.10, label %if.else.12

if.then.10:
  call void @sdr_panic_len(ptr @.str.19)
  unreachable

panic.after.11:
  br label %if.cont.31

if.else.12:
  %r23 = add i64 %r8, %arg1
  %r24 = icmp sgt i64 %r23, %r9
  br i1 %r24, label %if.then.13, label %if.cont.30

if.then.13:
  %r25 = icmp slt i64 %r9, 32
  br i1 %r25, label %if.cont.19, label %if.else.15

if.else.15:
  %r26 = icmp sge i64 %r9, %r18
  br i1 %r26, label %if.cont.18, label %if.else.17

if.else.17:
  %r27 = mul i64 %r9, 2
  br label %if.cont.18

if.cont.18:
  %r28 = phi i64 [ %r12, %if.else.15 ], [ %r27, %if.else.17 ]
  br label %if.cont.19

if.cont.19:
  %r29 = phi i64 [ 32, %if.then.13 ], [ %r28, %if.cont.18 ]
  store i64 %r29, ptr %r30, !tbaa !22
  br label %while.cond.20

while.cond.20:
  %r31 = load i64, ptr %r30, !tbaa !22
  %r32 = icmp slt i64 %r31, %r23
  br i1 %r32, label %while.body.21, label %while.end.22

while.body.21:
  %r33 = load i64, ptr %r30, !tbaa !22
  %r34 = icmp sge i64 %r33, %r18
  br i1 %r34, label %if.cont.25, label %if.else.24

while.end.22:
  %r37 = load i64, ptr %r30, !tbaa !22
  %r38 = call ptr @gc_alloc_atomic_uninit(i64 %r37)
  %r39 = icmp sgt i64 %r8, 0
  br i1 %r39, label %if.then.26, label %if.cont.28

if.else.24:
  %r35 = mul i64 %r33, 2
  br label %if.cont.25

if.cont.25:
  %r36 = phi i64 [ %r12, %while.body.21 ], [ %r35, %if.else.24 ]
  store i64 %r36, ptr %r30, !tbaa !22
  br label %while.cond.20

if.then.26:
  %r40 = load ptr, ptr %r3, !tbaa !19
  call void @llvm.memmove.p0.p0.i64(ptr %r38, ptr %r40, i64 %r8, i1 false)
  br label %if.cont.28

if.cont.28:
  %r41 = phi i8 [ 0, %if.then.26 ], [ 0, %while.end.22 ]
  store ptr %r38, ptr %r3, !tbaa !19
  store i64 %r37, ptr %r7, !tbaa !22
  br label %if.cont.30

if.cont.30:
  %r42 = phi i8 [ 0, %if.cont.28 ], [ 0, %if.else.12 ]
  br label %if.cont.31

if.cont.31:
  %r43 = phi i8 [ 0, %panic.after.11 ], [ %r42, %if.cont.30 ]
  ret void
}

define internal fastcc void @"$gs$borrow$0$std.bytes.bytesPushStr"(ptr noundef nonnull dereferenceable(24) align 8 %arg0, ptr noundef dereferenceable_or_null(8) align 8 readonly %arg1) nounwind {
entry:
  %r1 = load atomic i32, ptr @__sdr_gc_stw_requested monotonic, align 4, !tbaa !8
  %r2 = icmp ne i32 %r1, 0
  br i1 %r2, label %gc.sp.slow.1, label %gc.sp.cont.2, !prof !10

gc.sp.slow.1:
  call void @gc_safepoint_slow()
  br label %gc.sp.cont.2

gc.sp.cont.2:
  %r3 = load i64, ptr %arg1, !invariant.group !0, !tbaa !4, !range !9
  %r4 = icmp sgt i64 %r3, 0
  br i1 %r4, label %if.then.3, label %if.cont.5

if.then.3:
  call fastcc void @"$gs$borrow$0$std.bytes.ensureExtra"(ptr %arg0, i64 %r3)
  %r5 = load ptr, ptr %arg0, !tbaa !15
  %r6 = getelementptr inbounds { ptr, ptr, ptr }, ptr %arg0, i32 0, i32 1
  %r7 = load ptr, ptr %r6, !tbaa !15
  %r8 = load i64, ptr %r7, !tbaa !22
  %r9 = load ptr, ptr %r5, !tbaa !19
  %r10 = getelementptr i8, ptr %arg1, i64 8
  %r11 = getelementptr i8, ptr %r9, i64 %r8
  call void @llvm.memcpy.p0.p0.i64(ptr %r11, ptr %r10, i64 %r3, i1 false)
  %r12 = add i64 %r8, %r3
  store i64 %r12, ptr %r7, !tbaa !22
  br label %if.cont.5

if.cont.5:
  %r13 = phi i8 [ 0, %if.then.3 ], [ 0, %gc.sp.cont.2 ]
  ret void
}

define internal fastcc void @"$gs$borrow$0$std.bytes.bytesPushByte"(ptr noundef nonnull dereferenceable(24) align 8 %arg0, i64 noundef %arg1) nounwind {
entry:
  call fastcc void @"$gs$borrow$0$std.bytes.ensureExtra"(ptr %arg0, i64 1)
  %r1 = load ptr, ptr %arg0, !tbaa !15
  %r2 = getelementptr inbounds { ptr, ptr, ptr }, ptr %arg0, i32 0, i32 1
  %r3 = load ptr, ptr %r2, !tbaa !15
  %r4 = load i64, ptr %r3, !tbaa !22
  %r5 = load ptr, ptr %r1, !tbaa !19
  %r6 = trunc i64 %arg1 to i8
  %r7 = getelementptr i8, ptr %r5, i64 %r4
  store i8 %r6, ptr %r7
  %r8 = add i64 %r4, 1
  store i64 %r8, ptr %r3, !tbaa !22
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
!12 = !{!"sidra_adt_tag", !2, i64 0}
!13 = !{!12, !12, i64 0}
!14 = !{!"sidra_adt_field_scalar", !2, i64 0}
!15 = !{!14, !14, i64 0}
!16 = !{!"sidra_adt_field_ptr", !2, i64 0}
!17 = !{!16, !16, i64 0}
!18 = !{!"sidra_cell_ptr", !2, i64 0}
!19 = !{!18, !18, i64 0}
!20 = !{i32 0, i32 3}
!21 = !{!"sidra_cell_scalar", !2, i64 0}
!22 = !{!21, !21, i64 0}
!23 = !{i32 0, i32 2}
!24 = !{!"sidra_cls_field", !2, i64 0}
!25 = !{!24, !24, i64 0}
!26 = !{i64 1, i64 21}

