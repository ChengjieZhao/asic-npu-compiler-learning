module {
  func.func @main() {
    %cst = arith.constant 8.000000e+01 : f64
    %cst_0 = arith.constant 6.000000e+01 : f64
    %cst_1 = arith.constant 5.000000e+01 : f64
    %cst_2 = arith.constant 4.000000e+01 : f64
    %cst_3 = arith.constant 7.000000e+01 : f64
    %cst_4 = arith.constant 3.000000e+01 : f64
    %cst_5 = arith.constant 2.000000e+01 : f64
    %cst_6 = arith.constant 1.000000e+01 : f64
    %cst_7 = arith.constant 8.000000e+00 : f64
    %cst_8 = arith.constant 6.000000e+00 : f64
    %cst_9 = arith.constant 5.000000e+00 : f64
    %cst_10 = arith.constant 4.000000e+00 : f64
    %cst_11 = arith.constant 7.000000e+00 : f64
    %cst_12 = arith.constant 3.000000e+00 : f64
    %cst_13 = arith.constant 2.000000e+00 : f64
    %cst_14 = arith.constant 1.000000e+00 : f64
    %alloc = memref.alloc() : memref<2x4xf64>
    %alloc_15 = memref.alloc() : memref<2x4xf64>
    %alloc_16 = memref.alloc() : memref<2x4xf64>
    affine.store %cst_14, %alloc_16[0, 0] : memref<2x4xf64>
    affine.store %cst_13, %alloc_16[0, 1] : memref<2x4xf64>
    affine.store %cst_12, %alloc_16[0, 2] : memref<2x4xf64>
    affine.store %cst_11, %alloc_16[0, 3] : memref<2x4xf64>
    affine.store %cst_10, %alloc_16[1, 0] : memref<2x4xf64>
    affine.store %cst_9, %alloc_16[1, 1] : memref<2x4xf64>
    affine.store %cst_8, %alloc_16[1, 2] : memref<2x4xf64>
    affine.store %cst_7, %alloc_16[1, 3] : memref<2x4xf64>
    affine.store %cst_6, %alloc_15[0, 0] : memref<2x4xf64>
    affine.store %cst_5, %alloc_15[0, 1] : memref<2x4xf64>
    affine.store %cst_4, %alloc_15[0, 2] : memref<2x4xf64>
    affine.store %cst_3, %alloc_15[0, 3] : memref<2x4xf64>
    affine.store %cst_2, %alloc_15[1, 0] : memref<2x4xf64>
    affine.store %cst_1, %alloc_15[1, 1] : memref<2x4xf64>
    affine.store %cst_0, %alloc_15[1, 2] : memref<2x4xf64>
    affine.store %cst, %alloc_15[1, 3] : memref<2x4xf64>
    affine.for %arg0 = 0 to 2 {
      affine.for %arg1 = 0 to 4 {
        %0 = affine.load %alloc_16[%arg0, %arg1] : memref<2x4xf64>
        %1 = affine.load %alloc_15[%arg0, %arg1] : memref<2x4xf64>
        %2 = arith.addf %0, %1 : f64
        affine.store %2, %alloc[%arg0, %arg1] : memref<2x4xf64>
      }
    }
    toy.print %alloc : memref<2x4xf64>
    memref.dealloc %alloc_16 : memref<2x4xf64>
    memref.dealloc %alloc_15 : memref<2x4xf64>
    memref.dealloc %alloc : memref<2x4xf64>
    return
  }
}
