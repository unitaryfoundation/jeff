module {
  func.func @main(%arg0: tensor<9xf64> {mqt.input_name = "thetas"}) -> !cbit.reg<3> attributes {mqt.entry_point} {
    %c2 = arith.constant 2 : index
    %c9 = arith.constant 9 : index
    %c1 = arith.constant 1 : index
    %c3 = arith.constant 3 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "qubits"} : memref<3x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<3>
    scf.for %arg1 = %c0 to %c3 step %c1 {
      %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
      %extracted = tensor.extract %arg0[%arg1] : tensor<9xf64>
      qc.ry(%extracted) %q : !qc.qubit
    }
    scf.for %arg1 = %c3 to %c9 step %c3 {
      scf.for %arg2 = %c0 to %c2 step %c1 {
        %0 = arith.addi %arg2, %c1 : index
        %q = memref.load %alloc[%arg2] : memref<3x!qc.qubit>
        %q_0 = memref.load %alloc[%0] : memref<3x!qc.qubit>
        qc.ctrl(%q) targets (%q_1 = %q_0) {
          qc.x %q_1 : !qc.qubit
          qc.yield
        } : {!qc.qubit}, {!qc.qubit}
      }
      scf.for %arg2 = %c0 to %c3 step %c1 {
        %q = memref.load %alloc[%arg2] : memref<3x!qc.qubit>
        %0 = arith.addi %arg2, %arg1 : index
        %extracted = tensor.extract %arg0[%0] : tensor<9xf64>
        qc.ry(%extracted) %q : !qc.qubit
      }
    }
    scf.for %arg1 = %c0 to %c3 step %c1 {
      %q = memref.load %alloc[%arg1] : memref<3x!qc.qubit>
      %b = qc.measure %q : !qc.qubit -> i1
      cbit.store %b, %result[%arg1] : !cbit.reg<3>
    }
    memref.dealloc %alloc : memref<3x!qc.qubit>
    return %result : !cbit.reg<3>
  }
}
