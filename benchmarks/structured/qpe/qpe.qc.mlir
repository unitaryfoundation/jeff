module {
  func.func @main() -> !cbit.reg<2> attributes {mqt.entry_point} {
    %cst = arith.constant 5.000000e-01 : f64
    %cst_0 = arith.constant -1.5707963267948966 : f64
    %cst_1 = arith.constant 6.2831853071795862 : f64
    %cst_2 = arith.constant 1.600000e+01 : f64
    %c2 = arith.constant 2 : index
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c3_i64 = arith.constant 3 : i64
    %c16_i64 = arith.constant 16 : i64
    %q = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<2>
    qc.x %q : !qc.qubit
    %alloc = memref.alloc() {mqt.register_name = "query"} : memref<2x!qc.qubit>
    %0 = scf.for %arg0 = %c0 to %c2 step %c1 iter_args(%arg1 = %c3_i64) -> (i64) {
      %1 = arith.subi %c1, %arg0 : index
      %q_3 = memref.load %alloc[%1] : memref<2x!qc.qubit>
      qc.h %q_3 : !qc.qubit
      %2 = arith.uitofp %arg1 : i64 to f64
      %3 = arith.divf %2, %cst_2 : f64
      %4 = arith.mulf %3, %cst_1 : f64
      qc.ctrl(%q_3) targets (%q_4 = %q) {
        qc.p(%4) %q_4 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %5 = arith.subi %c16_i64, %arg1 : i64
      %6 = arith.cmpi uge, %arg1, %5 : i64
      %7 = arith.subi %arg1, %5 : i64
      %8 = arith.addi %arg1, %arg1 : i64
      %9 = arith.select %6, %7, %8 : i64
      scf.yield %9 : i64
    }
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %1 = arith.subi %arg0, %c1 : index
      %2 = scf.for %arg1 = %c0 to %arg0 step %c1 iter_args(%arg2 = %cst_0) -> (f64) {
        %3 = arith.subi %1, %arg1 : index
        %q_4 = memref.load %alloc[%3] : memref<2x!qc.qubit>
        %q_5 = memref.load %alloc[%arg0] : memref<2x!qc.qubit>
        qc.ctrl(%q_4) targets (%q_6 = %q_5) {
          qc.p(%arg2) %q_6 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst : f64
        scf.yield %4 : f64
      }
      %q_3 = memref.load %alloc[%arg0] : memref<2x!qc.qubit>
      qc.h %q_3 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c2 step %c1 {
      %q_3 = memref.load %alloc[%arg0] : memref<2x!qc.qubit>
      %b = qc.measure %q_3 : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<2>
    }
    qc.dealloc %q : !qc.qubit
    memref.dealloc %alloc : memref<2x!qc.qubit>
    return %result : !cbit.reg<2>
  }
}
