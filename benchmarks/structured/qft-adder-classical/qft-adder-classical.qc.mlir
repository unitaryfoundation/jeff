module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %cst = arith.constant -1.5707963267948966 : f64
    %cst_0 = arith.constant 3.1415926535897931 : f64
    %cst_1 = arith.constant 0.000000e+00 : f64
    %cst_2 = arith.constant dense<[true, false, true]> : tensor<3xi1>
    %cst_3 = arith.constant 5.000000e-01 : f64
    %cst_4 = arith.constant 1.5707963267948966 : f64
    %c2 = arith.constant 2 : index
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "sum"} : memref<3x!qc.qubit>
    %q = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    qc.x %q : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %1 = arith.subi %c2, %arg0 : index
      %q_5 = memref.load %alloc[%1] : memref<3x!qc.qubit>
      qc.h %q_5 : !qc.qubit
      %2 = arith.subi %c1, %arg0 : index
      %3 = scf.for %arg1 = %c0 to %1 step %c1 iter_args(%arg2 = %cst_4) -> (f64) {
        %4 = arith.subi %2, %arg1 : index
        %q_6 = memref.load %alloc[%4] : memref<3x!qc.qubit>
        %q_7 = memref.load %alloc[%1] : memref<3x!qc.qubit>
        qc.ctrl(%q_6) targets (%q_8 = %q_7) {
          qc.p(%arg2) %q_8 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %5 = arith.mulf %arg2, %cst_3 : f64
        scf.yield %5 : f64
      }
    }
    %0 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %cst_1) -> (f64) {
      %extracted = tensor.extract %cst_2[%arg0] : tensor<3xi1>
      %1 = arith.mulf %arg1, %cst_3 : f64
      %2 = arith.uitofp %extracted : i1 to f64
      %3 = arith.mulf %2, %cst_0 : f64
      %4 = arith.addf %1, %3 : f64
      %q_5 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.p(%4) %q_5 : !qc.qubit
      scf.yield %4 : f64
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %1 = arith.subi %arg0, %c1 : index
      %2 = scf.for %arg1 = %c0 to %arg0 step %c1 iter_args(%arg2 = %cst) -> (f64) {
        %3 = arith.subi %1, %arg1 : index
        %q_6 = memref.load %alloc[%3] : memref<3x!qc.qubit>
        %q_7 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
        qc.ctrl(%q_6) targets (%q_8 = %q_7) {
          qc.p(%arg2) %q_8 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst_3 : f64
        scf.yield %4 : f64
      }
      %q_5 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.h %q_5 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_5 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q_5 : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
