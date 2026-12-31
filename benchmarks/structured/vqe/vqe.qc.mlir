module {
  func.func @main() -> !cbit.reg<6> attributes {mqt.entry_point} {
    %false = arith.constant false
    %c6 = arith.constant 6 : index
    %cst = arith.constant dense<0.000000e+00> : tensor<6xf64>
    %cst_0 = arith.constant 0.78539816339744828 : f64
    %cst_1 = arith.constant -1.5707963267948966 : f64
    %cst_2 = arith.constant 1.5707963267948966 : f64
    %c0_i64 = arith.constant 0 : i64
    %c3 = arith.constant 3 : index
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "qubits"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<6>
    %alloca = memref.alloca() : memref<6xf64>
    bufferization.materialize_in_destination %cst in writable %alloca : (tensor<6xf64>, memref<6xf64>) -> ()
    scf.for %arg0 = %c0 to %c6 step %c1 {
      %0 = memref.load %alloca[%arg0] : memref<6xf64>
      %1:2 = scf.for %arg1 = %c0 to %c2 step %c1 iter_args(%arg2 = %c0_i64, %arg3 = %c0_i64) -> (i64, i64) {
        %8 = arith.cmpi eq, %arg1, %c0 : index
        %9 = arith.select %8, %cst_2, %cst_1 : f64
        %10 = arith.addf %0, %9 : f64
        memref.store %10, %alloca[%arg0] : memref<6xf64>
        %11 = scf.for %arg4 = %c0 to %c2 step %c1 iter_args(%arg5 = %c0_i64) -> (i64) {
          scf.for %arg6 = %c0 to %c3 step %c1 {
            %q = memref.load %alloc[%arg6] : memref<3x!qc.qubit>
            %14 = memref.load %alloca[%arg6] : memref<6xf64>
            qc.ry(%14) %q : !qc.qubit
          }
          scf.for %arg6 = %c0 to %c2 step %c1 {
            %14 = arith.addi %arg6, %c1 : index
            %q = memref.load %alloc[%arg6] : memref<3x!qc.qubit>
            %q_3 = memref.load %alloc[%14] : memref<3x!qc.qubit>
            qc.ctrl(%q) targets (%q_4 = %q_3) {
              qc.x %q_4 : !qc.qubit
              qc.yield
            } : {!qc.qubit}, {!qc.qubit}
          }
          scf.for %arg6 = %c0 to %c3 step %c1 {
            %q = memref.load %alloc[%arg6] : memref<3x!qc.qubit>
            %14 = arith.addi %arg6, %c3 : index
            %15 = memref.load %alloca[%14] : memref<6xf64>
            qc.ry(%15) %q : !qc.qubit
          }
          %12 = arith.cmpi eq, %arg4, %c1 : index
          scf.if %12 {
            scf.for %arg6 = %c0 to %c3 step %c1 {
              %q = memref.load %alloc[%arg6] : memref<3x!qc.qubit>
              qc.h %q : !qc.qubit
            }
          }
          %13:2 = scf.for %arg6 = %c0 to %c3 step %c1 iter_args(%arg7 = %arg5, %arg8 = %false) -> (i64, i1) {
            %q = memref.load %alloc[%arg6] : memref<3x!qc.qubit>
            %b = qc.measure %q : !qc.qubit -> i1
            qc.reset %q : !qc.qubit
            %14 = arith.xori %b, %arg8 : i1
            %15 = arith.cmpi sgt, %arg6, %c0 : index
            %16 = arith.andi %15, %14 : i1
            %17 = arith.select %12, %b, %16 : i1
            %18 = arith.extui %17 : i1 to i64
            %19 = arith.addi %arg7, %18 : i64
            scf.yield %19, %b : i64, i1
          }
          scf.yield %13#0 : i64
        }
        scf.yield %arg3, %11 : i64, i64
      }
      %2 = arith.cmpi slt, %1#0, %1#1 : i64
      %3 = arith.cmpi sgt, %1#0, %1#1 : i64
      %4 = arith.addf %0, %cst_0 : f64
      %5 = arith.subf %0, %cst_0 : f64
      %6 = arith.select %3, %5, %0 : f64
      %7 = arith.select %2, %4, %6 : f64
      memref.store %7, %alloca[%arg0] : memref<6xf64>
    }
    scf.for %arg0 = %c0 to %c2 step %c1 {
      scf.for %arg1 = %c0 to %c3 step %c1 {
        %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
        %2 = memref.load %alloca[%arg1] : memref<6xf64>
        qc.ry(%2) %q : !qc.qubit
      }
      scf.for %arg1 = %c0 to %c2 step %c1 {
        %2 = arith.addi %arg1, %c1 : index
        %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
        %q_3 = memref.load %alloc[%2] : memref<3x!qc.qubit>
        qc.ctrl(%q) targets (%q_4 = %q_3) {
          qc.x %q_4 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
      }
      scf.for %arg1 = %c0 to %c3 step %c1 {
        %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
        %2 = arith.addi %arg1, %c3 : index
        %3 = memref.load %alloca[%2] : memref<6xf64>
        qc.ry(%3) %q : !qc.qubit
      }
      %0 = arith.cmpi eq, %arg0, %c1 : index
      scf.if %0 {
        scf.for %arg1 = %c0 to %c3 step %c1 {
          %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
          qc.h %q : !qc.qubit
        }
      }
      %1 = arith.select %0, %c0, %c3 : index
      scf.for %arg1 = %c0 to %c3 step %c1 {
        %2 = arith.addi %1, %arg1 : index
        %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
        %b = qc.measure %q : !qc.qubit -> i1
        cbit.store %b, %result[%2] : !cbit.reg<6>
        qc.reset %q : !qc.qubit
      }
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<6>
  }
}
