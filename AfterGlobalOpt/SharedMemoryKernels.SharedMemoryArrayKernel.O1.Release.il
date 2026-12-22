; stage: AfterGlobalOpt  opt: O1
; module: SharedMemoryArrayKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

@g0 = internal global i32 zeroinitializer ; shared

define void @SharedMemoryArrayKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ilgpu.group.index()
  %1 = icmp sge i32 %0, 64
  %2 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 64)
  %3 = bitcast %view.i32 %2 to %view.i32
  %4 = getelementptr i32, ptr %3, i32 %0
  %5 = add i32 %0, 1
  %6 = call i32 @ilgpu.group.dim()
  %7 = srem i32 %5, %6
  %8 = getelementptr i32, ptr %2, i32 %7
  %9 = extractvalue %struct.0 %p1, 0
  %10 = getelementptr i32, ptr %9, i32 %p0
  %11 = getelementptr i32, ptr %2, i32 %0
  %12 = extractvalue %struct.0 %p1, 0
  %13 = getelementptr i32, ptr %12, i32 %p0
  br i1 %1, label %bb2, label %bb1

bb1:
  store i32 %p0, ptr %4
  br label %bb2

bb2:
  call void @ilgpu.barrier.group()
  %14 = icmp sge i32 %0, 64
  br i1 %14, label %bb7, label %bb3

bb3:
  %15 = icmp sge i32 %7, 64
  br i1 %15, label %bb5, label %bb4

bb4:
  %16 = load i32, ptr %8
  store i32 %16, ptr %10
  br label %bb6

bb5:
  %17 = load i32, ptr %11
  store i32 %17, ptr %13
  br label %bb6

bb6:
  br label %bb7

bb7:
  ret void

}