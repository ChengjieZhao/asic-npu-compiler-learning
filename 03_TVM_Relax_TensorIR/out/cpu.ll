; ModuleID = 'TVMMod'
source_filename = "TVMMod"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-conda-linux-gnu"

@.str = private constant [10 x i8] c"TypeError\00", align 1
@.str.1 = private constant [10 x i8] c"Expected \00", align 1
@.str.2 = private constant [2 x i8] c"4\00", align 1
@.str.3 = private constant [11 x i8] c" arguments\00", align 1
@.str.4 = private constant [19 x i8] c" when calling:\0A  `\00", align 1
@.str.5 = private constant [216 x i8] c"fused_matmul_add_relu(a: Tensor([T.int64(2), T.int64(3)], float32), b: Tensor([T.int64(3), T.int64(4)], float32), bias: Tensor([T.int64(4)], float32), compute_intermediate: Tensor([T.int64(2), T.int64(4)], float32))\00", align 1
@.str.6 = private constant [2 x i8] c"`\00", align 1
@.str.7 = private constant [21 x i8] c"args pointer is NULL\00", align 1
@.str.8 = private constant [30 x i8] c"Mismatched type on argument #\00", align 1
@.str.9 = private constant [2 x i8] c"0\00", align 1
@.str.10 = private constant [15 x i8] c"`,\0A  expected \00", align 1
@.str.11 = private constant [7 x i8] c"Tensor\00", align 1
@.str.12 = private constant [2 x i8] c"1\00", align 1
@.str.13 = private constant [2 x i8] c"2\00", align 1
@.str.14 = private constant [2 x i8] c"3\00", align 1
@.str.15 = private constant [11 x i8] c"ValueError\00", align 1
@.str.16 = private constant [12 x i8] c"Mismatched \00", align 1
@.str.17 = private constant [2 x i8] c"a\00", align 1
@.str.18 = private constant [20 x i8] c".ndim on argument #\00", align 1
@.str.19 = private constant [21 x i8] c".dtype on argument #\00", align 1
@.str.20 = private constant [8 x i8] c"float32\00", align 1
@.str.21 = private constant [27 x i8] c".device_type on argument #\00", align 1
@.str.22 = private constant [4 x i8] c"cpu\00", align 1
@.str.23 = private constant [2 x i8] c"b\00", align 1
@.str.24 = private constant [5 x i8] c"bias\00", align 1
@.str.25 = private constant [21 x i8] c"compute_intermediate\00", align 1
@.str.26 = private constant [23 x i8] c".strides on argument #\00", align 1
@.str.27 = private constant [34 x i8] c"`,\0A  expected to be compact array\00", align 1
@.str.28 = private constant [36 x i8] c" data pointer is NULL on argument #\00", align 1
@.str.29 = private constant [36 x i8] c"`,\0A  expected non-NULL data pointer\00", align 1
@.str.30 = private constant [12 x i8] c"b.device_id\00", align 1
@.str.31 = private constant [15 x i8] c" on argument #\00", align 1
@.str.32 = private constant [24 x i8] c"`,\0A  expected to match \00", align 1
@.str.33 = private constant [12 x i8] c"a.device_id\00", align 1
@.str.34 = private constant [15 x i8] c"bias.device_id\00", align 1
@.str.35 = private constant [31 x i8] c"compute_intermediate.device_id\00", align 1
@.str.36 = private constant [9 x i8] c"Invalid \00", align 1
@.str.37 = private constant [11 x i8] c"a.shape[0]\00", align 1
@.str.38 = private constant [11 x i8] c"a.shape[1]\00", align 1
@.str.39 = private constant [14 x i8] c"a.byte_offset\00", align 1
@.str.40 = private constant [11 x i8] c"b.shape[0]\00", align 1
@.str.41 = private constant [11 x i8] c"b.shape[1]\00", align 1
@.str.42 = private constant [14 x i8] c"b.byte_offset\00", align 1
@.str.43 = private constant [14 x i8] c"bias.shape[0]\00", align 1
@.str.44 = private constant [17 x i8] c"bias.byte_offset\00", align 1
@.str.45 = private constant [30 x i8] c"compute_intermediate.shape[0]\00", align 1
@.str.46 = private constant [30 x i8] c"compute_intermediate.shape[1]\00", align 1
@.str.47 = private constant [33 x i8] c"compute_intermediate.byte_offset\00", align 1
@llvm.global_ctors = appending global [0 x { i32, ptr, ptr }] zeroinitializer

define dllexport range(i32 -1, 1) i32 @__tvm_ffi_fused_matmul_add_relu(ptr noalias readnone captures(none) %self_handle, ptr noalias readonly captures(address_is_null) %args, i32 %num_args, ptr noalias readnone captures(none) %result) local_unnamed_addr #0 !dbg !5 {
entry:
    #dbg_value(ptr poison, !11, !DIExpression(), !15)
    #dbg_value(ptr %args, !12, !DIExpression(), !15)
    #dbg_value(i32 %num_args, !13, !DIExpression(), !15)
    #dbg_value(ptr poison, !14, !DIExpression(), !15)
  %0 = icmp eq i32 %num_args, 4, !dbg !15
  br i1 %0, label %assert_end, label %assert_fail, !dbg !15, !prof !16

common.ret:                                       ; preds = %assert_end92, %assert_fail91, %assert_fail89, %assert_fail87, %assert_fail85, %assert_fail83, %assert_fail81, %assert_fail79, %assert_fail77, %assert_fail75, %assert_fail73, %assert_fail71, %assert_fail69, %assert_fail67, %assert_fail65, %assert_fail61, %assert_fail59, %assert_fail57, %assert_fail53, %assert_fail51, %assert_fail49, %assert_fail45, %assert_fail43, %assert_fail41, %assert_fail39, %assert_fail37, %assert_fail35, %assert_fail33, %assert_fail31, %assert_fail29, %assert_fail27, %assert_fail25, %assert_fail23, %assert_fail21, %assert_fail19, %assert_fail17, %assert_fail15, %assert_fail13, %assert_fail11, %assert_fail9, %assert_fail7, %assert_fail5, %assert_fail3, %assert_fail1, %assert_fail
  %common.ret.op = phi i32 [ -1, %assert_fail ], [ -1, %assert_fail1 ], [ -1, %assert_fail3 ], [ -1, %assert_fail5 ], [ -1, %assert_fail7 ], [ -1, %assert_fail9 ], [ -1, %assert_fail11 ], [ -1, %assert_fail13 ], [ -1, %assert_fail15 ], [ -1, %assert_fail17 ], [ -1, %assert_fail19 ], [ -1, %assert_fail21 ], [ -1, %assert_fail23 ], [ -1, %assert_fail25 ], [ -1, %assert_fail27 ], [ -1, %assert_fail29 ], [ -1, %assert_fail31 ], [ -1, %assert_fail33 ], [ -1, %assert_fail35 ], [ -1, %assert_fail37 ], [ -1, %assert_fail39 ], [ -1, %assert_fail41 ], [ -1, %assert_fail43 ], [ -1, %assert_fail45 ], [ -1, %assert_fail49 ], [ -1, %assert_fail51 ], [ -1, %assert_fail53 ], [ -1, %assert_fail57 ], [ -1, %assert_fail59 ], [ -1, %assert_fail61 ], [ -1, %assert_fail65 ], [ -1, %assert_fail67 ], [ -1, %assert_fail69 ], [ -1, %assert_fail71 ], [ -1, %assert_fail73 ], [ -1, %assert_fail75 ], [ -1, %assert_fail77 ], [ -1, %assert_fail79 ], [ -1, %assert_fail81 ], [ -1, %assert_fail83 ], [ -1, %assert_fail85 ], [ -1, %assert_fail87 ], [ -1, %assert_fail89 ], [ -1, %assert_fail91 ], [ 0, %assert_end92 ]
  ret i32 %common.ret.op, !dbg !15

assert_fail:                                      ; preds = %entry
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.1, ptr nonnull @.str.2, ptr nonnull @.str.3, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.6), !dbg !15
  br label %common.ret, !dbg !15

assert_end:                                       ; preds = %entry
  %.not = icmp eq ptr %args, null, !dbg !15
  br i1 %.not, label %assert_fail1, label %assert_end2, !dbg !15, !prof !17

assert_fail1:                                     ; preds = %assert_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 4, ptr nonnull @.str.7, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.6, ptr null, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_end2:                                      ; preds = %assert_end
  %p_a.type_index = load i32, ptr %args, align 4, !dbg !15
    #dbg_value(i32 %p_a.type_index, !18, !DIExpression(), !15)
    #dbg_value(i32 %p_a.type_index, !18, !DIExpression(), !15)
  %p_a.type_index.fr = freeze i32 %p_a.type_index, !dbg !15
  %1 = icmp sgt i32 %p_a.type_index.fr, 63, !dbg !15
  br i1 %1, label %assert_end4, label %switch.early.test, !dbg !15

switch.early.test:                                ; preds = %assert_end2
  switch i32 %p_a.type_index.fr, label %assert_fail3 [
    i32 7, label %assert_end4
    i32 4, label %assert_end4
    i32 0, label %assert_end4
  ], !dbg !15, !prof !19

assert_fail3:                                     ; preds = %switch.early.test
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end4:                                      ; preds = %switch.early.test, %switch.early.test, %switch.early.test, %assert_end2
  %2 = getelementptr inbounds nuw i8, ptr %args, i64 8, !dbg !15
  %3 = load ptr, ptr %2, align 8, !dbg !15
  %4 = icmp eq i32 %p_a.type_index.fr, 70, !dbg !15
  %p_a.idx = select i1 %4, i64 24, i64 0, !dbg !15
  %p_a = getelementptr inbounds nuw i8, ptr %3, i64 %p_a.idx, !dbg !15
    #dbg_declare(ptr %p_a, !20, !DIExpression(), !15)
    #dbg_declare(ptr %p_a, !20, !DIExpression(), !15)
  %5 = getelementptr inbounds nuw i8, ptr %args, i64 16, !dbg !15
  %p_b.type_index = load i32, ptr %5, align 8, !dbg !15
    #dbg_value(i32 %p_b.type_index, !21, !DIExpression(), !15)
    #dbg_value(i32 %p_b.type_index, !21, !DIExpression(), !15)
  %p_b.type_index.fr = freeze i32 %p_b.type_index, !dbg !15
  %6 = icmp sgt i32 %p_b.type_index.fr, 63, !dbg !15
  br i1 %6, label %assert_end6, label %switch.early.test93, !dbg !15

switch.early.test93:                              ; preds = %assert_end4
  switch i32 %p_b.type_index.fr, label %assert_fail5 [
    i32 7, label %assert_end6
    i32 4, label %assert_end6
    i32 0, label %assert_end6
  ], !dbg !15, !prof !19

assert_fail5:                                     ; preds = %switch.early.test93
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end6:                                      ; preds = %switch.early.test93, %switch.early.test93, %switch.early.test93, %assert_end4
  %7 = getelementptr inbounds nuw i8, ptr %args, i64 24, !dbg !15
  %8 = load ptr, ptr %7, align 8, !dbg !15
  %9 = icmp eq i32 %p_b.type_index.fr, 70, !dbg !15
  %p_b.idx = select i1 %9, i64 24, i64 0, !dbg !15
  %p_b = getelementptr inbounds nuw i8, ptr %8, i64 %p_b.idx, !dbg !15
    #dbg_declare(ptr %p_b, !22, !DIExpression(), !15)
    #dbg_declare(ptr %p_b, !22, !DIExpression(), !15)
  %10 = getelementptr inbounds nuw i8, ptr %args, i64 32, !dbg !15
  %p_bias.type_index = load i32, ptr %10, align 8, !dbg !15
    #dbg_value(i32 %p_bias.type_index, !23, !DIExpression(), !15)
    #dbg_value(i32 %p_bias.type_index, !23, !DIExpression(), !15)
  %p_bias.type_index.fr = freeze i32 %p_bias.type_index, !dbg !15
  %11 = icmp sgt i32 %p_bias.type_index.fr, 63, !dbg !15
  br i1 %11, label %assert_end8, label %switch.early.test94, !dbg !15

switch.early.test94:                              ; preds = %assert_end6
  switch i32 %p_bias.type_index.fr, label %assert_fail7 [
    i32 7, label %assert_end8
    i32 4, label %assert_end8
    i32 0, label %assert_end8
  ], !dbg !15, !prof !19

assert_fail7:                                     ; preds = %switch.early.test94
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end8:                                      ; preds = %switch.early.test94, %switch.early.test94, %switch.early.test94, %assert_end6
  %12 = getelementptr inbounds nuw i8, ptr %args, i64 40, !dbg !15
  %13 = load ptr, ptr %12, align 8, !dbg !15
  %14 = icmp eq i32 %p_bias.type_index.fr, 70, !dbg !15
  %p_bias.idx = select i1 %14, i64 24, i64 0, !dbg !15
  %p_bias = getelementptr inbounds nuw i8, ptr %13, i64 %p_bias.idx, !dbg !15
    #dbg_declare(ptr %p_bias, !24, !DIExpression(), !15)
    #dbg_declare(ptr %p_bias, !24, !DIExpression(), !15)
  %15 = getelementptr inbounds nuw i8, ptr %args, i64 48, !dbg !15
  %p_output0.type_index = load i32, ptr %15, align 8, !dbg !15
    #dbg_value(i32 %p_output0.type_index, !25, !DIExpression(), !15)
    #dbg_value(i32 %p_output0.type_index, !25, !DIExpression(), !15)
  %p_output0.type_index.fr = freeze i32 %p_output0.type_index, !dbg !15
  %16 = icmp sgt i32 %p_output0.type_index.fr, 63, !dbg !15
  br i1 %16, label %assert_end10, label %switch.early.test95, !dbg !15

switch.early.test95:                              ; preds = %assert_end8
  switch i32 %p_output0.type_index.fr, label %assert_fail9 [
    i32 7, label %assert_end10
    i32 4, label %assert_end10
    i32 0, label %assert_end10
  ], !dbg !15, !prof !19

assert_fail9:                                     ; preds = %switch.early.test95
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end10:                                     ; preds = %switch.early.test95, %switch.early.test95, %switch.early.test95, %assert_end8
  %17 = getelementptr inbounds nuw i8, ptr %args, i64 56, !dbg !15
  %18 = load ptr, ptr %17, align 8, !dbg !15
  %19 = icmp eq i32 %p_output0.type_index.fr, 70, !dbg !15
  %p_output0.idx = select i1 %19, i64 24, i64 0, !dbg !15
  %p_output0 = getelementptr inbounds nuw i8, ptr %18, i64 %p_output0.idx, !dbg !15
    #dbg_declare(ptr %p_output0, !26, !DIExpression(), !15)
    #dbg_declare(ptr %p_output0, !26, !DIExpression(), !15)
  %.not96 = icmp eq ptr %3, null, !dbg !15
  br i1 %.not96, label %assert_fail11, label %assert_end12, !dbg !15, !prof !17

assert_fail11:                                    ; preds = %assert_end10
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end12:                                     ; preds = %assert_end10
  %20 = getelementptr inbounds nuw i8, ptr %p_a, i64 16, !dbg !15
  %21 = load i32, ptr %20, align 4, !dbg !15
  %22 = icmp eq i32 %21, 2, !dbg !15
  br i1 %22, label %assert_end14, label %assert_fail13, !dbg !15, !prof !16

assert_fail13:                                    ; preds = %assert_end12
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.18, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !15
  br label %common.ret, !dbg !15

assert_end14:                                     ; preds = %assert_end12
  %23 = getelementptr inbounds nuw i8, ptr %p_a, i64 22, !dbg !15
  %24 = load i16, ptr %23, align 2, !dbg !15
  %25 = icmp eq i16 %24, 1, !dbg !15
  %26 = getelementptr inbounds nuw i8, ptr %p_a, i64 21, !dbg !15
  %27 = load i8, ptr %26, align 1, !dbg !15
  %28 = icmp eq i8 %27, 32, !dbg !15
  %29 = getelementptr inbounds nuw i8, ptr %p_a, i64 20, !dbg !15
  %30 = load i8, ptr %29, align 2, !dbg !15
  %31 = icmp eq i8 %30, 2, !dbg !15
  %32 = and i1 %28, %31, !dbg !15
  %33 = and i1 %25, %32, !dbg !15
  br i1 %33, label %assert_end16, label %assert_fail15, !dbg !15, !prof !16

assert_fail15:                                    ; preds = %assert_end14
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.19, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end16:                                     ; preds = %assert_end14
  %34 = getelementptr inbounds nuw i8, ptr %p_a, i64 24, !dbg !15
  %fused_matmul_add_relu.p_a_shape = load ptr, ptr %34, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_a_shape, !27, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_a_shape, !27, !DIExpression(), !15)
  %35 = getelementptr inbounds nuw i8, ptr %p_a, i64 32, !dbg !15
  %fused_matmul_add_relu.p_a_strides = load ptr, ptr %35, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_a_strides, !28, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_a_strides, !28, !DIExpression(), !15)
  %36 = getelementptr inbounds nuw i8, ptr %p_a, i64 8, !dbg !15
  %37 = load i32, ptr %36, align 8, !dbg !15
  %38 = icmp eq i32 %37, 1, !dbg !15
  br i1 %38, label %assert_end18, label %assert_fail17, !dbg !15, !prof !16

assert_fail17:                                    ; preds = %assert_end16
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.21, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end18:                                     ; preds = %assert_end16
  %39 = getelementptr inbounds nuw i8, ptr %p_a, i64 12, !dbg !15
  %dev_id = load i32, ptr %39, align 4, !dbg !15
    #dbg_value(i32 %dev_id, !29, !DIExpression(), !15)
    #dbg_value(i32 %dev_id, !29, !DIExpression(), !15)
  %a = load ptr, ptr %p_a, align 8, !dbg !15
    #dbg_declare(ptr %a, !30, !DIExpression(), !15)
    #dbg_declare(ptr %a, !30, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %a, i64 64) ], !dbg !15
  %.not97 = icmp eq ptr %8, null, !dbg !15
  br i1 %.not97, label %assert_fail19, label %assert_end20, !dbg !15, !prof !17

assert_fail19:                                    ; preds = %assert_end18
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end20:                                     ; preds = %assert_end18
  %40 = getelementptr inbounds nuw i8, ptr %p_b, i64 16, !dbg !15
  %41 = load i32, ptr %40, align 4, !dbg !15
  %42 = icmp eq i32 %41, 2, !dbg !15
  br i1 %42, label %assert_end22, label %assert_fail21, !dbg !15, !prof !16

assert_fail21:                                    ; preds = %assert_end20
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.18, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !15
  br label %common.ret, !dbg !15

assert_end22:                                     ; preds = %assert_end20
  %43 = getelementptr inbounds nuw i8, ptr %p_b, i64 22, !dbg !15
  %44 = load i16, ptr %43, align 2, !dbg !15
  %45 = icmp eq i16 %44, 1, !dbg !15
  %46 = getelementptr inbounds nuw i8, ptr %p_b, i64 21, !dbg !15
  %47 = load i8, ptr %46, align 1, !dbg !15
  %48 = icmp eq i8 %47, 32, !dbg !15
  %49 = getelementptr inbounds nuw i8, ptr %p_b, i64 20, !dbg !15
  %50 = load i8, ptr %49, align 2, !dbg !15
  %51 = icmp eq i8 %50, 2, !dbg !15
  %52 = and i1 %48, %51, !dbg !15
  %53 = and i1 %45, %52, !dbg !15
  br i1 %53, label %assert_end24, label %assert_fail23, !dbg !15, !prof !16

assert_fail23:                                    ; preds = %assert_end22
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.19, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end24:                                     ; preds = %assert_end22
  %54 = getelementptr inbounds nuw i8, ptr %p_b, i64 24, !dbg !15
  %fused_matmul_add_relu.p_b_shape = load ptr, ptr %54, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_b_shape, !33, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_b_shape, !33, !DIExpression(), !15)
  %55 = getelementptr inbounds nuw i8, ptr %p_b, i64 32, !dbg !15
  %fused_matmul_add_relu.p_b_strides = load ptr, ptr %55, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_b_strides, !34, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_b_strides, !34, !DIExpression(), !15)
  %56 = getelementptr inbounds nuw i8, ptr %p_b, i64 8, !dbg !15
  %57 = load i32, ptr %56, align 8, !dbg !15
  %58 = icmp eq i32 %57, 1, !dbg !15
  br i1 %58, label %assert_end26, label %assert_fail25, !dbg !15, !prof !16

assert_fail25:                                    ; preds = %assert_end24
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.21, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end26:                                     ; preds = %assert_end24
  %b = load ptr, ptr %p_b, align 8, !dbg !15
    #dbg_declare(ptr %b, !35, !DIExpression(), !15)
    #dbg_declare(ptr %b, !35, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %b, i64 64) ], !dbg !15
  %.not98 = icmp eq ptr %13, null, !dbg !15
  br i1 %.not98, label %assert_fail27, label %assert_end28, !dbg !15, !prof !17

assert_fail27:                                    ; preds = %assert_end26
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end28:                                     ; preds = %assert_end26
  %59 = getelementptr inbounds nuw i8, ptr %p_bias, i64 16, !dbg !15
  %60 = load i32, ptr %59, align 4, !dbg !15
  %61 = icmp eq i32 %60, 1, !dbg !15
  br i1 %61, label %assert_end30, label %assert_fail29, !dbg !15, !prof !16

assert_fail29:                                    ; preds = %assert_end28
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.18, ptr nonnull @.str.13, ptr nonnull @.str.10, ptr nonnull @.str.12), !dbg !15
  br label %common.ret, !dbg !15

assert_end30:                                     ; preds = %assert_end28
  %62 = getelementptr inbounds nuw i8, ptr %p_bias, i64 22, !dbg !15
  %63 = load i16, ptr %62, align 2, !dbg !15
  %64 = icmp eq i16 %63, 1, !dbg !15
  %65 = getelementptr inbounds nuw i8, ptr %p_bias, i64 21, !dbg !15
  %66 = load i8, ptr %65, align 1, !dbg !15
  %67 = icmp eq i8 %66, 32, !dbg !15
  %68 = getelementptr inbounds nuw i8, ptr %p_bias, i64 20, !dbg !15
  %69 = load i8, ptr %68, align 2, !dbg !15
  %70 = icmp eq i8 %69, 2, !dbg !15
  %71 = and i1 %67, %70, !dbg !15
  %72 = and i1 %64, %71, !dbg !15
  br i1 %72, label %assert_end32, label %assert_fail31, !dbg !15, !prof !16

assert_fail31:                                    ; preds = %assert_end30
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.19, ptr nonnull @.str.13, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end32:                                     ; preds = %assert_end30
  %73 = getelementptr inbounds nuw i8, ptr %p_bias, i64 24, !dbg !15
  %fused_matmul_add_relu.p_bias_shape = load ptr, ptr %73, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_bias_shape, !36, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_bias_shape, !36, !DIExpression(), !15)
  %74 = getelementptr inbounds nuw i8, ptr %p_bias, i64 32, !dbg !15
  %fused_matmul_add_relu.p_bias_strides = load ptr, ptr %74, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_bias_strides, !37, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_bias_strides, !37, !DIExpression(), !15)
  %75 = getelementptr inbounds nuw i8, ptr %p_bias, i64 8, !dbg !15
  %76 = load i32, ptr %75, align 8, !dbg !15
  %77 = icmp eq i32 %76, 1, !dbg !15
  br i1 %77, label %assert_end34, label %assert_fail33, !dbg !15, !prof !16

assert_fail33:                                    ; preds = %assert_end32
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.21, ptr nonnull @.str.13, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end34:                                     ; preds = %assert_end32
  %bias = load ptr, ptr %p_bias, align 8, !dbg !15
    #dbg_declare(ptr %bias, !38, !DIExpression(), !15)
    #dbg_declare(ptr %bias, !38, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %bias, i64 64) ], !dbg !15
  %.not99 = icmp eq ptr %18, null, !dbg !15
  br i1 %.not99, label %assert_fail35, label %assert_end36, !dbg !15, !prof !17

assert_fail35:                                    ; preds = %assert_end34
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str, i32 6, ptr nonnull @.str.8, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.10, ptr nonnull @.str.11), !dbg !15
  br label %common.ret, !dbg !15

assert_end36:                                     ; preds = %assert_end34
  %78 = getelementptr inbounds nuw i8, ptr %p_output0, i64 16, !dbg !15
  %79 = load i32, ptr %78, align 4, !dbg !15
  %80 = icmp eq i32 %79, 2, !dbg !15
  br i1 %80, label %assert_end38, label %assert_fail37, !dbg !15, !prof !16

assert_fail37:                                    ; preds = %assert_end36
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.18, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !15
  br label %common.ret, !dbg !15

assert_end38:                                     ; preds = %assert_end36
  %81 = getelementptr inbounds nuw i8, ptr %p_output0, i64 22, !dbg !15
  %82 = load i16, ptr %81, align 2, !dbg !15
  %83 = icmp eq i16 %82, 1, !dbg !15
  %84 = getelementptr inbounds nuw i8, ptr %p_output0, i64 21, !dbg !15
  %85 = load i8, ptr %84, align 1, !dbg !15
  %86 = icmp eq i8 %85, 32, !dbg !15
  %87 = getelementptr inbounds nuw i8, ptr %p_output0, i64 20, !dbg !15
  %88 = load i8, ptr %87, align 2, !dbg !15
  %89 = icmp eq i8 %88, 2, !dbg !15
  %90 = and i1 %86, %89, !dbg !15
  %91 = and i1 %83, %90, !dbg !15
  br i1 %91, label %assert_end40, label %assert_fail39, !dbg !15, !prof !16

assert_fail39:                                    ; preds = %assert_end38
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.19, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.20), !dbg !15
  br label %common.ret, !dbg !15

assert_end40:                                     ; preds = %assert_end38
  %92 = getelementptr inbounds nuw i8, ptr %p_output0, i64 24, !dbg !15
  %fused_matmul_add_relu.p_output0_shape = load ptr, ptr %92, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_output0_shape, !39, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_output0_shape, !39, !DIExpression(), !15)
  %93 = getelementptr inbounds nuw i8, ptr %p_output0, i64 32, !dbg !15
  %fused_matmul_add_relu.p_output0_strides = load ptr, ptr %93, align 8, !dbg !15
    #dbg_declare(ptr %fused_matmul_add_relu.p_output0_strides, !40, !DIExpression(), !15)
    #dbg_declare(ptr %fused_matmul_add_relu.p_output0_strides, !40, !DIExpression(), !15)
  %94 = getelementptr inbounds nuw i8, ptr %p_output0, i64 8, !dbg !15
  %95 = load i32, ptr %94, align 8, !dbg !15
  %96 = icmp eq i32 %95, 1, !dbg !15
  br i1 %96, label %assert_end42, label %assert_fail41, !dbg !15, !prof !16

assert_fail41:                                    ; preds = %assert_end40
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.21, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.22), !dbg !15
  br label %common.ret, !dbg !15

assert_end42:                                     ; preds = %assert_end40
  %compute = load ptr, ptr %p_output0, align 8, !dbg !15
    #dbg_declare(ptr %compute, !41, !DIExpression(), !15)
    #dbg_declare(ptr %compute, !41, !DIExpression(), !15)
  call void @llvm.assume(i1 true) [ "align"(ptr %compute, i64 64) ], !dbg !15
  %.not100 = icmp eq ptr %fused_matmul_add_relu.p_a_strides, null, !dbg !15
  br i1 %.not100, label %if_end, label %if_then, !dbg !15, !prof !17

if_then:                                          ; preds = %assert_end42
  %97 = load i64, ptr %fused_matmul_add_relu.p_a_strides, align 8, !dbg !15
  %98 = icmp eq i64 %97, 3, !dbg !15
  %99 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_a_strides, i64 8, !dbg !15
  %100 = load i64, ptr %99, align 8, !dbg !15
  %101 = icmp eq i64 %100, 1, !dbg !15
  %102 = and i1 %98, %101, !dbg !15
  br i1 %102, label %if_end, label %assert_fail43, !dbg !15, !prof !16

if_end:                                           ; preds = %if_then, %assert_end42
  %.not101 = icmp eq ptr %a, null, !dbg !15
  br i1 %.not101, label %assert_fail45, label %assert_end46, !dbg !15, !prof !17

assert_fail43:                                    ; preds = %if_then
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.17, ptr nonnull @.str.26, ptr nonnull @.str.9, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail45:                                    ; preds = %if_end
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.17, ptr nonnull @.str.28, ptr nonnull @.str.9, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end46:                                     ; preds = %if_end
  %.not102 = icmp eq ptr %fused_matmul_add_relu.p_b_strides, null, !dbg !15
  br i1 %.not102, label %if_end48, label %if_then47, !dbg !15, !prof !17

if_then47:                                        ; preds = %assert_end46
  %103 = load i64, ptr %fused_matmul_add_relu.p_b_strides, align 8, !dbg !15
  %104 = icmp eq i64 %103, 4, !dbg !15
  %105 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_b_strides, i64 8, !dbg !15
  %106 = load i64, ptr %105, align 8, !dbg !15
  %107 = icmp eq i64 %106, 1, !dbg !15
  %108 = and i1 %104, %107, !dbg !15
  br i1 %108, label %if_end48, label %assert_fail49, !dbg !15, !prof !16

if_end48:                                         ; preds = %if_then47, %assert_end46
  %109 = getelementptr inbounds nuw i8, ptr %p_b, i64 12, !dbg !15
  %110 = load i32, ptr %109, align 4, !dbg !15
  %111 = icmp eq i32 %dev_id, %110, !dbg !15
  br i1 %111, label %assert_end52, label %assert_fail51, !dbg !15, !prof !16

assert_fail49:                                    ; preds = %if_then47
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.23, ptr nonnull @.str.26, ptr nonnull @.str.12, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail51:                                    ; preds = %if_end48
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.30, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end52:                                     ; preds = %if_end48
  %.not103 = icmp eq ptr %b, null, !dbg !15
  br i1 %.not103, label %assert_fail53, label %assert_end54, !dbg !15, !prof !17

assert_fail53:                                    ; preds = %assert_end52
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.23, ptr nonnull @.str.28, ptr nonnull @.str.12, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end54:                                     ; preds = %assert_end52
  %.not104 = icmp eq ptr %fused_matmul_add_relu.p_bias_strides, null, !dbg !15
  br i1 %.not104, label %if_end56, label %if_then55, !dbg !15, !prof !17

if_then55:                                        ; preds = %assert_end54
  %112 = load i64, ptr %fused_matmul_add_relu.p_bias_strides, align 8, !dbg !15
  %113 = icmp eq i64 %112, 1, !dbg !15
  br i1 %113, label %if_end56, label %assert_fail57, !dbg !15, !prof !16

if_end56:                                         ; preds = %if_then55, %assert_end54
  %114 = getelementptr inbounds nuw i8, ptr %p_bias, i64 12, !dbg !15
  %115 = load i32, ptr %114, align 4, !dbg !15
  %116 = icmp eq i32 %dev_id, %115, !dbg !15
  br i1 %116, label %assert_end60, label %assert_fail59, !dbg !15, !prof !16

assert_fail57:                                    ; preds = %if_then55
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.24, ptr nonnull @.str.26, ptr nonnull @.str.13, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail59:                                    ; preds = %if_end56
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.34, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end60:                                     ; preds = %if_end56
  %.not105 = icmp eq ptr %bias, null, !dbg !15
  br i1 %.not105, label %assert_fail61, label %assert_end62, !dbg !15, !prof !17

assert_fail61:                                    ; preds = %assert_end60
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.24, ptr nonnull @.str.28, ptr nonnull @.str.13, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end62:                                     ; preds = %assert_end60
  %.not106 = icmp eq ptr %fused_matmul_add_relu.p_output0_strides, null, !dbg !15
  br i1 %.not106, label %if_end64, label %if_then63, !dbg !15, !prof !17

if_then63:                                        ; preds = %assert_end62
  %117 = load i64, ptr %fused_matmul_add_relu.p_output0_strides, align 8, !dbg !15
  %118 = icmp eq i64 %117, 4, !dbg !15
  %119 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_output0_strides, i64 8, !dbg !15
  %120 = load i64, ptr %119, align 8, !dbg !15
  %121 = icmp eq i64 %120, 1, !dbg !15
  %122 = and i1 %118, %121, !dbg !15
  br i1 %122, label %if_end64, label %assert_fail65, !dbg !15, !prof !16

if_end64:                                         ; preds = %if_then63, %assert_end62
  %123 = getelementptr inbounds nuw i8, ptr %p_output0, i64 12, !dbg !15
  %124 = load i32, ptr %123, align 4, !dbg !15
  %125 = icmp eq i32 %dev_id, %124, !dbg !15
  br i1 %125, label %assert_end68, label %assert_fail67, !dbg !15, !prof !16

assert_fail65:                                    ; preds = %if_then63
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 7, ptr nonnull @.str.16, ptr nonnull @.str.25, ptr nonnull @.str.26, ptr nonnull @.str.14, ptr nonnull @.str.27, ptr null), !dbg !15
  br label %common.ret, !dbg !15

assert_fail67:                                    ; preds = %if_end64
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.16, ptr nonnull @.str.35, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.32, ptr nonnull @.str.33), !dbg !15
  br label %common.ret, !dbg !15

assert_end68:                                     ; preds = %if_end64
  %.not107 = icmp eq ptr %compute, null, !dbg !15
  br i1 %.not107, label %assert_fail69, label %assert_end70, !dbg !15, !prof !17

assert_fail69:                                    ; preds = %assert_end68
  tail call fastcc void @__tvm_set_raised_6(ptr nonnull @.str.15, i32 6, ptr nonnull @.str.25, ptr nonnull @.str.28, ptr nonnull @.str.14, ptr nonnull @.str.4, ptr nonnull @.str.5, ptr nonnull @.str.29), !dbg !15
  br label %common.ret, !dbg !15

assert_end70:                                     ; preds = %assert_end68
  %126 = load i64, ptr %fused_matmul_add_relu.p_a_shape, align 8, !dbg !15
  %127 = icmp eq i64 %126, 2, !dbg !15
  br i1 %127, label %assert_end72, label %assert_fail71, !dbg !15, !prof !16

assert_fail71:                                    ; preds = %assert_end70
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.37, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !15
  br label %common.ret, !dbg !15

assert_end72:                                     ; preds = %assert_end70
  %128 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_a_shape, i64 8, !dbg !15
  %129 = load i64, ptr %128, align 8, !dbg !15
  %130 = icmp eq i64 %129, 3, !dbg !15
  br i1 %130, label %assert_end74, label %assert_fail73, !dbg !15, !prof !16

assert_fail73:                                    ; preds = %assert_end72
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.38, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end74:                                     ; preds = %assert_end72
  %131 = getelementptr inbounds nuw i8, ptr %p_a, i64 40, !dbg !15
  %132 = load i64, ptr %131, align 8, !dbg !15
  %133 = icmp eq i64 %132, 0, !dbg !15
  br i1 %133, label %assert_end76, label %assert_fail75, !dbg !15, !prof !16

assert_fail75:                                    ; preds = %assert_end74
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.39, ptr nonnull @.str.31, ptr nonnull @.str.9, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end76:                                     ; preds = %assert_end74
  %134 = load i64, ptr %fused_matmul_add_relu.p_b_shape, align 8, !dbg !15
  %135 = icmp eq i64 %134, 3, !dbg !15
  br i1 %135, label %assert_end78, label %assert_fail77, !dbg !15, !prof !16

assert_fail77:                                    ; preds = %assert_end76
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.40, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.14), !dbg !15
  br label %common.ret, !dbg !15

assert_end78:                                     ; preds = %assert_end76
  %136 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_b_shape, i64 8, !dbg !15
  %137 = load i64, ptr %136, align 8, !dbg !15
  %138 = icmp eq i64 %137, 4, !dbg !15
  br i1 %138, label %assert_end80, label %assert_fail79, !dbg !15, !prof !16

assert_fail79:                                    ; preds = %assert_end78
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.41, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end80:                                     ; preds = %assert_end78
  %139 = getelementptr inbounds nuw i8, ptr %p_b, i64 40, !dbg !15
  %140 = load i64, ptr %139, align 8, !dbg !15
  %141 = icmp eq i64 %140, 0, !dbg !15
  br i1 %141, label %assert_end82, label %assert_fail81, !dbg !15, !prof !16

assert_fail81:                                    ; preds = %assert_end80
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.42, ptr nonnull @.str.31, ptr nonnull @.str.12, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end82:                                     ; preds = %assert_end80
  %142 = load i64, ptr %fused_matmul_add_relu.p_bias_shape, align 8, !dbg !15
  %143 = icmp eq i64 %142, 4, !dbg !15
  br i1 %143, label %assert_end84, label %assert_fail83, !dbg !15, !prof !16

assert_fail83:                                    ; preds = %assert_end82
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.43, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end84:                                     ; preds = %assert_end82
  %144 = getelementptr inbounds nuw i8, ptr %p_bias, i64 40, !dbg !15
  %145 = load i64, ptr %144, align 8, !dbg !15
  %146 = icmp eq i64 %145, 0, !dbg !15
  br i1 %146, label %assert_end86, label %assert_fail85, !dbg !15, !prof !16

assert_fail85:                                    ; preds = %assert_end84
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.44, ptr nonnull @.str.31, ptr nonnull @.str.13, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end86:                                     ; preds = %assert_end84
  %147 = load i64, ptr %fused_matmul_add_relu.p_output0_shape, align 8, !dbg !15
  %148 = icmp eq i64 %147, 2, !dbg !15
  br i1 %148, label %assert_end88, label %assert_fail87, !dbg !15, !prof !16

assert_fail87:                                    ; preds = %assert_end86
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.45, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.13), !dbg !15
  br label %common.ret, !dbg !15

assert_end88:                                     ; preds = %assert_end86
  %149 = getelementptr inbounds nuw i8, ptr %fused_matmul_add_relu.p_output0_shape, i64 8, !dbg !15
  %150 = load i64, ptr %149, align 8, !dbg !15
  %151 = icmp eq i64 %150, 4, !dbg !15
  br i1 %151, label %assert_end90, label %assert_fail89, !dbg !15, !prof !16

assert_fail89:                                    ; preds = %assert_end88
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.46, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.2), !dbg !15
  br label %common.ret, !dbg !15

assert_end90:                                     ; preds = %assert_end88
  %152 = getelementptr inbounds nuw i8, ptr %p_output0, i64 40, !dbg !15
  %153 = load i64, ptr %152, align 8, !dbg !15
  %154 = icmp eq i64 %153, 0, !dbg !15
  br i1 %154, label %assert_end92, label %assert_fail91, !dbg !15, !prof !16

assert_fail91:                                    ; preds = %assert_end90
  tail call fastcc void @__tvm_set_raised_12(ptr nonnull @.str.15, i32 8, ptr nonnull @.str.36, ptr nonnull @.str.47, ptr nonnull @.str.31, ptr nonnull @.str.14, ptr nonnull @.str.10, ptr nonnull @.str.9), !dbg !15
  br label %common.ret, !dbg !15

assert_end92:                                     ; preds = %assert_end90
  tail call fastcc void @fused_matmul_add_relu_compute_(ptr nonnull %a, ptr nonnull %b, ptr nonnull %bias, ptr nonnull %compute), !dbg !15
  br label %common.ret, !dbg !15
}

; Function Attrs: noinline
define internal fastcc void @__tvm_set_raised_6(ptr %0, i32 range(i32 4, 7) %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7) unnamed_addr #1 {
entry:
  %8 = alloca [6 x ptr], align 8
  store ptr %2, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %3, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %4, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr %5, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr %6, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr %7, ptr %13, align 8
  call void @TVMFFIErrorSetRaisedFromCStrParts(ptr %0, ptr nonnull %8, i32 %1)
  ret void
}

declare void @TVMFFIErrorSetRaisedFromCStrParts(ptr, ptr, i32) local_unnamed_addr

; Function Attrs: noinline
define internal fastcc void @__tvm_set_raised_12(ptr %0, i32 range(i32 7, 9) %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, ptr %7) unnamed_addr #1 {
entry:
  %8 = alloca [12 x ptr], align 8
  store ptr %2, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %3, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store ptr %4, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 24
  store ptr %5, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store ptr @.str.4, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store ptr @.str.5, ptr %13, align 8
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 48
  store ptr %6, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 56
  store ptr %7, ptr %15, align 8
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 64
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %16, i8 0, i64 32, i1 false)
  call void @TVMFFIErrorSetRaisedFromCStrParts(ptr %0, ptr nonnull %8, i32 %1)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #2

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @fused_matmul_add_relu_compute_(ptr noalias readonly align 64 captures(none) %a, ptr noalias readonly align 64 captures(none) %b, ptr noalias readonly align 64 captures(none) %bias, ptr noalias writeonly align 64 captures(none) initializes((0, 32)) %compute) unnamed_addr #3 !dbg !42 {
for_end_i1_1.2.1.1:
    #dbg_value(ptr %a, !46, !DIExpression(), !50)
    #dbg_value(ptr %b, !47, !DIExpression(), !50)
    #dbg_value(ptr %bias, !48, !DIExpression(), !50)
    #dbg_value(ptr %compute, !49, !DIExpression(), !50)
    #dbg_value(i64 0, !51, !DIExpression(), !50)
    #dbg_value(i64 0, !52, !DIExpression(), !50)
    #dbg_value(i64 0, !53, !DIExpression(), !50)
  %0 = load float, ptr %a, align 64, !tbaa !54
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 0, !58, !DIExpression(), !50)
    #dbg_value(i64 0, !59, !DIExpression(), !50)
    #dbg_value(float 0.000000e+00, !60, !DIExpression(), !50)
    #dbg_value(float poison, !60, !DIExpression(), !50)
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 1, !59, !DIExpression(), !50)
    #dbg_value(i64 2, !57, !DIExpression(), !50)
    #dbg_value(i64 1, !53, !DIExpression(), !50)
  %1 = getelementptr inbounds nuw i8, ptr %a, i64 4
  %2 = load float, ptr %1, align 4, !tbaa !54
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 0, !59, !DIExpression(), !50)
  %3 = getelementptr inbounds nuw i8, ptr %b, i64 16, !dbg !50
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 1, !59, !DIExpression(), !50)
    #dbg_value(i64 2, !57, !DIExpression(), !50)
    #dbg_value(i64 2, !53, !DIExpression(), !50)
  %4 = getelementptr inbounds nuw i8, ptr %a, i64 8
  %5 = load float, ptr %4, align 8, !tbaa !54
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 0, !59, !DIExpression(), !50)
  %6 = getelementptr inbounds nuw i8, ptr %b, i64 32, !dbg !50
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 1, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !52, !DIExpression(), !50)
    #dbg_value(i64 0, !53, !DIExpression(), !50)
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 2, !58, !DIExpression(), !50)
    #dbg_value(i64 2, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 3, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !53, !DIExpression(), !50)
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 2, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 3, !59, !DIExpression(), !50)
    #dbg_value(i64 2, !53, !DIExpression(), !50)
    #dbg_value(i64 0, !57, !DIExpression(), !50)
    #dbg_value(i64 2, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !57, !DIExpression(), !50)
    #dbg_value(i64 3, !59, !DIExpression(), !50)
    #dbg_value(i64 2, !57, !DIExpression(), !50)
    #dbg_value(i64 1, !51, !DIExpression(), !50)
    #dbg_value(i64 0, !52, !DIExpression(), !50)
    #dbg_value(i64 0, !53, !DIExpression(), !50)
  %7 = getelementptr inbounds nuw i8, ptr %a, i64 12
  %8 = load float, ptr %7, align 4, !tbaa !54
    #dbg_value(i64 0, !58, !DIExpression(), !50)
    #dbg_value(i64 5, !59, !DIExpression(), !50)
    #dbg_value(i64 1, !53, !DIExpression(), !50)
  %9 = getelementptr inbounds nuw i8, ptr %a, i64 16
  %10 = load float, ptr %9, align 16, !tbaa !54
    #dbg_value(i64 2, !53, !DIExpression(), !50)
  %11 = getelementptr inbounds nuw i8, ptr %a, i64 20
  %12 = load float, ptr %11, align 4, !tbaa !54
    #dbg_value(i64 1, !52, !DIExpression(), !50)
    #dbg_value(i64 2, !58, !DIExpression(), !50)
    #dbg_value(i64 7, !59, !DIExpression(), !50)
    #dbg_value(float poison, !60, !DIExpression(), !50)
    #dbg_value(float poison, !60, !DIExpression(), !50)
    #dbg_value(float poison, !60, !DIExpression(), !50)
    #dbg_value(i64 3, !53, !DIExpression(), !50)
    #dbg_value(i64 2, !52, !DIExpression(), !50)
    #dbg_value(i64 2, !51, !DIExpression(), !50)
    #dbg_value(i64 0, !61, !DIExpression(), !50)
    #dbg_value(i64 0, !62, !DIExpression(), !50)
    #dbg_value(i64 0, !63, !DIExpression(), !50)
    #dbg_value(float poison, !60, !DIExpression(), !50)
    #dbg_value(i64 1, !62, !DIExpression(), !50)
    #dbg_value(i64 1, !63, !DIExpression(), !50)
    #dbg_value(i64 2, !62, !DIExpression(), !50)
    #dbg_value(i64 2, !63, !DIExpression(), !50)
    #dbg_value(i64 3, !62, !DIExpression(), !50)
    #dbg_value(i64 3, !63, !DIExpression(), !50)
    #dbg_value(i64 1, !61, !DIExpression(), !50)
    #dbg_value(i64 0, !62, !DIExpression(), !50)
    #dbg_value(i64 4, !63, !DIExpression(), !50)
    #dbg_value(i64 1, !62, !DIExpression(), !50)
    #dbg_value(i64 5, !63, !DIExpression(), !50)
    #dbg_value(i64 2, !62, !DIExpression(), !50)
    #dbg_value(i64 6, !63, !DIExpression(), !50)
    #dbg_value(i64 3, !62, !DIExpression(), !50)
    #dbg_value(i64 7, !63, !DIExpression(), !50)
    #dbg_value(i64 4, !62, !DIExpression(), !50)
    #dbg_value(i64 2, !61, !DIExpression(), !50)
    #dbg_value(i64 0, !51, !DIExpression(), !50)
    #dbg_value(i64 0, !64, !DIExpression(), !50)
    #dbg_value(i64 0, !65, !DIExpression(), !50)
    #dbg_value(i64 1, !64, !DIExpression(), !50)
    #dbg_value(i64 1, !65, !DIExpression(), !50)
    #dbg_value(i64 2, !64, !DIExpression(), !50)
    #dbg_value(i64 2, !65, !DIExpression(), !50)
    #dbg_value(i64 3, !64, !DIExpression(), !50)
    #dbg_value(i64 3, !65, !DIExpression(), !50)
  %13 = load <4 x float>, ptr %b, align 64, !dbg !50, !tbaa !66
  %14 = load <4 x float>, ptr %3, align 16, !dbg !50, !tbaa !66
  %15 = load <4 x float>, ptr %6, align 32, !dbg !50, !tbaa !66
  %16 = insertelement <4 x float> poison, float %0, i64 0, !dbg !50
  %17 = shufflevector <4 x float> %16, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %18 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %17, <4 x float> %13, <4 x float> zeroinitializer), !dbg !50
  %19 = insertelement <4 x float> poison, float %2, i64 0, !dbg !50
  %20 = shufflevector <4 x float> %19, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %21 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %20, <4 x float> %14, <4 x float> %18), !dbg !50
  %22 = insertelement <4 x float> poison, float %5, i64 0, !dbg !50
  %23 = shufflevector <4 x float> %22, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %24 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %23, <4 x float> %15, <4 x float> %21), !dbg !50
  %25 = load <4 x float>, ptr %bias, align 64, !dbg !50, !tbaa !68
  %26 = fadd <4 x float> %25, %24, !dbg !50
  %27 = fcmp ogt <4 x float> %26, zeroinitializer, !dbg !50
  %28 = select <4 x i1> %27, <4 x float> %26, <4 x float> zeroinitializer, !dbg !50
  store <4 x float> %28, ptr %compute, align 64, !dbg !50, !tbaa !70
    #dbg_value(i64 1, !51, !DIExpression(), !50)
    #dbg_value(i64 0, !64, !DIExpression(), !50)
    #dbg_value(i64 4, !65, !DIExpression(), !50)
  %29 = getelementptr inbounds nuw i8, ptr %compute, i64 16, !dbg !50
    #dbg_value(i64 1, !64, !DIExpression(), !50)
    #dbg_value(i64 5, !65, !DIExpression(), !50)
    #dbg_value(i64 2, !64, !DIExpression(), !50)
    #dbg_value(i64 6, !65, !DIExpression(), !50)
    #dbg_value(i64 3, !64, !DIExpression(), !50)
    #dbg_value(i64 7, !65, !DIExpression(), !50)
  %30 = insertelement <4 x float> poison, float %8, i64 0, !dbg !50
  %31 = shufflevector <4 x float> %30, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %32 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %31, <4 x float> %13, <4 x float> zeroinitializer), !dbg !50
  %33 = insertelement <4 x float> poison, float %10, i64 0, !dbg !50
  %34 = shufflevector <4 x float> %33, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %35 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %34, <4 x float> %14, <4 x float> %32), !dbg !50
  %36 = insertelement <4 x float> poison, float %12, i64 0, !dbg !50
  %37 = shufflevector <4 x float> %36, <4 x float> poison, <4 x i32> zeroinitializer, !dbg !50
  %38 = tail call <4 x float> @llvm.fmuladd.v4f32(<4 x float> %37, <4 x float> %15, <4 x float> %35), !dbg !50
  %39 = fadd <4 x float> %25, %38, !dbg !50
  %40 = fcmp ogt <4 x float> %39, zeroinitializer, !dbg !50
  %41 = select <4 x i1> %40, <4 x float> %39, <4 x float> zeroinitializer, !dbg !50
  store <4 x float> %41, ptr %29, align 16, !dbg !50, !tbaa !70
    #dbg_value(i64 4, !64, !DIExpression(), !50)
    #dbg_value(i64 2, !51, !DIExpression(), !50)
  ret void, !dbg !50
}

define weak dllexport i32 @__tvm_ffi_main(ptr %0, ptr %1, i32 %2, ptr %3) local_unnamed_addr {
entry:
  %4 = tail call i32 @__tvm_ffi_fused_matmul_add_relu(ptr poison, ptr %1, i32 %2, ptr poison), !dbg !15
  ret i32 %4, !dbg !15
}

; Function Attrs: nofree nosync nounwind memory(none)
define weak dso_local half @__truncsfhf2(float %a0) local_unnamed_addr #4 section ".text.tvm.fp16.conv" {
b0:
  %v0 = bitcast float %a0 to i32
  %0 = tail call float @llvm.fabs.f32(float %a0)
  %v1 = bitcast float %0 to i32
  %v2 = add nsw i32 %v1, -947912704
  %v3 = add nsw i32 %v1, -1199570944
  %v4 = icmp ult i32 %v2, %v3
  br i1 %v4, label %b1, label %b5

b1:                                               ; preds = %b0
  %v5 = lshr i32 %v0, 13
  %v7 = add nsw i32 %v5, -114688
  %v8 = and i32 %v0, 8191
  %v9 = icmp samesign ugt i32 %v8, 4096
  br i1 %v9, label %b2, label %b3

b2:                                               ; preds = %b1
  %v10 = add nsw i32 %v5, -114687
  br label %b13

b3:                                               ; preds = %b1
  %v11 = icmp eq i32 %v8, 4096
  br i1 %v11, label %b4, label %b13

b4:                                               ; preds = %b3
  %v13 = and i32 %v5, 1
  %v14 = add nsw i32 %v7, %v13
  br label %b13

b5:                                               ; preds = %b0
  %v15 = icmp samesign ugt i32 %v1, 2139095040
  br i1 %v15, label %b6, label %b7

b6:                                               ; preds = %b5
  %v16 = lshr i32 %v0, 13
  %v17 = and i32 %v16, 511
  %v18 = or disjoint i32 %v17, 32256
  br label %b13

b7:                                               ; preds = %b5
  %v19 = icmp samesign ugt i32 %v1, 1199570943
  br i1 %v19, label %b13, label %b8

b8:                                               ; preds = %b7
  %v20 = icmp samesign ult i32 %v1, 754974720
  br i1 %v20, label %b13, label %b9

b9:                                               ; preds = %b8
  %v21 = lshr i32 %v1, 23
  %v22 = sub nsw i32 113, %v21
  %v23 = and i32 %v0, 8388607
  %v24 = or disjoint i32 %v23, 8388608
  %v25 = add nsw i32 %v21, -81
  %v26 = shl i32 %v24, %v25
  %v27 = icmp ne i32 %v26, 0
  %v28 = lshr i32 %v24, %v22
  %v29 = zext i1 %v27 to i32
  %v30 = lshr i32 %v28, 13
  %v31 = and i32 %v28, 8191
  %v32 = or i32 %v31, %v29
  %v33 = icmp samesign ugt i32 %v32, 4096
  br i1 %v33, label %b10, label %b11

b10:                                              ; preds = %b9
  %v34 = add nuw nsw i32 %v30, 1
  br label %b13

b11:                                              ; preds = %b9
  %v35 = icmp eq i32 %v32, 4096
  br i1 %v35, label %b12, label %b13

b12:                                              ; preds = %b11
  %v36 = and i32 %v30, 1
  %v37 = add nuw nsw i32 %v36, %v30
  br label %b13

b13:                                              ; preds = %b12, %b11, %b10, %b8, %b7, %b6, %b4, %b3, %b2
  %v38 = phi i32 [ %v18, %b6 ], [ %v10, %b2 ], [ %v14, %b4 ], [ %v7, %b3 ], [ 31744, %b7 ], [ 0, %b8 ], [ %v34, %b10 ], [ %v37, %b12 ], [ %v30, %b11 ]
  %v39 = lshr i32 %v0, 16
  %v40 = and i32 %v39, 32768
  %v41 = or i32 %v38, %v40
  %vlast = trunc i32 %v41 to i16
  %vres = bitcast i16 %vlast to half
  ret half %vres
}

; Function Attrs: nofree nosync nounwind memory(none)
define weak dso_local float @__extendhfsf2(half %a0) local_unnamed_addr #4 section ".text.tvm.fp16.conv" {
b0:
  %0 = tail call half @llvm.fabs.f16(half %a0)
  %v1 = bitcast half %0 to i16
  %v2 = zext nneg i16 %v1 to i32
  %v3 = add nsw i16 %v1, -1024
  %v4 = icmp ult i16 %v3, 30720
  br i1 %v4, label %b1, label %b2

b1:                                               ; preds = %b0
  %v5 = shl nuw nsw i32 %v2, 13
  %v6 = add nuw nsw i32 %v5, 939524096
  br label %b6

b2:                                               ; preds = %b0
  %v7 = icmp samesign ugt i16 %v1, 31743
  br i1 %v7, label %b3, label %b4

b3:                                               ; preds = %b2
  %v8 = shl nuw nsw i32 %v2, 13
  %v9 = or i32 %v8, 2139095040
  br label %b6

b4:                                               ; preds = %b2
  %v10 = icmp eq i16 %v1, 0
  br i1 %v10, label %b6, label %b5

b5:                                               ; preds = %b4
  %v11 = icmp samesign ult i16 %v1, 256
  %v12 = lshr i32 %v2, 8
  %v13 = select i1 %v11, i32 %v2, i32 %v12
  %v14 = select i1 %v11, i32 32, i32 24
  %v15 = icmp samesign ult i32 %v13, 16
  %v16 = lshr i32 %v13, 4
  %v17 = add nsw i32 %v14, -4
  %v18 = select i1 %v15, i32 %v13, i32 %v16
  %v19 = select i1 %v15, i32 %v14, i32 %v17
  %v20 = icmp samesign ult i32 %v18, 4
  %v21 = lshr i32 %v18, 2
  %v22 = add nsw i32 %v19, -2
  %v23 = select i1 %v20, i32 %v18, i32 %v21
  %v24 = select i1 %v20, i32 %v19, i32 %v22
  %v25 = icmp samesign ult i32 %v23, 2
  %v26 = sub nsw i32 0, %v23
  %v27 = select i1 %v25, i32 %v26, i32 -2
  %v28 = add nsw i32 %v27, %v24
  %v29 = add nsw i32 %v28, -8
  %v30 = shl i32 %v2, %v29
  %v31 = xor i32 %v30, 8388608
  %v32 = shl i32 %v28, 23
  %v33 = sub i32 1124073472, %v32
  %v34 = or i32 %v31, %v33
  br label %b6

b6:                                               ; preds = %b5, %b4, %b3, %b1
  %v35 = phi i32 [ %v6, %b1 ], [ %v9, %b3 ], [ %v34, %b5 ], [ 0, %b4 ]
  %vinp = bitcast half %a0 to i16
  %v36 = and i16 %vinp, -32768
  %v37 = zext i16 %v36 to i32
  %v38 = shl nuw i32 %v37, 16
  %v39 = or i32 %v35, %v38
  %v40 = bitcast i32 %v39 to float
  ret float %v40
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.fabs.f16(half) #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fmuladd.v4f32(<4 x float>, <4 x float>, <4 x float>) #5

attributes #0 = { "target-cpu"="generic" }
attributes #1 = { noinline }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #3 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "target-cpu"="generic" }
attributes #4 = { nofree nosync nounwind memory(none) "target-cpu"="generic" "target-features" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: write) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "TVM", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "IRModule.CodeGenLLVM", directory: ".")
!2 = !{i32 2, !"tvm_target", !"{\22kind\22:\22llvm\22,\22mtriple\22:\22x86_64-conda-linux-gnu\22}"}
!3 = !{i32 4, !"Debug Info Version", i32 3}
!4 = !{i32 4, !"Dwarf Version", i32 4}
!5 = distinct !DISubprogram(name: "__tvm_ffi_fused_matmul_add_relu", scope: !1, file: !1, type: !6, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !10)
!6 = !DISubroutineType(types: !7)
!7 = !{!8, !9, !9, !8, !9}
!8 = !DIBasicType(name: "int32", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null)
!10 = !{!11, !12, !13, !14}
!11 = !DILocalVariable(name: "self_handle", arg: 1, scope: !5, file: !1, type: !9)
!12 = !DILocalVariable(name: "args", arg: 2, scope: !5, file: !1, type: !9)
!13 = !DILocalVariable(name: "num_args", arg: 3, scope: !5, file: !1, type: !8)
!14 = !DILocalVariable(name: "result", arg: 4, scope: !5, file: !1, type: !9)
!15 = !DILocation(line: 0, scope: !5)
!16 = !{!"branch_weights", i32 1048576, i32 1}
!17 = !{!"branch_weights", i32 1, i32 1048576}
!18 = !DILocalVariable(name: "p_a.type_index", scope: !5, file: !1, type: !8)
!19 = !{!"branch_weights", i32 1, i32 349525, i32 349525, i32 349525}
!20 = !DILocalVariable(name: "p_a", scope: !5, file: !1, type: !9)
!21 = !DILocalVariable(name: "p_b.type_index", scope: !5, file: !1, type: !8)
!22 = !DILocalVariable(name: "p_b", scope: !5, file: !1, type: !9)
!23 = !DILocalVariable(name: "p_bias.type_index", scope: !5, file: !1, type: !8)
!24 = !DILocalVariable(name: "p_bias", scope: !5, file: !1, type: !9)
!25 = !DILocalVariable(name: "p_output0.type_index", scope: !5, file: !1, type: !8)
!26 = !DILocalVariable(name: "p_output0", scope: !5, file: !1, type: !9)
!27 = !DILocalVariable(name: "fused_matmul_add_relu.p_a_shape", scope: !5, file: !1, type: !9)
!28 = !DILocalVariable(name: "fused_matmul_add_relu.p_a_strides", scope: !5, file: !1, type: !9)
!29 = !DILocalVariable(name: "dev_id", scope: !5, file: !1, type: !8)
!30 = !DILocalVariable(name: "a", scope: !5, file: !1, type: !31)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32)
!32 = !DIBasicType(name: "float32", size: 32, encoding: DW_ATE_float)
!33 = !DILocalVariable(name: "fused_matmul_add_relu.p_b_shape", scope: !5, file: !1, type: !9)
!34 = !DILocalVariable(name: "fused_matmul_add_relu.p_b_strides", scope: !5, file: !1, type: !9)
!35 = !DILocalVariable(name: "b", scope: !5, file: !1, type: !31)
!36 = !DILocalVariable(name: "fused_matmul_add_relu.p_bias_shape", scope: !5, file: !1, type: !9)
!37 = !DILocalVariable(name: "fused_matmul_add_relu.p_bias_strides", scope: !5, file: !1, type: !9)
!38 = !DILocalVariable(name: "bias", scope: !5, file: !1, type: !31)
!39 = !DILocalVariable(name: "fused_matmul_add_relu.p_output0_shape", scope: !5, file: !1, type: !9)
!40 = !DILocalVariable(name: "fused_matmul_add_relu.p_output0_strides", scope: !5, file: !1, type: !9)
!41 = !DILocalVariable(name: "compute", scope: !5, file: !1, type: !31)
!42 = distinct !DISubprogram(name: "fused_matmul_add_relu_compute_", scope: !1, file: !1, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !45)
!43 = !DISubroutineType(cc: DW_CC_nocall, types: !44)
!44 = !{!8, !31, !31, !31, !31}
!45 = !{!46, !47, !48, !49}
!46 = !DILocalVariable(name: "a", arg: 1, scope: !42, file: !1, type: !31)
!47 = !DILocalVariable(name: "b", arg: 2, scope: !42, file: !1, type: !31)
!48 = !DILocalVariable(name: "bias", arg: 3, scope: !42, file: !1, type: !31)
!49 = !DILocalVariable(name: "compute", arg: 4, scope: !42, file: !1, type: !31)
!50 = !DILocation(line: 0, scope: !42)
!51 = !DILocalVariable(name: "i0", scope: !42, file: !1, type: !8)
!52 = !DILocalVariable(name: "i1_0", scope: !42, file: !1, type: !8)
!53 = !DILocalVariable(name: "k", scope: !42, file: !1, type: !8)
!54 = !{!55, !55, i64 0}
!55 = !{!"0x211c2ad0", !56, i64 0}
!56 = !{!"tvm-tbaa"}
!57 = !DILocalVariable(name: "i1_1", scope: !42, file: !1, type: !8)
!58 = !DILocalVariable(name: "cse_v1", scope: !42, file: !1, type: !8)
!59 = !DILocalVariable(name: "cse_v4", scope: !42, file: !1, type: !8)
!60 = !DILocalVariable(name: "matmul", scope: !42, file: !1, type: !31)
!61 = !DILocalVariable(name: "ax0", scope: !42, file: !1, type: !8)
!62 = !DILocalVariable(name: "ax1", scope: !42, file: !1, type: !8)
!63 = !DILocalVariable(name: "cse_v2", scope: !42, file: !1, type: !8)
!64 = !DILocalVariable(name: "i1", scope: !42, file: !1, type: !8)
!65 = !DILocalVariable(name: "cse_v3", scope: !42, file: !1, type: !8)
!66 = !{!67, !67, i64 0}
!67 = !{!"0x211c2870", !56, i64 0}
!68 = !{!69, !69, i64 0}
!69 = !{!"0x211c27c0", !56, i64 0}
!70 = !{!71, !71, i64 0}
!71 = !{!"0x211c2700", !56, i64 0}
