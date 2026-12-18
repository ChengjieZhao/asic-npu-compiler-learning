module {
  llvm.func @free(!llvm.ptr)
  llvm.mlir.global internal constant @nl("\0A\00") {addr_space = 0 : i32}
  llvm.mlir.global internal constant @frmt_spec("%f \00") {addr_space = 0 : i32}
  llvm.func @printf(!llvm.ptr, ...) -> i32
  llvm.func @malloc(i64) -> !llvm.ptr
  llvm.func @main() {
    %0 = llvm.mlir.constant(6.000000e+01 : f64) : f64
    %1 = llvm.mlir.constant(5.000000e+01 : f64) : f64
    %2 = llvm.mlir.constant(4.000000e+01 : f64) : f64
    %3 = llvm.mlir.constant(3.000000e+01 : f64) : f64
    %4 = llvm.mlir.constant(2.000000e+01 : f64) : f64
    %5 = llvm.mlir.constant(1.000000e+01 : f64) : f64
    %6 = llvm.mlir.constant(6.000000e+00 : f64) : f64
    %7 = llvm.mlir.constant(5.000000e+00 : f64) : f64
    %8 = llvm.mlir.constant(4.000000e+00 : f64) : f64
    %9 = llvm.mlir.constant(3.000000e+00 : f64) : f64
    %10 = llvm.mlir.constant(2.000000e+00 : f64) : f64
    %11 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %12 = llvm.mlir.constant(2 : index) : i64
    %13 = llvm.mlir.constant(3 : index) : i64
    %14 = llvm.mlir.constant(1 : index) : i64
    %15 = llvm.mlir.constant(6 : index) : i64
    %16 = llvm.mlir.zero : !llvm.ptr
    %17 = llvm.getelementptr %16[%15] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %18 = llvm.ptrtoint %17 : !llvm.ptr to i64
    %19 = llvm.call @malloc(%18) : (i64) -> !llvm.ptr
    %20 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %21 = llvm.insertvalue %19, %20[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %22 = llvm.insertvalue %19, %21[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %23 = llvm.mlir.constant(0 : index) : i64
    %24 = llvm.insertvalue %23, %22[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %25 = llvm.insertvalue %12, %24[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %26 = llvm.insertvalue %13, %25[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %27 = llvm.insertvalue %13, %26[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %28 = llvm.insertvalue %14, %27[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %29 = llvm.mlir.constant(2 : index) : i64
    %30 = llvm.mlir.constant(3 : index) : i64
    %31 = llvm.mlir.constant(1 : index) : i64
    %32 = llvm.mlir.constant(6 : index) : i64
    %33 = llvm.mlir.zero : !llvm.ptr
    %34 = llvm.getelementptr %33[%32] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %35 = llvm.ptrtoint %34 : !llvm.ptr to i64
    %36 = llvm.call @malloc(%35) : (i64) -> !llvm.ptr
    %37 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %38 = llvm.insertvalue %36, %37[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %39 = llvm.insertvalue %36, %38[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %40 = llvm.mlir.constant(0 : index) : i64
    %41 = llvm.insertvalue %40, %39[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %42 = llvm.insertvalue %29, %41[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %43 = llvm.insertvalue %30, %42[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %44 = llvm.insertvalue %30, %43[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %45 = llvm.insertvalue %31, %44[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %46 = llvm.mlir.constant(2 : index) : i64
    %47 = llvm.mlir.constant(3 : index) : i64
    %48 = llvm.mlir.constant(1 : index) : i64
    %49 = llvm.mlir.constant(6 : index) : i64
    %50 = llvm.mlir.zero : !llvm.ptr
    %51 = llvm.getelementptr %50[%49] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %52 = llvm.ptrtoint %51 : !llvm.ptr to i64
    %53 = llvm.call @malloc(%52) : (i64) -> !llvm.ptr
    %54 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %55 = llvm.insertvalue %53, %54[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %56 = llvm.insertvalue %53, %55[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %57 = llvm.mlir.constant(0 : index) : i64
    %58 = llvm.insertvalue %57, %56[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %59 = llvm.insertvalue %46, %58[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %60 = llvm.insertvalue %47, %59[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %61 = llvm.insertvalue %47, %60[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %62 = llvm.insertvalue %48, %61[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %63 = llvm.mlir.constant(0 : index) : i64
    %64 = llvm.mlir.constant(0 : index) : i64
    %65 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %66 = llvm.mlir.constant(3 : index) : i64
    %67 = llvm.mul %63, %66 : i64
    %68 = llvm.add %67, %64 : i64
    %69 = llvm.getelementptr %65[%68] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %11, %69 : f64, !llvm.ptr
    %70 = llvm.mlir.constant(0 : index) : i64
    %71 = llvm.mlir.constant(1 : index) : i64
    %72 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %73 = llvm.mlir.constant(3 : index) : i64
    %74 = llvm.mul %70, %73 : i64
    %75 = llvm.add %74, %71 : i64
    %76 = llvm.getelementptr %72[%75] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %10, %76 : f64, !llvm.ptr
    %77 = llvm.mlir.constant(0 : index) : i64
    %78 = llvm.mlir.constant(2 : index) : i64
    %79 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %80 = llvm.mlir.constant(3 : index) : i64
    %81 = llvm.mul %77, %80 : i64
    %82 = llvm.add %81, %78 : i64
    %83 = llvm.getelementptr %79[%82] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %83 : f64, !llvm.ptr
    %84 = llvm.mlir.constant(1 : index) : i64
    %85 = llvm.mlir.constant(0 : index) : i64
    %86 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %87 = llvm.mlir.constant(3 : index) : i64
    %88 = llvm.mul %84, %87 : i64
    %89 = llvm.add %88, %85 : i64
    %90 = llvm.getelementptr %86[%89] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %8, %90 : f64, !llvm.ptr
    %91 = llvm.mlir.constant(1 : index) : i64
    %92 = llvm.mlir.constant(1 : index) : i64
    %93 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %94 = llvm.mlir.constant(3 : index) : i64
    %95 = llvm.mul %91, %94 : i64
    %96 = llvm.add %95, %92 : i64
    %97 = llvm.getelementptr %93[%96] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %7, %97 : f64, !llvm.ptr
    %98 = llvm.mlir.constant(1 : index) : i64
    %99 = llvm.mlir.constant(2 : index) : i64
    %100 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %101 = llvm.mlir.constant(3 : index) : i64
    %102 = llvm.mul %98, %101 : i64
    %103 = llvm.add %102, %99 : i64
    %104 = llvm.getelementptr %100[%103] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %6, %104 : f64, !llvm.ptr
    %105 = llvm.mlir.constant(0 : index) : i64
    %106 = llvm.mlir.constant(0 : index) : i64
    %107 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %108 = llvm.mlir.constant(3 : index) : i64
    %109 = llvm.mul %105, %108 : i64
    %110 = llvm.add %109, %106 : i64
    %111 = llvm.getelementptr %107[%110] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %5, %111 : f64, !llvm.ptr
    %112 = llvm.mlir.constant(0 : index) : i64
    %113 = llvm.mlir.constant(1 : index) : i64
    %114 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %115 = llvm.mlir.constant(3 : index) : i64
    %116 = llvm.mul %112, %115 : i64
    %117 = llvm.add %116, %113 : i64
    %118 = llvm.getelementptr %114[%117] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %4, %118 : f64, !llvm.ptr
    %119 = llvm.mlir.constant(0 : index) : i64
    %120 = llvm.mlir.constant(2 : index) : i64
    %121 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %122 = llvm.mlir.constant(3 : index) : i64
    %123 = llvm.mul %119, %122 : i64
    %124 = llvm.add %123, %120 : i64
    %125 = llvm.getelementptr %121[%124] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %3, %125 : f64, !llvm.ptr
    %126 = llvm.mlir.constant(1 : index) : i64
    %127 = llvm.mlir.constant(0 : index) : i64
    %128 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %129 = llvm.mlir.constant(3 : index) : i64
    %130 = llvm.mul %126, %129 : i64
    %131 = llvm.add %130, %127 : i64
    %132 = llvm.getelementptr %128[%131] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %2, %132 : f64, !llvm.ptr
    %133 = llvm.mlir.constant(1 : index) : i64
    %134 = llvm.mlir.constant(1 : index) : i64
    %135 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %136 = llvm.mlir.constant(3 : index) : i64
    %137 = llvm.mul %133, %136 : i64
    %138 = llvm.add %137, %134 : i64
    %139 = llvm.getelementptr %135[%138] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %1, %139 : f64, !llvm.ptr
    %140 = llvm.mlir.constant(1 : index) : i64
    %141 = llvm.mlir.constant(2 : index) : i64
    %142 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %143 = llvm.mlir.constant(3 : index) : i64
    %144 = llvm.mul %140, %143 : i64
    %145 = llvm.add %144, %141 : i64
    %146 = llvm.getelementptr %142[%145] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %0, %146 : f64, !llvm.ptr
    %147 = llvm.mlir.constant(0 : index) : i64
    %148 = llvm.mlir.constant(2 : index) : i64
    %149 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb1(%147 : i64)
  ^bb1(%150: i64):  // 2 preds: ^bb0, ^bb5
    %151 = llvm.icmp "slt" %150, %148 : i64
    llvm.cond_br %151, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %152 = llvm.mlir.constant(0 : index) : i64
    %153 = llvm.mlir.constant(3 : index) : i64
    %154 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb3(%152 : i64)
  ^bb3(%155: i64):  // 2 preds: ^bb2, ^bb4
    %156 = llvm.icmp "slt" %155, %153 : i64
    llvm.cond_br %156, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %157 = llvm.extractvalue %62[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %158 = llvm.mlir.constant(3 : index) : i64
    %159 = llvm.mul %150, %158 : i64
    %160 = llvm.add %159, %155 : i64
    %161 = llvm.getelementptr %157[%160] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %162 = llvm.load %161 : !llvm.ptr -> f64
    %163 = llvm.extractvalue %45[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %164 = llvm.mlir.constant(3 : index) : i64
    %165 = llvm.mul %150, %164 : i64
    %166 = llvm.add %165, %155 : i64
    %167 = llvm.getelementptr %163[%166] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %168 = llvm.load %167 : !llvm.ptr -> f64
    %169 = llvm.fmul %162, %168  : f64
    %170 = llvm.extractvalue %28[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %171 = llvm.mlir.constant(3 : index) : i64
    %172 = llvm.mul %150, %171 : i64
    %173 = llvm.add %172, %155 : i64
    %174 = llvm.getelementptr %170[%173] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %169, %174 : f64, !llvm.ptr
    %175 = llvm.add %155, %154 : i64
    llvm.br ^bb3(%175 : i64)
  ^bb5:  // pred: ^bb3
    %176 = llvm.add %150, %149 : i64
    llvm.br ^bb1(%176 : i64)
  ^bb6:  // pred: ^bb1
    %177 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %178 = llvm.mlir.constant(0 : index) : i64
    %179 = llvm.getelementptr %177[%178, %178] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %180 = llvm.mlir.addressof @nl : !llvm.ptr
    %181 = llvm.mlir.constant(0 : index) : i64
    %182 = llvm.getelementptr %180[%181, %181] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %183 = llvm.mlir.constant(0 : index) : i64
    %184 = llvm.mlir.constant(2 : index) : i64
    %185 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb7(%183 : i64)
  ^bb7(%186: i64):  // 2 preds: ^bb6, ^bb11
    %187 = llvm.icmp "slt" %186, %184 : i64
    llvm.cond_br %187, ^bb8, ^bb12
  ^bb8:  // pred: ^bb7
    %188 = llvm.mlir.constant(0 : index) : i64
    %189 = llvm.mlir.constant(3 : index) : i64
    %190 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb9(%188 : i64)
  ^bb9(%191: i64):  // 2 preds: ^bb8, ^bb10
    %192 = llvm.icmp "slt" %191, %189 : i64
    llvm.cond_br %192, ^bb10, ^bb11
  ^bb10:  // pred: ^bb9
    %193 = llvm.extractvalue %28[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %194 = llvm.mlir.constant(3 : index) : i64
    %195 = llvm.mul %186, %194 : i64
    %196 = llvm.add %195, %191 : i64
    %197 = llvm.getelementptr %193[%196] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %198 = llvm.load %197 : !llvm.ptr -> f64
    %199 = llvm.call @printf(%179, %198) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %200 = llvm.add %191, %190 : i64
    llvm.br ^bb9(%200 : i64)
  ^bb11:  // pred: ^bb9
    %201 = llvm.call @printf(%182) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr) -> i32
    %202 = llvm.add %186, %185 : i64
    llvm.br ^bb7(%202 : i64)
  ^bb12:  // pred: ^bb7
    %203 = llvm.extractvalue %62[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%203) : (!llvm.ptr) -> ()
    %204 = llvm.extractvalue %45[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%204) : (!llvm.ptr) -> ()
    %205 = llvm.extractvalue %28[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%205) : (!llvm.ptr) -> ()
    llvm.return
  }
}
