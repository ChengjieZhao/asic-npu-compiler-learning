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
  %1 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 8) to i64)), !dbg !10
  %2 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %1, 0, !dbg !10
  %3 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %2, ptr %1, 1, !dbg !10
  %4 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %3, i64 0, 2, !dbg !10
  %5 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %4, i64 2, 3, 0, !dbg !10
  %6 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %5, i64 4, 3, 1, !dbg !10
  %7 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %6, i64 4, 4, 0, !dbg !10
  %8 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %7, i64 1, 4, 1, !dbg !10
  %9 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 8) to i64)), !dbg !11
  %10 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %9, 0, !dbg !11
  %11 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %10, ptr %9, 1, !dbg !11
  %12 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %11, i64 0, 2, !dbg !11
  %13 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %12, i64 2, 3, 0, !dbg !11
  %14 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %13, i64 4, 3, 1, !dbg !11
  %15 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %14, i64 4, 4, 0, !dbg !11
  %16 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %15, i64 1, 4, 1, !dbg !11
  %17 = call ptr @malloc(i64 ptrtoint (ptr getelementptr (double, ptr null, i64 8) to i64)), !dbg !12
  %18 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } undef, ptr %17, 0, !dbg !12
  %19 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %18, ptr %17, 1, !dbg !12
  %20 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %19, i64 0, 2, !dbg !12
  %21 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %20, i64 2, 3, 0, !dbg !12
  %22 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %21, i64 4, 3, 1, !dbg !12
  %23 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %22, i64 4, 4, 0, !dbg !12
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
  store double 7.000000e+00, ptr %32, align 8, !dbg !12
  %33 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %34 = getelementptr double, ptr %33, i64 4, !dbg !12
  store double 4.000000e+00, ptr %34, align 8, !dbg !12
  %35 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %36 = getelementptr double, ptr %35, i64 5, !dbg !12
  store double 5.000000e+00, ptr %36, align 8, !dbg !12
  %37 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %38 = getelementptr double, ptr %37, i64 6, !dbg !12
  store double 6.000000e+00, ptr %38, align 8, !dbg !12
  %39 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !12
  %40 = getelementptr double, ptr %39, i64 7, !dbg !12
  store double 8.000000e+00, ptr %40, align 8, !dbg !12
  %41 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %42 = getelementptr double, ptr %41, i64 0, !dbg !11
  store double 1.000000e+01, ptr %42, align 8, !dbg !11
  %43 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %44 = getelementptr double, ptr %43, i64 1, !dbg !11
  store double 2.000000e+01, ptr %44, align 8, !dbg !11
  %45 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %46 = getelementptr double, ptr %45, i64 2, !dbg !11
  store double 3.000000e+01, ptr %46, align 8, !dbg !11
  %47 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %48 = getelementptr double, ptr %47, i64 3, !dbg !11
  store double 7.000000e+01, ptr %48, align 8, !dbg !11
  %49 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %50 = getelementptr double, ptr %49, i64 4, !dbg !11
  store double 4.000000e+01, ptr %50, align 8, !dbg !11
  %51 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %52 = getelementptr double, ptr %51, i64 5, !dbg !11
  store double 5.000000e+01, ptr %52, align 8, !dbg !11
  %53 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %54 = getelementptr double, ptr %53, i64 6, !dbg !11
  store double 6.000000e+01, ptr %54, align 8, !dbg !11
  %55 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !11
  %56 = getelementptr double, ptr %55, i64 7, !dbg !11
  store double 8.000000e+01, ptr %56, align 8, !dbg !11
  br label %57, !dbg !10

57:                                               ; preds = %81, %0
  %58 = phi i64 [ 0, %0 ], [ %82, %81 ]
  %59 = icmp slt i64 %58, 2, !dbg !10
  br i1 %59, label %60, label %83, !dbg !10

60:                                               ; preds = %57
  br label %61, !dbg !10

61:                                               ; preds = %64, %60
  %62 = phi i64 [ 0, %60 ], [ %80, %64 ]
  %63 = icmp slt i64 %62, 4, !dbg !10
  br i1 %63, label %64, label %81, !dbg !10

64:                                               ; preds = %61
  %65 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 1, !dbg !10
  %66 = mul i64 %58, 4, !dbg !10
  %67 = add i64 %66, %62, !dbg !10
  %68 = getelementptr double, ptr %65, i64 %67, !dbg !10
  %69 = load double, ptr %68, align 8, !dbg !10
  %70 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 1, !dbg !10
  %71 = mul i64 %58, 4, !dbg !10
  %72 = add i64 %71, %62, !dbg !10
  %73 = getelementptr double, ptr %70, i64 %72, !dbg !10
  %74 = load double, ptr %73, align 8, !dbg !10
  %75 = fadd double %69, %74, !dbg !10
  %76 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 1, !dbg !10
  %77 = mul i64 %58, 4, !dbg !10
  %78 = add i64 %77, %62, !dbg !10
  %79 = getelementptr double, ptr %76, i64 %78, !dbg !10
  store double %75, ptr %79, align 8, !dbg !10
  %80 = add i64 %62, 1, !dbg !10
  br label %61, !dbg !10

81:                                               ; preds = %61
  %82 = add i64 %58, 1, !dbg !10
  br label %57, !dbg !10

83:                                               ; preds = %57
  br label %84, !dbg !13

84:                                               ; preds = %99, %83
  %85 = phi i64 [ 0, %83 ], [ %101, %99 ]
  %86 = icmp slt i64 %85, 2, !dbg !13
  br i1 %86, label %87, label %102, !dbg !13

87:                                               ; preds = %84
  br label %88, !dbg !13

88:                                               ; preds = %91, %87
  %89 = phi i64 [ 0, %87 ], [ %98, %91 ]
  %90 = icmp slt i64 %89, 4, !dbg !13
  br i1 %90, label %91, label %99, !dbg !13

91:                                               ; preds = %88
  %92 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 1, !dbg !13
  %93 = mul i64 %85, 4, !dbg !13
  %94 = add i64 %93, %89, !dbg !13
  %95 = getelementptr double, ptr %92, i64 %94, !dbg !13
  %96 = load double, ptr %95, align 8, !dbg !13
  %97 = call i32 (ptr, ...) @printf(ptr @frmt_spec, double %96), !dbg !13
  %98 = add i64 %89, 1, !dbg !13
  br label %88, !dbg !13

99:                                               ; preds = %88
  %100 = call i32 (ptr, ...) @printf(ptr @nl), !dbg !13
  %101 = add i64 %85, 1, !dbg !13
  br label %84, !dbg !13

102:                                              ; preds = %84
  %103 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %24, 0, !dbg !12
  call void @free(ptr %103), !dbg !12
  %104 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %16, 0, !dbg !11
  call void @free(ptr %104), !dbg !11
  %105 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %8, 0, !dbg !10
  call void @free(ptr %105), !dbg !10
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
!9 = !DIFile(filename: "add_2x4.toy", directory: "experiments/03_shape")
!10 = !DILocation(line: 8, column: 16, scope: !8)
!11 = !DILocation(line: 7, column: 11, scope: !8)
!12 = !DILocation(line: 6, column: 11, scope: !8)
!13 = !DILocation(line: 9, column: 3, scope: !8)
!14 = !DILocation(line: 5, column: 1, scope: !8)
