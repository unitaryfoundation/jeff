module {
  func.func @main() -> !cbit.reg<2> attributes {mqt.entry_point} {
    %c2 = arith.constant 2 : index
    %cst = arith.constant -1.0471975511965976 : f64
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %cst_0 = arith.constant 1.0471975511965976 : f64
    %c0 = arith.constant 0 : index
    %q = qc.alloc : !qc.qubit
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<3x!qc.qubit>
    %q_1 = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<2>
    qc.ry(%cst_0) %q : !qc.qubit
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_4 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q) targets (%q_5 = %q_4) {
        qc.x %q_5 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.ry(%cst) %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c1] : !cbit.reg<2>
    scf.if %b {
      qc.z %q_1 : !qc.qubit
    }
    %q_2 = memref.load %alloc[%c2] : memref<3x!qc.qubit>
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %q_4 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_2) targets (%q_5 = %q_4) {
        qc.x %q_5 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.h %q_2 : !qc.qubit
    %b_3 = qc.measure %q_2 : !qc.qubit -> i1
    cbit.store %b_3, %result[%c0] : !cbit.reg<2>
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<2>
  }
}
