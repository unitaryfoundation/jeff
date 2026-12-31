module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c63_i64 = arith.constant 63 : i64
    %c4_i64 = arith.constant 4 : i64
    %c24_i64 = arith.constant 24 : i64
    %cst = arith.constant 6.2831853071795862 : f64
    %cst_0 = arith.constant 1.600000e+01 : f64
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 0.000000e+00 : f64
    %cst_2 = arith.constant 5.000000e-01 : f64
    %cst_3 = arith.constant -1.5707963267948966 : f64
    %c8_i64 = arith.constant 8 : i64
    %c0_i64 = arith.constant 0 : i64
    %c1_i64 = arith.constant 1 : i64
    %c12_i64 = arith.constant 12 : i64
    %c2 = arith.constant 2 : index
    %q = qc.alloc : !qc.qubit
    %q_4 = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    qc.x %q_4 : !qc.qubit
    %0:2 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %c12_i64, %arg2 = %cst_1) -> (i64, f64) {
      %1 = arith.uitofp %arg1 : i64 to f64
      %2 = arith.divf %1, %cst_0 : f64
      %3 = arith.mulf %2, %cst : f64
      qc.h %q : !qc.qubit
      qc.ctrl(%q) targets (%q_5 = %q_4) {
        qc.p(%3) %q_5 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      qc.p(%arg2) %q : !qc.qubit
      qc.h %q : !qc.qubit
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<3>
      qc.reset %q : !qc.qubit
      %4 = arith.subi %c2, %arg0 : index
      %5 = arith.index_cast %4 : index to i64
      %6 = arith.cmpi ule, %5, %c4_i64 : i64
      %7 = arith.andi %5, %c63_i64 : i64
      %8 = arith.shrui %c24_i64, %7 : i64
      %9 = arith.shrui %arg1, %c4_i64 : i64
      %10 = arith.select %6, %8, %9 : i64
      %11 = arith.trunci %10 : i64 to i1
      %12 = arith.select %11, %c8_i64, %c0_i64 : i64
      %13 = arith.shrui %arg1, %c1_i64 : i64
      %14 = arith.addi %13, %12 : i64
      %15 = arith.mulf %arg2, %cst_2 : f64
      %16 = arith.uitofp %b : i1 to f64
      %17 = arith.mulf %16, %cst_3 : f64
      %18 = arith.addf %15, %17 : f64
      scf.yield %14, %18 : i64, f64
    }
    qc.dealloc %q : !qc.qubit
    qc.dealloc %q_4 : !qc.qubit
    return %result : !cbit.reg<3>
  }
}
