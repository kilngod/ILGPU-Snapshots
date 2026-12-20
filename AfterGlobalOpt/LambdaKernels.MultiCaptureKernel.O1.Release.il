; stage: AfterGlobalOpt  opt: O1
; module: MultiCaptureKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%struct.1 = type { i32, i32 }

@g0 = internal global %struct.1 zeroinitializer ; local

define void @MultiCaptureKernel(i32 %p0, %struct.0 %p1, i32 %p2, i32 %p3) {
entry:
  %0 = call ptr<%struct.1> addrspace(local) @ilgpu.gc_init(@g0)
  %1 = addrspacecast ptr %0 to ptr<%struct.1>
  %2 = getelementptr inbounds %struct.1, ptr %1, i32 0, i32 0
  store i32 %p2, ptr %2
  %3 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  store i32 %p3, ptr %3
  %4 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 0
  %5 = load i32, ptr %4
  %6 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  %7 = load i32, ptr %6
  %8 = extractvalue %struct.0 %p1, 0
  %9 = getelementptr i32, ptr %8, i32 %p0
  %10 = mul i32 %p0, %5
  %11 = add i32 %10, %7
  store i32 %11, ptr %9
  ret void

}

