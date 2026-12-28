; stage: AfterGlobalOpt  opt: O2
; module: DeepPhiKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @DeepPhiKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = icmp sle i32 %p2, 100
  %1 = icmp sle i32 %p2, 200
  %2 = icmp sle i32 %p2, 300
  %3 = select i1 %2, i32 3, i32 4
  %4 = select i1 %1, i32 2, i32 %3
  %5 = extractvalue %struct.0 %p1, 0
  %6 = getelementptr i32, ptr %5, i32 %p0
  br i1 %0, label %bb3, label %bb1

bb1:
  br label %bb2

bb2:
  br label %bb4

bb3:
  br label %bb4

bb4:
  %7 = phi i32 [ %4, %bb2 ], [ 1, %bb3 ]
  store i32 %7, ptr %6
  ret void

}

