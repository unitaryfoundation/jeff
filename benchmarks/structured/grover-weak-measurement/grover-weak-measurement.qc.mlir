module {
  func.func @main() -> !cbit.reg<2> attributes {mqt.entry_point} {
    %true = arith.constant true
    %cst = arith.constant 1.5707963267948968 : f64
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "search"} : memref<2x!qc.qubit>
    %q = memref.load %alloc[%c0] : memref<2x!qc.qubit>
    %q_0 = memref.load %alloc[%c1] : memref<2x!qc.qubit>
    %q_1 = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<2>
    qc.h %q : !qc.qubit
    qc.h %q_0 : !qc.qubit
    scf.while : () -> () {
      qc.ctrl(%q) targets (%q_4 = %q_0) {
        qc.z %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.h %q : !qc.qubit
      qc.x %q : !qc.qubit
      qc.h %q_0 : !qc.qubit
      qc.x %q_0 : !qc.qubit
      qc.ctrl(%q) targets (%q_4 = %q_0) {
        qc.z %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.x %q : !qc.qubit
      qc.h %q : !qc.qubit
      qc.x %q_0 : !qc.qubit
      qc.h %q_0 : !qc.qubit
      qc.ctrl(%q, %q_0) targets (%q_4 = %q_1) {
        qc.ry(%cst) %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      %b_3 = qc.measure %q_1 : !qc.qubit -> i1
      %0 = arith.xori %b_3, %true : i1
      scf.condition(%0)
    } do {
      scf.yield
    }
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<2>
    %b_2 = qc.measure %q_0 : !qc.qubit -> i1
    cbit.store %b_2, %result[%c1] : !cbit.reg<2>
    qc.dealloc %q_1 : !qc.qubit
    memref.dealloc %alloc : memref<2x!qc.qubit>
    return %result : !cbit.reg<2>
  }
}
