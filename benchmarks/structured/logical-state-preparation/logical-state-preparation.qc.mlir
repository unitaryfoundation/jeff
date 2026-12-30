module {
  func.func @main() -> !cbit.reg<1> attributes {mqt.entry_point} {
    %c13 = arith.constant 13 : index
    %c5 = arith.constant 5 : index
    %false = arith.constant false
    %c2 = arith.constant 2 : index
    %c3 = arith.constant 3 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "data"} : memref<13x!qc.qubit>
    %alloc_0 = memref.alloc() {mqt.register_name = "ancillas"} : memref<6x!qc.qubit>
    %syndrome = cbit.alloc(#cbit.init<undefined>) {mqt.register_name = "syndrome"} : !cbit.reg<2>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<1>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %1 = arith.muli %arg0, %c2 : index
      %2 = arith.muli %arg0, %c5 : index
      %3 = scf.for %arg1 = %c1 to %c3 step %c1 iter_args(%arg2 = %c2) -> (index) {
        %6 = arith.subi %c2, %arg1 : index
        %7 = arith.addi %2, %6 : index
        %q = memref.load %alloc[%7] : memref<13x!qc.qubit>
        %8 = arith.addi %1, %6 : index
        %q_1 = memref.load %alloc_0[%8] : memref<6x!qc.qubit>
        qc.h %q_1 : !qc.qubit
        qc.ctrl(%q_1) targets (%q_3 = %q) {
          qc.x %q_3 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        scf.for %arg3 = %arg0 to %c2 step %c2 {
          %11 = arith.addi %7, %c3 : index
          %q_3 = memref.load %alloc[%11] : memref<13x!qc.qubit>
          qc.ctrl(%q_1) targets (%q_4 = %q_3) {
            qc.x %q_4 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
        }
        scf.for %arg3 = %c0 to %arg0 step %c2 {
          %11 = arith.subi %7, %c2 : index
          %q_3 = memref.load %alloc[%11] : memref<13x!qc.qubit>
          qc.ctrl(%q_1) targets (%q_4 = %q_3) {
            qc.x %q_4 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
        }
        %9 = arith.addi %7, %c1 : index
        %q_2 = memref.load %alloc[%9] : memref<13x!qc.qubit>
        qc.ctrl(%q_1) targets (%q_3 = %q_2) {
          qc.x %q_3 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        qc.h %q_1 : !qc.qubit
        %b = qc.measure %q_1 : !qc.qubit -> i1
        cbit.store %b, %syndrome[%6] : !cbit.reg<2>
        %10 = arith.select %b, %6, %arg2 : index
        scf.yield %10 : index
      }
      %4 = scf.for %arg1 = %3 to %c2 step %c1 iter_args(%arg2 = %false) -> (i1) {
        %b = cbit.load %syndrome[%arg1] : !cbit.reg<2>
        %6 = arith.xori %arg2, %b : i1
        cbit.store %6, %syndrome[%arg1] : !cbit.reg<2>
        scf.yield %6 : i1
      }
      %5 = arith.addi %2, %c1 : index
      scf.for %arg1 = %c0 to %c2 step %c1 {
        %b = cbit.load %syndrome[%arg1] : !cbit.reg<2>
        scf.if %b {
          %6 = arith.addi %5, %arg1 : index
          %q = memref.load %alloc[%6] : memref<13x!qc.qubit>
          qc.z %q : !qc.qubit
        }
      }
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %1 = arith.muli %arg0, %c5 : index
      scf.for %arg1 = %c0 to %c2 step %c1 {
        %2 = arith.addi %1, %arg1 : index
        %q = memref.load %alloc[%2] : memref<13x!qc.qubit>
        scf.for %arg2 = %arg0 to %c2 step %c2 {
          %4 = arith.addi %2, %c3 : index
          %q_2 = memref.load %alloc[%4] : memref<13x!qc.qubit>
          qc.ctrl(%q) targets (%q_3 = %q_2) {
            qc.x %q_3 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
        }
        scf.for %arg2 = %c0 to %arg0 step %c2 {
          %4 = arith.subi %2, %c2 : index
          %q_2 = memref.load %alloc[%4] : memref<13x!qc.qubit>
          qc.ctrl(%q) targets (%q_3 = %q_2) {
            qc.x %q_3 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
        }
        %3 = arith.addi %2, %c1 : index
        %q_1 = memref.load %alloc[%3] : memref<13x!qc.qubit>
        qc.ctrl(%q) targets (%q_2 = %q_1) {
          qc.x %q_2 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        qc.h %q : !qc.qubit
      }
    }
    %0 = scf.for %arg0 = %c0 to %c13 step %c1 iter_args(%arg1 = %false) -> (i1) {
      %q = memref.load %alloc[%arg0] : memref<13x!qc.qubit>
      %b = qc.measure %q : !qc.qubit -> i1
      %1 = arith.ori %arg1, %b : i1
      scf.yield %1 : i1
    }
    cbit.store %0, %result[%c0] : !cbit.reg<1>
    memref.dealloc %alloc : memref<13x!qc.qubit>
    memref.dealloc %alloc_0 : memref<6x!qc.qubit>
    return %result : !cbit.reg<1>
  }
}
