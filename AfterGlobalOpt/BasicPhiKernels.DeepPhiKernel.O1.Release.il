; stage: AfterGlobalOpt  opt: O1
; module: DeepPhiKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @DeepPhiKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = icmp sle i32 %p2, 100
  %1 = icmp sle i32 %p2, 300
  %2 = select i1 %1, i32 3, i32 4
  %3 = extractvalue %struct.0 %p1, 0
  %4 = getelementptr i32, ptr %3, i32 %p0
  br i1 %0, label %bb6, label %bb1

bb1:
  %5 = icmp sle i32 %p2, 200
  br i1 %5, label %bb4, label %bb2

bb2:
  br label %bb3

bb3:
  br label %bb5

bb4:
  br label %bb5

bb5:
  %6 = phi i32 [ %2, %bb3 ], [ 2, %bb4 ]
  br label %bb7

bb6:
  br label %bb7

bb7:
  %7 = phi i32 [ %6, %bb5 ], [ 1, %bb6 ]
  store i32 %7, ptr %4
  ret void

}

