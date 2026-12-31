module {
  func.func @main() -> !cbit.reg<4> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "controls"} : memref<3x!qc.qubit>
    %alloc_0 = memref.alloc() {mqt.register_name = "targets"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<4>
    %q = memref.load %alloc_0[%c0] : memref<3x!qc.qubit>
    qc.h %q : !qc.qubit
    scf.for %arg0 = %c1 to %c3 step %c1 {
      %q_1 = memref.load %alloc_0[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q) targets (%q_2 = %q_1) {
        qc.x %q_2 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_1 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.h %q_1 : !qc.qubit
      %q_2 = memref.load %alloc_0[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_1) targets (%q_3 = %q_2) {
        qc.s %q_3 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    scf.for %arg0 = %c1 to %c3 step %c1 {
      %q_1 = memref.load %alloc_0[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q) targets (%q_2 = %q_1) {
        qc.x %q_2 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.h %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<4>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.addi %arg0, %c1 : index
      %q_1 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b_2 = qc.measure %q_1 : !qc.qubit -> i1
      cbit.store %b_2, %result[%0] : !cbit.reg<4>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    memref.dealloc %alloc_0 : memref<3x!qc.qubit>
    return %result : !cbit.reg<4>
  }
}
