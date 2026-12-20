; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: SharedMemoryVariableKernel  [intptr: i64]

@g0 = internal global i32 zeroinitializer ; shared

define void @SharedMemoryVariableKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call i32 @ilgpu.group.index()
  %1 = icmp sge i32 %0, 32
  %2 = addrspacecast ptr @g0 to ptr<i32>
  %3 = getelementptr i32, ptr %2, i32 %0
  %4 = shl i32 %0, 1
  %5 = icmp sge i32 %0, 32
  %6 = getelementptr i32, ptr @g0, i32 %0
  %7 = getelementptr i32, ptr %p1, i32 %p0
  br i1 %1, label %bb2, label %bb1

bb1:
  store i32 %4, ptr %3
  br label %bb2

bb2:
  call void @ilgpu.barrier.group()
  br i1 %5, label %bb4, label %bb3

bb3:
  %8 = load i32, ptr %6
  store i32 %8, ptr %7
  br label %bb4

bb4:
  ret void

}

