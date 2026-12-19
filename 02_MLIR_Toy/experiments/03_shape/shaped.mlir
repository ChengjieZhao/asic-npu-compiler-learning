module {
  toy.func @main() {
    %0 = toy.constant dense<[[1.000000e+00, 2.000000e+00, 3.000000e+00, 7.000000e+00], [4.000000e+00, 5.000000e+00, 6.000000e+00, 8.000000e+00]]> : tensor<2x4xf64>
    %1 = toy.constant dense<[[1.000000e+01, 2.000000e+01, 3.000000e+01, 7.000000e+01], [4.000000e+01, 5.000000e+01, 6.000000e+01, 8.000000e+01]]> : tensor<2x4xf64>
    %2 = toy.add %0, %1 : tensor<2x4xf64>
    toy.print %2 : tensor<2x4xf64>
    toy.return
  }
}
