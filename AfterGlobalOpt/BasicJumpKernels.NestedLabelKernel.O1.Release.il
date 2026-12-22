; stage: AfterGlobalOpt  opt: O1
; module: NestedLabelKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @NestedLabelKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = icmp ne i32 %p2, 0
  %1 = mul i32 %p2, 3
  %2 = extractvalue %struct.0 %p1, 0
  %3 = getelementptr i32, ptr %2, i32 %p0
  br i1 %0, label %bb3, label %bb1

bb1:
  br label %bb2

bb2:
  br label %bb7

bb3:
  %4 = icmp ne i32 %p2, 1
  br i1 %4, label %bb6, label %bb4

bb4:
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %5 = phi i32 [ 100, %bb2 ], [ 200, %bb5 ], [ %1, %bb6 ]
  store i32 %5, ptr %3
  ret void

}