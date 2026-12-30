module {
  func.func @main() -> !cbit.reg<2> attributes {mqt.entry_point} {
    %c3 = arith.constant 3 : index
    %cst = arith.constant -0.52359877559829882 : f64
    %cst_0 = arith.constant 2.0943951023931953 : f64
    %cst_1 = arith.constant 3.000000e+00 : f64
    %cst_2 = arith.constant 2.000000e+00 : f64
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %q = qc.alloc : !qc.qubit
    %alloc = memref.alloc() {mqt.register_name = "imag_modes"} : memref<3x!qc.qubit>
    %q_3 = qc.alloc : !qc.qubit
    %alloc_4 = memref.alloc() {mqt.register_name = "real_modes"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<2>
    qc.h %q : !qc.qubit
    qc.h %q_3 : !qc.qubit
    %q_5 = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    qc.x %q_5 : !qc.qubit
    %q_6 = memref.load %alloc_4[%c0] : memref<3x!qc.qubit>
    qc.x %q_6 : !qc.qubit
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %0 = arith.subi %c2, %arg0 : index
      %1 = arith.index_cast %0 : index to i64
      %2 = arith.sitofp %1 : i64 to f64
      %3 = math.sqrt %2 : f64
      %4 = math.atan %3 : f64
      %5 = arith.mulf %4, %cst_2 : f64
      %6 = arith.addi %arg0, %c1 : index
      %q_8 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %q_9 = memref.load %alloc[%6] : memref<3x!qc.qubit>
      qc.ctrl(%q_8) targets (%q_12 = %q_9) {
        qc.ry(%5) %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_9) targets (%q_12 = %q_8) {
        qc.x %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_10 = memref.load %alloc_4[%arg0] : memref<3x!qc.qubit>
      %q_11 = memref.load %alloc_4[%6] : memref<3x!qc.qubit>
      qc.ctrl(%q_10) targets (%q_12 = %q_11) {
        qc.ry(%5) %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.ctrl(%q_11) targets (%q_12 = %q_10) {
        qc.x %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.index_cast %arg0 : index to i64
      %1 = arith.sitofp %0 : i64 to f64
      %2 = arith.mulf %1, %cst_0 : f64
      %3 = math.cos %2 : f64
      %4 = arith.mulf %3, %cst_2 : f64
      %5 = arith.subf %cst_1, %4 : f64
      %6 = arith.mulf %5, %cst : f64
      %q_8 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q) targets (%q_10 = %q_8) {
        qc.p(%6) %q_10 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_9 = memref.load %alloc_4[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_3) targets (%q_10 = %q_9) {
        qc.p(%6) %q_10 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.sdg %q : !qc.qubit
    qc.h %q : !qc.qubit
    qc.h %q_3 : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<2>
    %b_7 = qc.measure %q_3 : !qc.qubit -> i1
    cbit.store %b_7, %result[%c1] : !cbit.reg<2>
    qc.dealloc %q : !qc.qubit
    qc.dealloc %q_3 : !qc.qubit
    memref.dealloc %alloc : memref<3x!qc.qubit>
    memref.dealloc %alloc_4 : memref<3x!qc.qubit>
    return %result : !cbit.reg<2>
  }
}
