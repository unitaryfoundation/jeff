module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %c0 = arith.constant 0 : index
    %q = qc.alloc : !qc.qubit
    %q_0 = qc.alloc : !qc.qubit
    %q_1 = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    qc.h %q : !qc.qubit
    qc.h %q_0 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_4 = %q_1) {
      qc.x %q_4 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_4 = %q_0) {
      qc.x %q_4 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.h %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    %b_2 = qc.measure %q_0 : !qc.qubit -> i1
    scf.if %b_2 {
      qc.x %q_1 : !qc.qubit
    }
    scf.if %b {
      qc.z %q_1 : !qc.qubit
    }
    qc.h %q_1 : !qc.qubit
    %b_3 = qc.measure %q_1 : !qc.qubit -> i1
    cbit.store %b_3, %result[%c0] : !cbit.reg<1>
    qc.dealloc %q : !qc.qubit
    qc.dealloc %q_0 : !qc.qubit
    qc.dealloc %q_1 : !qc.qubit
    return %result : !cbit.reg<1>
  }
}
