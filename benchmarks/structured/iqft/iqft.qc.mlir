module {
  func.func @main() -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %cst = arith.constant 0.000000e+00 : f64
    %cst_0 = arith.constant 1.5707963267948966 : f64
    %cst_1 = arith.constant 5.000000e-01 : f64
    %q = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    %0 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %cst) -> (f64) {
      qc.p(%arg1) %q : !qc.qubit
      qc.h %q : !qc.qubit
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<3>
      qc.reset %q : !qc.qubit
      %1 = arith.mulf %arg1, %cst_1 : f64
      %2 = arith.uitofp %b : i1 to f64
      %3 = arith.mulf %2, %cst_0 : f64
      %4 = arith.addf %1, %3 : f64
      scf.yield %4 : f64
    }
    qc.dealloc %q : !qc.qubit
    return %result : !cbit.reg<3>
  }
}
