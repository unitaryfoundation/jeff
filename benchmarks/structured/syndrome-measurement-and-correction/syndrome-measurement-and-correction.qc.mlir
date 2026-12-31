module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %false = arith.constant false
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<3x!qc.qubit>
    %alloc_0 = memref.alloc() {mqt.register_name = "coins"} : memref<3x!qc.qubit>
    %alloc_1 = memref.alloc() {mqt.register_name = "ancillas"} : memref<2x!qc.qubit>
    %q = qc.alloc : !qc.qubit
    %parities = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "parities"} : !cbit.reg<3>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    %q_2 = memref.load %alloc[%c0] : memref<3x!qc.qubit>
    qc.h %q : !qc.qubit
    qc.ctrl(%q) targets (%q_3 = %q_2) {
      qc.x %q_3 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    scf.for %arg0 = %c1 to %c3 step %c1 {
      %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_2) targets (%q_4 = %q_3) {
        qc.x %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    %0 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %c0) -> (index) {
      %4 = arith.cmpi slt, %arg1, %c1 : index
      %5 = scf.if %4 -> (i1) {
        %q_3 = memref.load %alloc_0[%arg0] : memref<3x!qc.qubit>
        qc.h %q_3 : !qc.qubit
        %b_4 = qc.measure %q_3 : !qc.qubit -> i1
        scf.yield %b_4 : i1
      } else {
        scf.yield %false : i1
      }
      scf.if %5 {
        %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
        qc.x %q_3 : !qc.qubit
      }
      %6 = arith.select %5, %c1, %c0 : index
      %7 = arith.addi %arg1, %6 : index
      scf.yield %7 : index
    }
    %1:2 = scf.for %arg0 = %c1 to %c3 step %c1 iter_args(%arg1 = %false, %arg2 = %c0) -> (i1, index) {
      %4 = arith.subi %arg0, %c1 : index
      %q_3 = memref.load %alloc_1[%4] : memref<2x!qc.qubit>
      %q_4 = memref.load %alloc[%4] : memref<3x!qc.qubit>
      qc.ctrl(%q_4) targets (%q_7 = %q_3) {
        qc.x %q_7 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_5 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_5) targets (%q_7 = %q_3) {
        qc.x %q_7 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %b_6 = qc.measure %q_3 : !qc.qubit -> i1
      %5 = arith.xori %arg1, %b_6 : i1
      cbit.store %5, %parities[%arg0] : !cbit.reg<3>
      %6 = arith.select %5, %c1, %c0 : index
      %7 = arith.addi %arg2, %6 : index
      scf.yield %5, %7 : i1, index
    }
    %2 = arith.cmpi sgt, %1#1, %c1 : index
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %b_3 = cbit.load %parities[%arg0] : !cbit.reg<3>
      %4 = arith.xori %b_3, %2 : i1
      scf.if %4 {
        %q_4 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
        qc.x %q_4 : !qc.qubit
      }
    }
    scf.for %arg0 = %c1 to %c3 step %c1 {
      %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.ctrl(%q_2) targets (%q_4 = %q_3) {
        qc.x %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
    }
    qc.ctrl(%q) targets (%q_3 = %q_2) {
      qc.x %q_3 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.h %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    %3 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %b) -> (i1) {
      %q_3 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b_4 = qc.measure %q_3 : !qc.qubit -> i1
      %4 = arith.ori %arg1, %b_4 : i1
      scf.yield %4 : i1
    }
    cbit.store %3, %result[%c0] : !cbit.reg<1>
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<3x!qc.qubit>
    memref.dealloc %alloc_0 : memref<3x!qc.qubit>
    memref.dealloc %alloc_1 : memref<2x!qc.qubit>
    return %result : !cbit.reg<1>
  }
}
