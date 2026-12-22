; stage: AfterGlobalOpt  opt: O1
; module: NestedIfKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @NestedIfKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = icmp sle i32 %p2, 10
  %1 = extractvalue %struct.0 %p1, 0
  %2 = getelementptr i32, ptr %1, i32 %p0
  %3 = extractvalue %struct.0 %p1, 0
  %4 = getelementptr i32, ptr %3, i32 %p0
  %5 = extractvalue %struct.0 %p1, 0
  %6 = getelementptr i32, ptr %5, i32 %p0
  br i1 %0, label %bb5, label %bb1

bb1:
  %7 = icmp sle i32 %p2, 20
  br i1 %7, label %bb3, label %bb2

bb2:
  store i32 3, ptr %2
  br label %bb4

bb3:
  store i32 2, ptr %4
  br label %bb4

bb4:
  br label %bb6

bb5:
  store i32 1, ptr %6
  br label %bb6

bb6:
  ret void

}