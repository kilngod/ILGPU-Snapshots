; stage: AfterBackendTransforms  backend: CPU  opt: O2
; module: SharedMemoryVariableKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

@g0 = internal global i32 zeroinitializer ; shared

define void @SharedMemoryVariableKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ilgpu.group.index()
  %1 = icmp sge i32 %0, 32
  %2 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 32)
  %3 = bitcast %view.i32 %2 to %view.i32
  %4 = getelementptr i32, ptr %3, i32 %0
  %5 = shl i32 %0, 1
  %6 = icmp sge i32 %0, 32
  %7 = getelementptr i32, ptr %2, i32 %0
  %8 = extractvalue %struct.0 %p1, 0
  %9 = getelementptr i32, ptr %8, i32 %p0
  br i1 %1, label %bb2, label %bb1

bb1:
  store i32 %5, ptr %4
  br label %bb2

bb2:
  call void @ilgpu.barrier.group()
  br i1 %6, label %bb4, label %bb3

bb3:
  %10 = load i32, ptr %7
  store i32 %10, ptr %9
  br label %bb4

bb4:
  ret void

}

