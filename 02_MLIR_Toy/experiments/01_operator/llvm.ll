; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@nl = internal constant [2 x i8] c"\0A\00"
@frmt_spec = internal constant [4 x i8] c"%f \00"

declare !dbg !3 void @free(ptr)

declare !dbg !6 i32 @printf(ptr, ...)

declare !dbg !7 ptr @malloc(i64)

define void @main() !dbg !8 {
  %1 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 6) to i64)), !dbg !10
  %2 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %1, 0, !dbg !10
  %3 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %2, ptr %1, 1, !dbg !10
  %4 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %3, i64 0, 2, !dbg !10
  %5 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, i64 2, 3, 0, !dbg !10
  %6 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %5, i64 3, 3, 1, !dbg !10
  %7 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %6, i64 3, 4, 0, !dbg !10
  %8 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %7, i64 1, 4, 1, !dbg !10
  %9 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 6) to i64)), !dbg !11
  %10 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %9, 0, !dbg !11
  %11 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %10, ptr %9, 1, !dbg !11
  %12 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %11, i64 0, 2, !dbg !11
  %13 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, i64 2, 3, 0, !dbg !11
  %14 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %13, i64 3, 3, 1, !dbg !11
  %15 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %14, i64 3, 4, 0, !dbg !11
  %16 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %15, i64 1, 4, 1, !dbg !11
  %17 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 6) to i64)), !dbg !12
  %18 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %17, 0, !dbg !12
  %19 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %18, ptr %17, 1, !dbg !12
  %20 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %19, i64 0, 2, !dbg !12
  %21 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, i64 2, 3, 0, !dbg !12
  %22 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %21, i64 3, 3, 1, !dbg !12
  %23 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %22, i64 3, 4, 0, !dbg !12
  %24 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %23, i64 1, 4, 1, !dbg !12
  %25 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %26 = getelementptr double, ptr %25, i64 0, !dbg !12
  store double 1.000000e+00, ptr %26, align 8, !dbg !12
  %27 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %28 = getelementptr double, ptr %27, i64 1, !dbg !12
  store double 2.000000e+00, ptr %28, align 8, !dbg !12
  %29 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %30 = getelementptr double, ptr %29, i64 2, !dbg !12
  store double 3.000000e+00, ptr %30, align 8, !dbg !12
  %31 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %32 = getelementptr double, ptr %31, i64 3, !dbg !12
  store double 4.000000e+00, ptr %32, align 8, !dbg !12
  %33 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %34 = getelementptr double, ptr %33, i64 4, !dbg !12
  store double 5.000000e+00, ptr %34, align 8, !dbg !12
  %35 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %36 = getelementptr double, ptr %35, i64 5, !dbg !12
  store double 6.000000e+00, ptr %36, align 8, !dbg !12
  %37 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %38 = getelementptr double, ptr %37, i64 0, !dbg !11
  store double 1.000000e+01, ptr %38, align 8, !dbg !11
  %39 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %40 = getelementptr double, ptr %39, i64 1, !dbg !11
  store double 2.000000e+01, ptr %40, align 8, !dbg !11
  %41 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %42 = getelementptr double, ptr %41, i64 2, !dbg !11
  store double 3.000000e+01, ptr %42, align 8, !dbg !11
  %43 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %44 = getelementptr double, ptr %43, i64 3, !dbg !11
  store double 4.000000e+01, ptr %44, align 8, !dbg !11
  %45 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %46 = getelementptr double, ptr %45, i64 4, !dbg !11
  store double 5.000000e+01, ptr %46, align 8, !dbg !11
  %47 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %48 = getelementptr double, ptr %47, i64 5, !dbg !11
  store double 6.000000e+01, ptr %48, align 8, !dbg !11
  br label %49, !dbg !10

49:                                               ; preds = %73, %0
  %50 = phi i64 [ 0, %0 ], [ %74, %73 ]
  %51 = icmp slt i64 %50, 2, !dbg !10
  br i1 %51, label %52, label %75, !dbg !10

52:                                               ; preds = %49
  br label %53, !dbg !10

53:                                               ; preds = %56, %52
  %54 = phi i64 [ 0, %52 ], [ %72, %56 ]
  %55 = icmp slt i64 %54, 3, !dbg !10
  br i1 %55, label %56, label %73, !dbg !10

56:                                               ; preds = %53
  %57 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !10
  %58 = mul i64 %50, 3, !dbg !10
  %59 = add i64 %58, %54, !dbg !10
  %60 = getelementptr double, ptr %57, i64 %59, !dbg !10
  %61 = load double, ptr %60, align 8, !dbg !10
  %62 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !10
  %63 = mul i64 %50, 3, !dbg !10
  %64 = add i64 %63, %54, !dbg !10
  %65 = getelementptr double, ptr %62, i64 %64, !dbg !10
  %66 = load double, ptr %65, align 8, !dbg !10
  %67 = fadd double %61, %66, !dbg !10
  %68 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 1, !dbg !10
  %69 = mul i64 %50, 3, !dbg !10
  %70 = add i64 %69, %54, !dbg !10
  %71 = getelementptr double, ptr %68, i64 %70, !dbg !10
  store double %67, ptr %71, align 8, !dbg !10
  %72 = add i64 %54, 1, !dbg !10
  br label %53, !dbg !10

73:                                               ; preds = %53
  %74 = add i64 %50, 1, !dbg !10
  br label %49, !dbg !10

75:                                               ; preds = %49
  br label %76, !dbg !13

76:                                               ; preds = %91, %75
  %77 = phi i64 [ 0, %75 ], [ %93, %91 ]
  %78 = icmp slt i64 %77, 2, !dbg !13
  br i1 %78, label %79, label %94, !dbg !13

79:                                               ; preds = %76
  br label %80, !dbg !13

80:                                               ; preds = %83, %79
  %81 = phi i64 [ 0, %79 ], [ %90, %83 ]
  %82 = icmp slt i64 %81, 3, !dbg !13
  br i1 %82, label %83, label %91, !dbg !13

83:                                               ; preds = %80
  %84 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 1, !dbg !13
  %85 = mul i64 %77, 3, !dbg !13
  %86 = add i64 %85, %81, !dbg !13
  %87 = getelementptr double, ptr %84, i64 %86, !dbg !13
  %88 = load double, ptr %87, align 8, !dbg !13
  %89 = call i32 (ptr, ...) @printf(ptr @frmt_spec, double %88), !dbg !13
  %90 = add i64 %81, 1, !dbg !13
  br label %80, !dbg !13

91:                                               ; preds = %80
  %92 = call i32 (ptr, ...) @printf(ptr @nl), !dbg !13
  %93 = add i64 %77, 1, !dbg !13
  br label %76, !dbg !13

94:                                               ; preds = %76
  %95 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 0, !dbg !12
  call void @free(ptr %95), !dbg !12
  %96 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 0, !dbg !11
  call void @free(ptr %96), !dbg !11
  %97 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 0, !dbg !10
  call void @free(ptr %97), !dbg !10
  ret void, !dbg !14
}

!llvm.module.flags = !{!0}
!llvm.dbg.cu = !{!1}

!0 = !{i32 2, !"Debug Info Version", i32 3}
!1 = distinct !DICompileUnit(language: DW_LANG_C, file: !2, producer: "MLIR", isOptimized: true, runtimeVersion: 0, emissionKind: LineTablesOnly)
!2 = !DIFile(filename: "<unknown>", directory: "")
!3 = !DISubprogram(name: "free", linkageName: "free", scope: !2, file: !2, line: 1, type: !4, scopeLine: 1, spFlags: DISPFlagOptimized)
!4 = !DISubroutineType(cc: DW_CC_normal, types: !5)
!5 = !{}
!6 = !DISubprogram(name: "printf", linkageName: "printf", scope: !2, file: !2, line: 1, type: !4, scopeLine: 1, spFlags: DISPFlagOptimized)
!7 = !DISubprogram(name: "malloc", linkageName: "malloc", scope: !2, file: !2, line: 1, type: !4, scopeLine: 1, spFlags: DISPFlagOptimized)
!8 = distinct !DISubprogram(name: "main", linkageName: "main", scope: !9, file: !9, line: 5, type: !4, scopeLine: 1, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !1)
!9 = !DIFile(filename: "add.toy", directory: "experiments/01_operator")
!10 = !DILocation(line: 8, column: 16, scope: !8)
!11 = !DILocation(line: 7, column: 11, scope: !8)
!12 = !DILocation(line: 6, column: 11, scope: !8)
!13 = !DILocation(line: 9, column: 3, scope: !8)
!14 = !DILocation(line: 5, column: 1, scope: !8)
