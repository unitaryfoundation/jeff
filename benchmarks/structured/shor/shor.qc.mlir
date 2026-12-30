module {
  func.func private @shor_multiply(%q: !qc.qubit, %arg0: memref<4x!qc.qubit>, %arg1: memref<5x!qc.qubit>, %q_0: !qc.qubit, %arg2: i64, %arg3: i64, %arg4: i64) {
    %c3 = arith.constant 3 : index
    %c1_i64 = arith.constant 1 : i64
    %cst = arith.constant -1.5707963267948966 : f64
    %cst_1 = arith.constant -3.1415926535897931 : f64
    %cst_2 = arith.constant 3.1415926535897931 : f64
    %cst_3 = arith.constant 0.000000e+00 : f64
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %cst_4 = arith.constant 1.5707963267948966 : f64
    %cst_5 = arith.constant 5.000000e-01 : f64
    scf.for %arg5 = %c0 to %c5 step %c1 {
      %2 = arith.subi %c4, %arg5 : index
      %q_6 = memref.load %arg1[%2] : memref<5x!qc.qubit>
      qc.h %q_6 : !qc.qubit
      %3 = arith.subi %c3, %arg5 : index
      %4 = scf.for %arg6 = %c0 to %2 step %c1 iter_args(%arg7 = %cst_4) -> (f64) {
        %5 = arith.subi %3, %arg6 : index
        %q_7 = memref.load %arg1[%5] : memref<5x!qc.qubit>
        %q_8 = memref.load %arg1[%2] : memref<5x!qc.qubit>
        qc.ctrl(%q_7) targets (%q_9 = %q_8) {
          qc.p(%arg7) %q_9 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %6 = arith.mulf %arg7, %cst_5 : f64
        scf.yield %6 : f64
      }
    }
    %0 = scf.for %arg5 = %c0 to %c4 step %c1 iter_args(%arg6 = %arg2) -> (i64) {
      %q_6 = memref.load %arg0[%arg5] : memref<4x!qc.qubit>
      %2 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_2 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      %3 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg4, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_1 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.p(%15) %q_11 : !qc.qubit
        scf.yield %15 : f64
      }
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %arg7, %c1 : index
        %10 = scf.for %arg8 = %c0 to %arg7 step %c1 iter_args(%arg9 = %cst) -> (f64) {
          %11 = arith.subi %9, %arg8 : index
          %q_12 = memref.load %arg1[%11] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %12 : f64
        }
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
      }
      %q_7 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.ctrl(%q_7) targets (%q_11 = %q_0) {
        qc.x %q_11 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %c4, %arg7 : index
        %q_11 = memref.load %arg1[%9] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
        %10 = arith.subi %c3, %arg7 : index
        %11 = scf.for %arg8 = %c0 to %9 step %c1 iter_args(%arg9 = %cst_4) -> (f64) {
          %12 = arith.subi %10, %arg8 : index
          %q_12 = memref.load %arg1[%12] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%9] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %13 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %13 : f64
        }
      }
      %4 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_1 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      %5 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg4, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_2 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q_0) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %arg7, %c1 : index
        %10 = scf.for %arg8 = %c0 to %arg7 step %c1 iter_args(%arg9 = %cst) -> (f64) {
          %11 = arith.subi %9, %arg8 : index
          %q_12 = memref.load %arg1[%11] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %12 : f64
        }
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
      }
      %q_8 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.x %q_8 : !qc.qubit
      %q_9 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.ctrl(%q_9) targets (%q_11 = %q_0) {
        qc.x %q_11 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_10 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.x %q_10 : !qc.qubit
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %c4, %arg7 : index
        %q_11 = memref.load %arg1[%9] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
        %10 = arith.subi %c3, %arg7 : index
        %11 = scf.for %arg8 = %c0 to %9 step %c1 iter_args(%arg9 = %cst_4) -> (f64) {
          %12 = arith.subi %10, %arg8 : index
          %q_12 = memref.load %arg1[%12] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%9] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %13 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %13 : f64
        }
      }
      %6 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_2 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      %7 = arith.shli %arg6, %c1_i64 : i64
      %8 = arith.remui %7, %arg4 : i64
      scf.yield %8 : i64
    }
    scf.for %arg5 = %c0 to %c5 step %c1 {
      %2 = arith.subi %arg5, %c1 : index
      %3 = scf.for %arg6 = %c0 to %arg5 step %c1 iter_args(%arg7 = %cst) -> (f64) {
        %4 = arith.subi %2, %arg6 : index
        %q_7 = memref.load %arg1[%4] : memref<5x!qc.qubit>
        %q_8 = memref.load %arg1[%arg5] : memref<5x!qc.qubit>
        qc.ctrl(%q_7) targets (%q_9 = %q_8) {
          qc.p(%arg7) %q_9 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %5 = arith.mulf %arg7, %cst_5 : f64
        scf.yield %5 : f64
      }
      %q_6 = memref.load %arg1[%arg5] : memref<5x!qc.qubit>
      qc.h %q_6 : !qc.qubit
    }
    scf.for %arg5 = %c0 to %c4 step %c1 {
      %q_6 = memref.load %arg0[%arg5] : memref<4x!qc.qubit>
      %q_7 = memref.load %arg1[%arg5] : memref<5x!qc.qubit>
      qc.ctrl(%q) targets (%q_8 = %q_6, %q_9 = %q_7) {
        qc.swap %q_8, %q_9 : !qc.qubit, !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit, !qc.qubit}
    }
    scf.for %arg5 = %c0 to %c5 step %c1 {
      %2 = arith.subi %c4, %arg5 : index
      %q_6 = memref.load %arg1[%2] : memref<5x!qc.qubit>
      qc.h %q_6 : !qc.qubit
      %3 = arith.subi %c3, %arg5 : index
      %4 = scf.for %arg6 = %c0 to %2 step %c1 iter_args(%arg7 = %cst_4) -> (f64) {
        %5 = arith.subi %3, %arg6 : index
        %q_7 = memref.load %arg1[%5] : memref<5x!qc.qubit>
        %q_8 = memref.load %arg1[%2] : memref<5x!qc.qubit>
        qc.ctrl(%q_7) targets (%q_9 = %q_8) {
          qc.p(%arg7) %q_9 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %6 = arith.mulf %arg7, %cst_5 : f64
        scf.yield %6 : f64
      }
    }
    %1 = scf.for %arg5 = %c0 to %c4 step %c1 iter_args(%arg6 = %arg3) -> (i64) {
      %q_6 = memref.load %arg0[%arg5] : memref<4x!qc.qubit>
      %2 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_1 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %arg7, %c1 : index
        %10 = scf.for %arg8 = %c0 to %arg7 step %c1 iter_args(%arg9 = %cst) -> (f64) {
          %11 = arith.subi %9, %arg8 : index
          %q_12 = memref.load %arg1[%11] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %12 : f64
        }
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
      }
      %q_7 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.x %q_7 : !qc.qubit
      %q_8 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.ctrl(%q_8) targets (%q_11 = %q_0) {
        qc.x %q_11 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      %q_9 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.x %q_9 : !qc.qubit
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %c4, %arg7 : index
        %q_11 = memref.load %arg1[%9] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
        %10 = arith.subi %c3, %arg7 : index
        %11 = scf.for %arg8 = %c0 to %9 step %c1 iter_args(%arg9 = %cst_4) -> (f64) {
          %12 = arith.subi %10, %arg8 : index
          %q_12 = memref.load %arg1[%12] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%9] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %13 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %13 : f64
        }
      }
      %3 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_2 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      %4 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg4, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_1 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q_0) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %arg7, %c1 : index
        %10 = scf.for %arg8 = %c0 to %arg7 step %c1 iter_args(%arg9 = %cst) -> (f64) {
          %11 = arith.subi %9, %arg8 : index
          %q_12 = memref.load %arg1[%11] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %12 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %12 : f64
        }
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
      }
      %q_10 = memref.load %arg1[%c4] : memref<5x!qc.qubit>
      qc.ctrl(%q_10) targets (%q_11 = %q_0) {
        qc.x %q_11 : !qc.qubit
        qc.yield
      } : {!qc.qubit}, {!qc.qubit}
      scf.for %arg7 = %c0 to %c5 step %c1 {
        %9 = arith.subi %c4, %arg7 : index
        %q_11 = memref.load %arg1[%9] : memref<5x!qc.qubit>
        qc.h %q_11 : !qc.qubit
        %10 = arith.subi %c3, %arg7 : index
        %11 = scf.for %arg8 = %c0 to %9 step %c1 iter_args(%arg9 = %cst_4) -> (f64) {
          %12 = arith.subi %10, %arg8 : index
          %q_12 = memref.load %arg1[%12] : memref<5x!qc.qubit>
          %q_13 = memref.load %arg1[%9] : memref<5x!qc.qubit>
          qc.ctrl(%q_12) targets (%q_14 = %q_13) {
            qc.p(%arg9) %q_14 : !qc.qubit
            qc.yield
          } : {!qc.qubit}, {!qc.qubit}
          %13 = arith.mulf %arg9, %cst_5 : f64
          scf.yield %13 : f64
        }
      }
      %5 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg4, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_2 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.p(%15) %q_11 : !qc.qubit
        scf.yield %15 : f64
      }
      %6 = scf.for %arg7 = %c0 to %c5 step %c1 iter_args(%arg8 = %cst_3) -> (f64) {
        %9 = arith.index_castui %arg7 : index to i64
        %10 = arith.shrui %arg6, %9 : i64
        %11 = arith.trunci %10 : i64 to i1
        %12 = arith.mulf %arg8, %cst_5 : f64
        %13 = arith.uitofp %11 : i1 to f64
        %14 = arith.mulf %13, %cst_1 : f64
        %15 = arith.addf %12, %14 : f64
        %q_11 = memref.load %arg1[%arg7] : memref<5x!qc.qubit>
        qc.ctrl(%q, %q_6) targets (%q_12 = %q_11) {
          qc.p(%15) %q_12 : !qc.qubit
          qc.yield
        } : {!qc.qubit, !qc.qubit}, {!qc.qubit}
        scf.yield %15 : f64
      }
      %7 = arith.shli %arg6, %c1_i64 : i64
      %8 = arith.remui %7, %arg4 : i64
      scf.yield %8 : i64
    }
    scf.for %arg5 = %c0 to %c5 step %c1 {
      %2 = arith.subi %arg5, %c1 : index
      %3 = scf.for %arg6 = %c0 to %arg5 step %c1 iter_args(%arg7 = %cst) -> (f64) {
        %4 = arith.subi %2, %arg6 : index
        %q_7 = memref.load %arg1[%4] : memref<5x!qc.qubit>
        %q_8 = memref.load %arg1[%arg5] : memref<5x!qc.qubit>
        qc.ctrl(%q_7) targets (%q_9 = %q_8) {
          qc.p(%arg7) %q_9 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
        %5 = arith.mulf %arg7, %cst_5 : f64
        scf.yield %5 : f64
      }
      %q_6 = memref.load %arg1[%arg5] : memref<5x!qc.qubit>
      qc.h %q_6 : !qc.qubit
    }
    return
  }
  func.func @main() -> !cbit.reg<8> attributes {mqt.entry_point} {
    %c8 = arith.constant 8 : index
    %c6 = arith.constant 6 : index
    %cst = arith.constant 0.000000e+00 : f64
    %cst_0 = arith.constant -1.5707963267948966 : f64
    %cst_1 = arith.constant 5.000000e-01 : f64
    %c2 = arith.constant 2 : index
    %c7 = arith.constant 7 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %cst_2 = arith.constant dense<[2, 8, 4, 4]> : tensor<4xi64>
    %c15_i64 = arith.constant 15 : i64
    %q = qc.alloc : !qc.qubit
    %alloc = memref.alloc() {mqt.register_name = "value"} : memref<4x!qc.qubit>
    %alloc_3 = memref.alloc() {mqt.register_name = "accumulator"} : memref<5x!qc.qubit>
    %q_4 = qc.alloc : !qc.qubit
    %q_5 = memref.load %alloc[%c0] : memref<4x!qc.qubit>
    qc.x %q_5 : !qc.qubit
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<8>
    %0 = scf.for %arg0 = %c0 to %c6 step %c1 iter_args(%arg1 = %cst) -> (f64) {
      qc.h %q : !qc.qubit
      qc.p(%arg1) %q : !qc.qubit
      qc.h %q : !qc.qubit
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<8>
      qc.reset %q : !qc.qubit
      %2 = arith.mulf %arg1, %cst_1 : f64
      %3 = arith.uitofp %b : i1 to f64
      %4 = arith.mulf %3, %cst_0 : f64
      %5 = arith.addf %2, %4 : f64
      scf.yield %5 : f64
    }
    %1 = scf.for %arg0 = %c6 to %c8 step %c1 iter_args(%arg1 = %0) -> (f64) {
      %2 = arith.subi %c7, %arg0 : index
      %3 = arith.muli %2, %c2 : index
      %4 = arith.addi %3, %c1 : index
      %extracted = tensor.extract %cst_2[%3] : tensor<4xi64>
      %extracted_6 = tensor.extract %cst_2[%4] : tensor<4xi64>
      qc.h %q : !qc.qubit
      func.call @shor_multiply(%q, %alloc, %alloc_3, %q_4, %extracted, %extracted_6, %c15_i64) : (!qc.qubit, memref<4x!qc.qubit>, memref<5x!qc.qubit>, !qc.qubit, i64, i64, i64) -> ()
      qc.p(%arg1) %q : !qc.qubit
      qc.h %q : !qc.qubit
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg0] : !cbit.reg<8>
      qc.reset %q : !qc.qubit
      %5 = arith.mulf %arg1, %cst_1 : f64
      %6 = arith.uitofp %b : i1 to f64
      %7 = arith.mulf %6, %cst_0 : f64
      %8 = arith.addf %5, %7 : f64
      scf.yield %8 : f64
    }
    qc.dealloc %q : !qc.qubit
    qc.dealloc %q_4 : !qc.qubit
    memref.dealloc %alloc : memref<4x!qc.qubit>
    memref.dealloc %alloc_3 : memref<5x!qc.qubit>
    return %result : !cbit.reg<8>
  }
}
