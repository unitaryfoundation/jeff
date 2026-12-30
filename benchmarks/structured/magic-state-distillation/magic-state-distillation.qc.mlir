module {
  func.func private @distill_15_to_1_level_1(%q: !qc.qubit, %q_0: !qc.qubit, %q_1: !qc.qubit, %q_2: !qc.qubit, %q_3: !qc.qubit) -> i1 {
    qc.reset %q : !qc.qubit
    qc.h %q : !qc.qubit
    qc.reset %q_0 : !qc.qubit
    qc.h %q_0 : !qc.qubit
    qc.reset %q_1 : !qc.qubit
    qc.h %q_1 : !qc.qubit
    qc.reset %q_2 : !qc.qubit
    qc.h %q_2 : !qc.qubit
    qc.reset %q_3 : !qc.qubit
    qc.h %q_3 : !qc.qubit
    qc.t %q_0 : !qc.qubit
    qc.t %q_1 : !qc.qubit
    qc.t %q_2 : !qc.qubit
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_2 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_7 = %q_1) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_1) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_1 : !qc.qubit
    qc.ctrl(%q) targets (%q_7 = %q_1) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_1) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_2 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_2 : !qc.qubit
    qc.ctrl(%q) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_2) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_2) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_2) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_2) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_1) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_2) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.t %q_3 : !qc.qubit
    qc.ctrl(%q_0) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_7 = %q_3) {
      qc.x %q_7 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.h %q_0 : !qc.qubit
    %b = qc.measure %q_0 : !qc.qubit -> i1
    qc.h %q_1 : !qc.qubit
    %b_4 = qc.measure %q_1 : !qc.qubit -> i1
    %0 = arith.ori %b, %b_4 : i1
    qc.h %q_2 : !qc.qubit
    %b_5 = qc.measure %q_2 : !qc.qubit -> i1
    %1 = arith.ori %0, %b_5 : i1
    qc.h %q_3 : !qc.qubit
    %b_6 = qc.measure %q_3 : !qc.qubit -> i1
    %2 = arith.ori %1, %b_6 : i1
    return %2 : i1
  }
  func.func private @distill_15_to_1_level_2(%q: !qc.qubit, %q_0: !qc.qubit, %q_1: !qc.qubit, %q_2: !qc.qubit, %q_3: !qc.qubit, %q_4: !qc.qubit, %q_5: !qc.qubit, %q_6: !qc.qubit, %q_7: !qc.qubit, %q_8: !qc.qubit) -> i1 {
    %true = arith.constant true
    qc.reset %q : !qc.qubit
    qc.h %q : !qc.qubit
    qc.reset %q_0 : !qc.qubit
    qc.h %q_0 : !qc.qubit
    qc.reset %q_1 : !qc.qubit
    qc.h %q_1 : !qc.qubit
    qc.reset %q_2 : !qc.qubit
    qc.h %q_2 : !qc.qubit
    qc.reset %q_3 : !qc.qubit
    qc.h %q_3 : !qc.qubit
    %0 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    qc.ctrl(%q_0) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b = qc.measure %q_4 : !qc.qubit -> i1
    %1 = arith.xori %b, %true : i1
    scf.if %1 {
      qc.s %q_0 : !qc.qubit
    }
    %2 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %3 = arith.ori %0, %2 : i1
    qc.ctrl(%q_1) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_9 = qc.measure %q_4 : !qc.qubit -> i1
    %4 = arith.xori %b_9, %true : i1
    scf.if %4 {
      qc.s %q_1 : !qc.qubit
    }
    %5 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %6 = arith.ori %3, %5 : i1
    qc.ctrl(%q_2) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_10 = qc.measure %q_4 : !qc.qubit -> i1
    %7 = arith.xori %b_10, %true : i1
    scf.if %7 {
      qc.s %q_2 : !qc.qubit
    }
    %8 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %9 = arith.ori %6, %8 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_11 = qc.measure %q_4 : !qc.qubit -> i1
    %10 = arith.xori %b_11, %true : i1
    scf.if %10 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %11 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %12 = arith.ori %9, %11 : i1
    qc.ctrl(%q_2) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_12 = qc.measure %q_4 : !qc.qubit -> i1
    %13 = arith.xori %b_12, %true : i1
    scf.if %13 {
      qc.s %q_2 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_27 = %q_1) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_1) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %14 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %15 = arith.ori %12, %14 : i1
    qc.ctrl(%q_1) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_13 = qc.measure %q_4 : !qc.qubit -> i1
    %16 = arith.xori %b_13, %true : i1
    scf.if %16 {
      qc.s %q_1 : !qc.qubit
    }
    qc.ctrl(%q) targets (%q_27 = %q_1) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_1) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %17 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %18 = arith.ori %15, %17 : i1
    qc.ctrl(%q_2) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_14 = qc.measure %q_4 : !qc.qubit -> i1
    %19 = arith.xori %b_14, %true : i1
    scf.if %19 {
      qc.s %q_2 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %20 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %21 = arith.ori %18, %20 : i1
    qc.ctrl(%q_2) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_15 = qc.measure %q_4 : !qc.qubit -> i1
    %22 = arith.xori %b_15, %true : i1
    scf.if %22 {
      qc.s %q_2 : !qc.qubit
    }
    qc.ctrl(%q) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_2) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_2) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %23 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %24 = arith.ori %21, %23 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_16 = qc.measure %q_4 : !qc.qubit -> i1
    %25 = arith.xori %b_16, %true : i1
    scf.if %25 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_2) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %26 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %27 = arith.ori %24, %26 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_17 = qc.measure %q_4 : !qc.qubit -> i1
    %28 = arith.xori %b_17, %true : i1
    scf.if %28 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %29 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %30 = arith.ori %27, %29 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_18 = qc.measure %q_4 : !qc.qubit -> i1
    %31 = arith.xori %b_18, %true : i1
    scf.if %31 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_2) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %32 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %33 = arith.ori %30, %32 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_19 = qc.measure %q_4 : !qc.qubit -> i1
    %34 = arith.xori %b_19, %true : i1
    scf.if %34 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %35 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %36 = arith.ori %33, %35 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_20 = qc.measure %q_4 : !qc.qubit -> i1
    %37 = arith.xori %b_20, %true : i1
    scf.if %37 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_1) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %38 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %39 = arith.ori %36, %38 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_21 = qc.measure %q_4 : !qc.qubit -> i1
    %40 = arith.xori %b_21, %true : i1
    scf.if %40 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_2) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %41 = call @distill_15_to_1_level_1(%q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    %42 = arith.ori %39, %41 : i1
    qc.ctrl(%q_3) targets (%q_27 = %q_4) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    %b_22 = qc.measure %q_4 : !qc.qubit -> i1
    %43 = arith.xori %b_22, %true : i1
    scf.if %43 {
      qc.s %q_3 : !qc.qubit
    }
    qc.ctrl(%q_0) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.ctrl(%q_1) targets (%q_27 = %q_3) {
      qc.x %q_27 : !qc.qubit
      qc.yield
    } : {!qc.qubit}, {!qc.qubit}
    qc.h %q_0 : !qc.qubit
    %b_23 = qc.measure %q_0 : !qc.qubit -> i1
    %44 = arith.ori %42, %b_23 : i1
    qc.h %q_1 : !qc.qubit
    %b_24 = qc.measure %q_1 : !qc.qubit -> i1
    %45 = arith.ori %44, %b_24 : i1
    qc.h %q_2 : !qc.qubit
    %b_25 = qc.measure %q_2 : !qc.qubit -> i1
    %46 = arith.ori %45, %b_25 : i1
    qc.h %q_3 : !qc.qubit
    %b_26 = qc.measure %q_3 : !qc.qubit -> i1
    %47 = arith.ori %46, %b_26 : i1
    return %47 : i1
  }
  func.func @main() -> !cbit.reg<2> attributes {mqt.entry_point} {
    %c9 = arith.constant 9 : index
    %c8 = arith.constant 8 : index
    %c7 = arith.constant 7 : index
    %c6 = arith.constant 6 : index
    %c5 = arith.constant 5 : index
    %c4 = arith.constant 4 : index
    %c3 = arith.constant 3 : index
    %c2 = arith.constant 2 : index
    %c1 = arith.constant 1 : index
    %c0 = arith.constant 0 : index
    %alloc = memref.alloc() {mqt.register_name = "magic"} : memref<10x!qc.qubit>
    %q = memref.load %alloc[%c0] : memref<10x!qc.qubit>
    %q_0 = memref.load %alloc[%c1] : memref<10x!qc.qubit>
    %q_1 = memref.load %alloc[%c2] : memref<10x!qc.qubit>
    %q_2 = memref.load %alloc[%c3] : memref<10x!qc.qubit>
    %q_3 = memref.load %alloc[%c4] : memref<10x!qc.qubit>
    %q_4 = memref.load %alloc[%c5] : memref<10x!qc.qubit>
    %q_5 = memref.load %alloc[%c6] : memref<10x!qc.qubit>
    %q_6 = memref.load %alloc[%c7] : memref<10x!qc.qubit>
    %q_7 = memref.load %alloc[%c8] : memref<10x!qc.qubit>
    %q_8 = memref.load %alloc[%c9] : memref<10x!qc.qubit>
    %result = cbit.alloc(#cbit.init<zero>) {mqt.register_name = "result"} : !cbit.reg<2>
    %0 = call @distill_15_to_1_level_2(%q, %q_0, %q_1, %q_2, %q_3, %q_4, %q_5, %q_6, %q_7, %q_8) : (!qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit, !qc.qubit) -> i1
    qc.t %q : !qc.qubit
    qc.h %q : !qc.qubit
    %b = qc.measure %q : !qc.qubit -> i1
    cbit.store %b, %result[%c0] : !cbit.reg<2>
    qc.reset %q : !qc.qubit
    scf.if %0 {
      qc.x %q : !qc.qubit
    }
    %b_9 = qc.measure %q : !qc.qubit -> i1
    cbit.store %b_9, %result[%c1] : !cbit.reg<2>
    memref.dealloc %alloc : memref<10x!qc.qubit>
    return %result : !cbit.reg<2>
  }
}
