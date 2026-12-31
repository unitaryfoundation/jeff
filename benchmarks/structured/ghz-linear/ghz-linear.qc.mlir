module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "q"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    %q = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    qc.h %q : !qc.qubit
    scf.for %arg0 = %c1 to %c3 step %c1 {
      %0 = arith.subi %arg0, %c1 : index
      %q_0 = memref.load %alloc[%0] : memref<3x!qc.qubit>
      %q_1 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_0) targets (%q_2 = %q_1) {
        qc.x %q_2 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_0 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q_0 : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
