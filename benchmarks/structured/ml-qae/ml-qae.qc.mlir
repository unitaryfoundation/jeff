module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %cst = arith.constant 0.92729521800161219 : f64
    %cst_0 = arith.constant -2.366399280279432 : f64
    %cst_1 = arith.constant -1.9106332362490186 : f64
    %cst_2 = arith.constant 1.5707963267948966 : f64
    %cst_3 = arith.constant 1.9106332362490186 : f64
    %cst_4 = arith.constant -1.5707963267948966 : f64
    %cst_5 = arith.constant 2.366399280279432 : f64
    %cst_6 = arith.constant -0.92729521800161219 : f64
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<3x!qc.qubit>
    %q = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    %q_7 = memref.load %alloc[%c1] : memref<3x!qc.qubit>
    %q_8 = memref.load %alloc[%c2] : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    qc.x %q_8 : !qc.qubit
    qc.ry(%cst_6) %q_8 : !qc.qubit
    qc.ctrl(%q_8) targets (%q_9 = %q_7) {
      qc.ry(%cst_5) %q_9 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_7) targets (%q_9 = %q_8) {
      qc.ry(%cst_4) %q_9 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_7) targets (%q_9 = %q) {
      qc.ry(%cst_3) %q_9 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_9 = %q_7) {
      qc.ry(%cst_4) %q_9 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.x %q : !qc.qubit
    qc.x %q_7 : !qc.qubit
    qc.x %q_8 : !qc.qubit
    scf.for %arg0 = %c0 to %c2 step %c1 {
      qc.ctrl(%q, %q_7) targets (%q_9 = %q_8) {
        qc.z %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      qc.x %q_7 : !qc.qubit
      qc.x %q : !qc.qubit
      qc.ctrl(%q) targets (%q_9 = %q_7) {
        qc.ry(%cst_2) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_7) targets (%q_9 = %q) {
        qc.ry(%cst_1) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.x %q_8 : !qc.qubit
      qc.ctrl(%q_7) targets (%q_9 = %q_8) {
        qc.ry(%cst_2) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_8) targets (%q_9 = %q_7) {
        qc.ry(%cst_0) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ry(%cst) %q_8 : !qc.qubit
      qc.x %q : !qc.qubit
      qc.x %q_7 : !qc.qubit
      qc.ctrl(%q, %q_7) targets (%q_9 = %q_8) {
        qc.z %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
      qc.ry(%cst_6) %q_8 : !qc.qubit
      qc.x %q_7 : !qc.qubit
      qc.ctrl(%q_8) targets (%q_9 = %q_7) {
        qc.ry(%cst_5) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_7) targets (%q_9 = %q_8) {
        qc.ry(%cst_4) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.x %q : !qc.qubit
      qc.ctrl(%q_7) targets (%q_9 = %q) {
        qc.ry(%cst_3) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q) targets (%q_9 = %q_7) {
        qc.ry(%cst_4) %q_9 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.x %q : !qc.qubit
      qc.x %q_7 : !qc.qubit
      qc.x %q_8 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_9 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q_9 : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
