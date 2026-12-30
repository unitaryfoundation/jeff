module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %cst = arith.constant 5.000000e-01 : f64
    %cst_0 = arith.constant 1.5707963267948966 : f64
    %c2 = arith.constant 2 : index
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %alloc = memref.alloc() {mqt.register_name = "query"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.subi %c2, %arg0 : index
      %q = memref.load %alloc[%0] : memref<3x!qc.qubit>
      qc.h %q : !qc.qubit
      %1 = arith.subi %c1, %arg0 : index
      %2 = scf.for %arg1 = %c0 to %0 step %c1 iter_args(%arg2 = %cst_0) -> (f64) {
        %3 = arith.subi %1, %arg1 : index
        %q_1 = memref.load %alloc[%3] : memref<3x!qc.qubit>
        %q_2 = memref.load %alloc[%0] : memref<3x!qc.qubit>
        qc.ctrl(%q_1) targets (%q_3 = %q_2) {
          qc.p(%arg2) %q_3 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst : f64
        scf.yield %4 : f64
      }
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.subi %c2, %arg0 : index
      %q = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%0] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
