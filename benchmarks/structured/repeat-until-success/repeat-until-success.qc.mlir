module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<3x!qc.qubit>
    %q = qc.alloc : !qc.qubit
    %q_0 = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    scf.while : () -> () {
      qc.h %q : !qc.qubit
      qc.t %q : !qc.qubit
      scf.for %arg0 = %c0 to %c3 step %c1 {
        %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
        qc.ctrl(%q) targets (%q_4 = %q_3) {
          qc.x %q_4 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
      }
      qc.h %q : !qc.qubit
      scf.for %arg0 = %c0 to %c3 step %c1 {
        %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
        qc.ctrl(%q) targets (%q_4 = %q_3) {
          qc.x %q_4 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
      }
      qc.t %q : !qc.qubit
      qc.h %q : !qc.qubit
      %b_2 = qc.measure %q : !qc.qubit -> i1
      scf.condition(%b_2)
    } do {
      qc.x %q : !qc.qubit
      scf.yield
    }
    qc.sdg %q_0 : !qc.qubit
    %q_1 = memref.load %alloc[%c2] : memref<3x!qc.qubit>
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %q_2 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_1) targets (%q_3 = %q_2) {
        qc.x %q_3 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.h %q_1 : !qc.qubit
    %b = qc.measure %q_1 : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<1>
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<1>
  }
}
