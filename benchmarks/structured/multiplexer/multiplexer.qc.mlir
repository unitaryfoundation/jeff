module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %cst = arith.constant 5.000000e-01 : f64
    %cst_0 = arith.constant 1.5707963267948966 : f64
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "controls"} : memref<2x!qc.qubit>
    %q = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %q_1 = memref.load %alloc[%arg0] : memref<2x!qc.qubit>
      qc.h %q_1 : !qc.qubit
    }
    %0 = scf.for %arg0 = %c0 to %c2 step %c1 iter_args(%arg1 = %cst_0) -> (f64) {
      %1 = arith.subi %c1, %arg0 : index
      %q_1 = memref.load %alloc[%1] : memref<2x!qc.qubit>
      qc.ctrl(%q_1) targets (%q_2 = %q) {
        qc.ry(%arg1) %q_2 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %2 = arith.mulf %arg1, %cst : f64
      scf.yield %2 : f64
    }
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<3>
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %1 = arith.addi %arg0, %c1 : index
      %q_1 = memref.load %alloc[%arg0] : memref<2x!qc.qubit>
      %b_2 = qc.measure %q_1 : !qc.qubit -> i1
      cbit.store %b_2, %result[%1] : !cbit.reg<3>
    }
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<2x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
