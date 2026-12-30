module {
  func.func @main() -> !cbit.reg<6> attributes {mqt.entry_point} {
    %cst = arith.constant -1.5707963267948966 : f64
    %cst_0 = arith.constant 3.1415926535897931 : f64
    %cst_1 = arith.constant 5.000000e-01 : f64
    %cst_2 = arith.constant 1.5707963267948966 : f64
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "addend"} : memref<3x!qc.qubit>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_4 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.h %q_4 : !qc.qubit
    }
    %alloc_3 = memref.alloc() {mqt.register_name = "sum"} : memref<3x!qc.qubit>
    %q = memref.load %alloc_3[%c0] : memref<3x!qc.qubit>
    qc.x %q : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<6>
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.subi %c2, %arg0 : index
      %q_4 = memref.load %alloc_3[%0] : memref<3x!qc.qubit>
      qc.h %q_4 : !qc.qubit
      %1 = arith.subi %c1, %arg0 : index
      %2 = scf.for %arg1 = %c0 to %0 step %c1 iter_args(%arg2 = %cst_2) -> (f64) {
        %3 = arith.subi %1, %arg1 : index
        %q_5 = memref.load %alloc_3[%3] : memref<3x!qc.qubit>
        %q_6 = memref.load %alloc_3[%0] : memref<3x!qc.qubit>
        qc.ctrl(%q_5) targets (%q_7 = %q_6) {
          qc.p(%arg2) %q_7 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst_1 : f64
        scf.yield %4 : f64
      }
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.subi %c2, %arg0 : index
      %1 = arith.subi %c3, %arg0 : index
      %2 = scf.for %arg1 = %c0 to %1 step %c1 iter_args(%arg2 = %cst_0) -> (f64) {
        %3 = arith.subi %0, %arg1 : index
        %q_4 = memref.load %alloc[%3] : memref<3x!qc.qubit>
        %q_5 = memref.load %alloc_3[%0] : memref<3x!qc.qubit>
        qc.ctrl(%q_4) targets (%q_6 = %q_5) {
          qc.p(%arg2) %q_6 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst_1 : f64
        scf.yield %4 : f64
      }
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.subi %arg0, %c1 : index
      %1 = scf.for %arg1 = %c0 to %arg0 step %c1 iter_args(%arg2 = %cst) -> (f64) {
        %2 = arith.subi %0, %arg1 : index
        %q_5 = memref.load %alloc_3[%2] : memref<3x!qc.qubit>
        %q_6 = memref.load %alloc_3[%arg0] : memref<3x!qc.qubit>
        qc.ctrl(%q_5) targets (%q_7 = %q_6) {
          qc.p(%arg2) %q_7 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %3 = arith.mulf %arg2, %cst_1 : f64
        scf.yield %3 : f64
      }
      %q_4 = memref.load %alloc_3[%arg0] : memref<3x!qc.qubit>
      qc.h %q_4 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_4 = memref.load %alloc_3[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q_4 : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<6>
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %0 = arith.addi %arg0, %c3 : index
      %q_4 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b = qc.measure %q_4 : !qc.qubit -> i1
      cbit.store %b, %result[%0] : !cbit.reg<6>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    memref.dealloc %alloc_3 : memref<3x!qc.qubit>
    return %result : !cbit.reg<6>
  }
}
