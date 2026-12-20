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
  %5 = icmp sge i32 %0, 64
  %6 = add i32 %0, 1
  %7 = call i32 @ilgpu.group.dim()
  %8 = srem i32 %6, %7
  %9 = icmp sge i32 %8, 64
  %10 = getelementptr i32, ptr %2, i32 %8
  %11 = extractvalue %struct.0 %p1, 0
  %12 = getelementptr i32, ptr %11, i32 %p0
  %13 = getelementptr i32, ptr %2, i32 %0
  %14 = extractvalue %struct.0 %p1, 0
  %15 = getelementptr i32, ptr %14, i32 %p0
  br i1 %1, label %bb2, label %bb1

bb1:
  store i32 %p0, ptr %4
  br label %bb2

bb2:
  call void @ilgpu.barrier.group()
  br i1 %5, label %bb7, label %bb3

bb3:
  br i1 %9, label %bb5, label %bb4

bb4:
  %16 = load i32, ptr %10
  store i32 %16, ptr %12
  br label %bb6

bb5:
  %17 = load i32, ptr %13
  store i32 %17, ptr %15
  br label %bb6

bb6:
  br label %bb7

bb7:
  ret void

}

