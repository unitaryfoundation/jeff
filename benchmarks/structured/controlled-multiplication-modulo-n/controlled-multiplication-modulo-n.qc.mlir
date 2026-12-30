module {
  func.func @main() -> !cbit.reg<8> attributes {mqt.entry_point} {
    %c2 = arith.constant 2 : index
    %c7 = arith.constant 7 : index
    %c1_i64 = arith.constant 1 : i64
    %cst = arith.constant -1.5707963267948966 : f64
    %cst_0 = arith.constant -3.1415926535897931 : f64
    %cst_1 = arith.constant 3.1415926535897931 : f64
    %cst_2 = arith.constant 0.000000e+00 : f64
    %cst_3 = arith.constant 5.000000e-01 : f64
    %cst_4 = arith.constant 1.5707963267948966 : f64
    %c4 = arith.constant 4 : index
    %c5_i64 = arith.constant 5 : i64
    %c3_i64 = arith.constant 3 : i64
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %q = qc.alloc : !qc.qubit
    %alloc = memref.alloc() {mqt.register_name = "multiplicand"} : memref<3x!qc.qubit>
    %alloc_5 = memref.alloc() {mqt.register_name = "accumulator"} : memref<4x!qc.qubit>
    %q_6 = qc.alloc : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<8>
    qc.h %q : !qc.qubit
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %q_7 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      qc.h %q_7 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c4 step %c1 {
      %1 = arith.subi %c3, %arg0 : index
      %q_7 = memref.load %alloc_5[%1] : memref<4x!qc.qubit>
      qc.h %q_7 : !qc.qubit
      %2 = arith.subi %c2, %arg0 : index
      %3 = scf.for %arg1 = %c0 to %1 step %c1 iter_args(%arg2 = %cst_4) -> (f64) {
        %4 = arith.subi %2, %arg1 : index
        %q_8 = memref.load %alloc_5[%4] : memref<4x!qc.qubit>
        %q_9 = memref.load %alloc_5[%1] : memref<4x!qc.qubit>
        qc.ctrl(%q_8) targets (%q_10 = %q_9) {
          qc.p(%arg2) %q_10 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %5 = arith.mulf %arg2, %cst_3 : f64
        scf.yield %5 : f64
      }
    }
    %0 = scf.for %arg0 = %c0 to %c3 step %c1 iter_args(%arg1 = %c3_i64) -> (i64) {
      %q_7 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %1 = scf.for %arg2 = %c0 to %c4 step %c1 iter_args(%arg3 = %cst_2) -> (f64) {
        %8 = arith.index_castui %arg2 : index to i64
        %9 = arith.shrui %arg1, %8 : i64
        %10 = arith.trunci %9 : i64 to i1
        %11 = arith.mulf %arg3, %cst_3 : f64
        %12 = arith.uitofp %10 : i1 to f64
        %13 = arith.mulf %12, %cst_1 : f64
        %14 = arith.addf %11, %13 : f64
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.ctrl(%q, %q_7) targets (%q_13 = %q_12) {
          qc.p(%14) %q_13 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %14 : f64
      }
      %2 = scf.for %arg2 = %c0 to %c4 step %c1 iter_args(%arg3 = %cst_2) -> (f64) {
        %8 = arith.index_castui %arg2 : index to i64
        %9 = arith.shrui %c5_i64, %8 : i64
        %10 = arith.trunci %9 : i64 to i1
        %11 = arith.mulf %arg3, %cst_3 : f64
        %12 = arith.uitofp %10 : i1 to f64
        %13 = arith.mulf %12, %cst_0 : f64
        %14 = arith.addf %11, %13 : f64
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.p(%14) %q_12 : !qc.qubit
        scf.yield %14 : f64
      }
      scf.for %arg2 = %c0 to %c4 step %c1 {
        %8 = arith.subi %arg2, %c1 : index
        %9 = scf.for %arg3 = %c0 to %arg2 step %c1 iter_args(%arg4 = %cst) -> (f64) {
          %10 = arith.subi %8, %arg3 : index
          %q_13 = memref.load %alloc_5[%10] : memref<4x!qc.qubit>
          %q_14 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
          qc.ctrl(%q_13) targets (%q_15 = %q_14) {
            qc.p(%arg4) %q_15 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %11 = arith.mulf %arg4, %cst_3 : f64
          scf.yield %11 : f64
        }
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.h %q_12 : !qc.qubit
      }
      %q_8 = memref.load %alloc_5[%c3] : memref<4x!qc.qubit>
      qc.ctrl(%q_8) targets (%q_12 = %q_6) {
        qc.x %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      scf.for %arg2 = %c0 to %c4 step %c1 {
        %8 = arith.subi %c3, %arg2 : index
        %q_12 = memref.load %alloc_5[%8] : memref<4x!qc.qubit>
        qc.h %q_12 : !qc.qubit
        %9 = arith.subi %c2, %arg2 : index
        %10 = scf.for %arg3 = %c0 to %8 step %c1 iter_args(%arg4 = %cst_4) -> (f64) {
          %11 = arith.subi %9, %arg3 : index
          %q_13 = memref.load %alloc_5[%11] : memref<4x!qc.qubit>
          %q_14 = memref.load %alloc_5[%8] : memref<4x!qc.qubit>
          qc.ctrl(%q_13) targets (%q_15 = %q_14) {
            qc.p(%arg4) %q_15 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg4, %cst_3 : f64
          scf.yield %12 : f64
        }
      }
      %3 = scf.for %arg2 = %c0 to %c4 step %c1 iter_args(%arg3 = %cst_2) -> (f64) {
        %8 = arith.index_castui %arg2 : index to i64
        %9 = arith.shrui %arg1, %8 : i64
        %10 = arith.trunci %9 : i64 to i1
        %11 = arith.mulf %arg3, %cst_3 : f64
        %12 = arith.uitofp %10 : i1 to f64
        %13 = arith.mulf %12, %cst_0 : f64
        %14 = arith.addf %11, %13 : f64
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.ctrl(%q, %q_7) targets (%q_13 = %q_12) {
          qc.p(%14) %q_13 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %14 : f64
      }
      %4 = scf.for %arg2 = %c0 to %c4 step %c1 iter_args(%arg3 = %cst_2) -> (f64) {
        %8 = arith.index_castui %arg2 : index to i64
        %9 = arith.shrui %c5_i64, %8 : i64
        %10 = arith.trunci %9 : i64 to i1
        %11 = arith.mulf %arg3, %cst_3 : f64
        %12 = arith.uitofp %10 : i1 to f64
        %13 = arith.mulf %12, %cst_1 : f64
        %14 = arith.addf %11, %13 : f64
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.ctrl(%q_6) targets (%q_13 = %q_12) {
          qc.p(%14) %q_13 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        scf.yield %14 : f64
      }
      scf.for %arg2 = %c0 to %c4 step %c1 {
        %8 = arith.subi %arg2, %c1 : index
        %9 = scf.for %arg3 = %c0 to %arg2 step %c1 iter_args(%arg4 = %cst) -> (f64) {
          %10 = arith.subi %8, %arg3 : index
          %q_13 = memref.load %alloc_5[%10] : memref<4x!qc.qubit>
          %q_14 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
          qc.ctrl(%q_13) targets (%q_15 = %q_14) {
            qc.p(%arg4) %q_15 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %11 = arith.mulf %arg4, %cst_3 : f64
          scf.yield %11 : f64
        }
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.h %q_12 : !qc.qubit
      }
      %q_9 = memref.load %alloc_5[%c3] : memref<4x!qc.qubit>
      qc.x %q_9 : !qc.qubit
      %q_10 = memref.load %alloc_5[%c3] : memref<4x!qc.qubit>
      qc.ctrl(%q_10) targets (%q_12 = %q_6) {
        qc.x %q_12 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_11 = memref.load %alloc_5[%c3] : memref<4x!qc.qubit>
      qc.x %q_11 : !qc.qubit
      scf.for %arg2 = %c0 to %c4 step %c1 {
        %8 = arith.subi %c3, %arg2 : index
        %q_12 = memref.load %alloc_5[%8] : memref<4x!qc.qubit>
        qc.h %q_12 : !qc.qubit
        %9 = arith.subi %c2, %arg2 : index
        %10 = scf.for %arg3 = %c0 to %8 step %c1 iter_args(%arg4 = %cst_4) -> (f64) {
          %11 = arith.subi %9, %arg3 : index
          %q_13 = memref.load %alloc_5[%11] : memref<4x!qc.qubit>
          %q_14 = memref.load %alloc_5[%8] : memref<4x!qc.qubit>
          qc.ctrl(%q_13) targets (%q_15 = %q_14) {
            qc.p(%arg4) %q_15 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg4, %cst_3 : f64
          scf.yield %12 : f64
        }
      }
      %5 = scf.for %arg2 = %c0 to %c4 step %c1 iter_args(%arg3 = %cst_2) -> (f64) {
        %8 = arith.index_castui %arg2 : index to i64
        %9 = arith.shrui %arg1, %8 : i64
        %10 = arith.trunci %9 : i64 to i1
        %11 = arith.mulf %arg3, %cst_3 : f64
        %12 = arith.uitofp %10 : i1 to f64
        %13 = arith.mulf %12, %cst_1 : f64
        %14 = arith.addf %11, %13 : f64
        %q_12 = memref.load %alloc_5[%arg2] : memref<4x!qc.qubit>
        qc.ctrl(%q, %q_7) targets (%q_13 = %q_12) {
          qc.p(%14) %q_13 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %14 : f64
      }
      %6 = arith.shli %arg1, %c1_i64 : i64
      %7 = arith.remui %6, %c5_i64 : i64
      scf.yield %7 : i64
    }
    scf.for %arg0 = %c0 to %c4 step %c1 {
      %1 = arith.subi %arg0, %c1 : index
      %2 = scf.for %arg1 = %c0 to %arg0 step %c1 iter_args(%arg2 = %cst) -> (f64) {
        %3 = arith.subi %1, %arg1 : index
        %q_8 = memref.load %alloc_5[%3] : memref<4x!qc.qubit>
        %q_9 = memref.load %alloc_5[%arg0] : memref<4x!qc.qubit>
        qc.ctrl(%q_8) targets (%q_10 = %q_9) {
          qc.p(%arg2) %q_10 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %4 = arith.mulf %arg2, %cst_3 : f64
        scf.yield %4 : f64
      }
      %q_7 = memref.load %alloc_5[%arg0] : memref<4x!qc.qubit>
      qc.h %q_7 : !qc.qubit
    }
    scf.for %arg0 = %c0 to %c4 step %c1 {
      %q_7 = memref.load %alloc_5[%arg0] : memref<4x!qc.qubit>
      %b_8 = qc.measure %q_7 : !qc.qubit -> i1
      cbit.store %b_8, %result[%arg0] : !cbit.reg<8>
    }
    scf.for %arg0 = %c0 to %c3 step %c1 {
      %1 = arith.addi %arg0, %c4 : index
      %q_7 = memref.load %alloc[%arg0] : memref<3x!qc.qubit>
      %b_8 = qc.measure %q_7 : !qc.qubit -> i1
      cbit.store %b_8, %result[%1] : !cbit.reg<8>
    }
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c7] : !cbit.reg<8>
    qc.dealloc %q : !qc.qubit
    qc.dealloc %q_6 : !qc.qubit
    memref.dealloc %alloc : memref<3x!qc.qubit>
    memref.dealloc %alloc_5 : memref<4x!qc.qubit>
    return %result : !cbit.reg<8>
  }
}
