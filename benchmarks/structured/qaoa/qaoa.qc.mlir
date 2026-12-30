module {
  func.func @main(%arg0: tensor<2xf64> {mqt.input_name = "gammas"}, %arg1: tensor<2xf64> {mqt.input_name = "betas"}) -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %cst = arith.constant 2.000000e+00 : f64
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "vertices"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    scf.for %arg2 = %c0 to %c3 step %c1 {
      %q = memref.load %alloc[%arg2] : memref<3x!qc.qubit>
      qc.h %q : !qc.qubit
    }
    scf.for %arg2 = %c0 to %c2 step %c1 {
      %extracted = tensor.extract %arg0[%arg2] : tensor<2xf64>
      %extracted_0 = tensor.extract %arg1[%arg2] : tensor<2xf64>
      %0 = arith.negf %extracted : f64
      %1 = arith.mulf %extracted_0, %cst : f64
      %q = memref.load %alloc[%c0] : memref<3x!qc.qubit>
      %q_1 = memref.load %alloc[%c1] : memref<3x!qc.qubit>
      qc.rzz(%0) %q, %q_1 : !qc.qubit, !qc.qubit
      %q_2 = memref.load %alloc[%c1] : memref<3x!qc.qubit>
      %q_3 = memref.load %alloc[%c2] : memref<3x!qc.qubit>
      qc.rzz(%0) %q_2, %q_3 : !qc.qubit, !qc.qubit
      %q_4 = memref.load %alloc[%c2] : memref<3x!qc.qubit>
      %q_5 = memref.load %alloc[%c0] : memref<3x!qc.qubit>
      qc.rzz(%0) %q_4, %q_5 : !qc.qubit, !qc.qubit
      scf.for %arg3 = %c0 to %c3 step %c1 {
        %q_6 = memref.load %alloc[%arg3] : memref<3x!qc.qubit>
        qc.rx(%1) %q_6 : !qc.qubit
      }
    }
    scf.for %arg2 = %c0 to %c3 step %c1 {
      %q = memref.load %alloc[%arg2] : memref<3x!qc.qubit>
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg2] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
