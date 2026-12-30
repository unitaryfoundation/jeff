module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %c9 = arith.constant 9 : index
    %c0 = arith.constant 0 : index
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<9x!qc.qubit>
    %q = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    scf.for %arg0 = %c0 to %c9 step %c3 {
      %q_0 = memref.load %alloc[%arg0] : memref<9x!qc.qubit>
      %0 = arith.addi %arg0, %c1 : index
      %q_1 = memref.load %alloc[%0] : memref<9x!qc.qubit>
      %1 = arith.addi %arg0, %c2 : index
      %q_2 = memref.load %alloc[%1] : memref<9x!qc.qubit>
      qc.h %q_0 : !qc.qubit
      qc.h %q_1 : !qc.qubit
      qc.h %q_2 : !qc.qubit
      %q_3 = qc.alloc : !qc.qubit
      qc.ctrl(%q_0, %q_1) targets (%q_4 = %q_3) {
        qc.x %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_3, %q_2) targets (%q_4 = %q) {
        qc.x %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_0, %q_1) targets (%q_4 = %q_3) {
        qc.x %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      qc.dealloc %q_3 : !qc.qubit
    }
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<1>
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<9x!qc.qubit>
    return %result : !cbit.reg<1>
  }
}
