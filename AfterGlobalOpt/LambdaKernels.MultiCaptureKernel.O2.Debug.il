; stage: AfterGlobalOpt  opt: O2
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
  %4 = extractvalue %struct.0 %p1, 1
  %5 = icmp sge i64 %4, -2147483648
  %6 = icmp sle i64 %4, 2147483647
  %7 = and i1 %5, %6
  %8 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %7, ptr %8)
  %9 = icmp sge i32 %p0, 0
  %10 = trunc i64 %4 to i32
  %11 = icmp slt i32 %p0, %10
  %12 = and i1 %9, %11
  %13 = icmp eq i32 %p0, 0
  %14 = icmp eq i32 %10, 0
  %15 = and i1 %13, %14
  %16 = or i1 %12, %15
  %17 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %16, ptr %17)
  %18 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 0
  %19 = load i32, ptr %18
  %20 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  %21 = load i32, ptr %20
  %22 = extractvalue %struct.0 %p1, 0
  %23 = getelementptr i32, ptr %22, i32 %p0
  %24 = mul i32 %p0, %19
  %25 = add i32 %24, %21
  store i32 %25, ptr %23
  ret void

}

