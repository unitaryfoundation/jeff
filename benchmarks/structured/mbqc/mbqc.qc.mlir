module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %c4 = arith.constant 4 : index
    %cst = arith.constant 0.52359877559829882 : f64
    %cst_0 = arith.constant -0.52359877559829882 : f64
    %c3 = arith.constant 3 : index
    %cst_1 = arith.constant 1.0471975511965976 : f64
    %cst_2 = arith.constant -1.0471975511965976 : f64
    %c2 = arith.constant 2 : index
    %cst_3 = arith.constant 0.78539816339744828 : f64
    %cst_4 = arith.constant -0.78539816339744828 : f64
    %c5 = arith.constant 5 : index
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %alloc = memref.alloc() {mqt.register_name = "cluster"} : memref<5x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    %q = memref.load %alloc[%c0] : memref<5x!qc.qubit>
    qc.h %q : !qc.qubit
    qc.s %q : !qc.qubit
    scf.for %arg0 = %c1 to %c5 step %c1 {
      %q_13 = memref.load %alloc[%arg0] : memref<5x!qc.qubit>
      qc.h %q_13 : !qc.qubit
      %5 = arith.subi %arg0, %c1 : index
      %q_14 = memref.load %alloc[%5] : memref<5x!qc.qubit>
      qc.ctrl(%q_13) targets (%q_15 = %q_14) {
        qc.z %q_15 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.h %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    %q_5 = memref.load %alloc[%c1] : memref<5x!qc.qubit>
    %0 = arith.select %b, %cst_4, %cst_3 : f64
    qc.rz(%0) %q_5 : !qc.qubit
    qc.h %q_5 : !qc.qubit
    %b_6 = qc.measure %q_5 : !qc.qubit -> i1
    %q_7 = memref.load %alloc[%c2] : memref<5x!qc.qubit>
    %1 = arith.select %b_6, %cst_2, %cst_1 : f64
    qc.rz(%1) %q_7 : !qc.qubit
    qc.h %q_7 : !qc.qubit
    %b_8 = qc.measure %q_7 : !qc.qubit -> i1
    %2 = arith.xori %b, %b_8 : i1
    %q_9 = memref.load %alloc[%c3] : memref<5x!qc.qubit>
    %3 = arith.select %2, %cst_0, %cst : f64
    qc.rz(%3) %q_9 : !qc.qubit
    qc.h %q_9 : !qc.qubit
    %b_10 = qc.measure %q_9 : !qc.qubit -> i1
    %4 = arith.xori %b_6, %b_10 : i1
    %q_11 = memref.load %alloc[%c4] : memref<5x!qc.qubit>
    scf.if %4 {
      qc.x %q_11 : !qc.qubit
    }
    scf.if %2 {
      qc.z %q_11 : !qc.qubit
    }
    qc.rx(%cst_0) %q_11 : !qc.qubit
    qc.rz(%cst_2) %q_11 : !qc.qubit
    qc.rx(%cst_4) %q_11 : !qc.qubit
    qc.sdg %q_11 : !qc.qubit
    qc.h %q_11 : !qc.qubit
    %b_12 = qc.measure %q_11 : !qc.qubit -> i1
    cbit.store %b_12, %result[%c0] : !cbit.reg<1>
    memref.dealloc %alloc : memref<5x!qc.qubit>
    return %result : !cbit.reg<1>
  }
}
