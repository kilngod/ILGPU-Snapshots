; stage: AfterGlobalOpt  opt: O2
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
  %10 = extractvalue %struct.0 %p1, 1
  %11 = icmp sge i64 %10, -2147483648
  %12 = icmp sle i64 %10, 2147483647
  %13 = and i1 %11, %12
  %14 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %15 = icmp sge i32 %p0, 0
  %16 = trunc i64 %10 to i32
  %17 = icmp slt i32 %p0, %16
  %18 = and i1 %15, %17
  %19 = icmp eq i32 %p0, 0
  %20 = icmp eq i32 %16, 0
  %21 = and i1 %19, %20
  %22 = or i1 %18, %21
  %23 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %24 = getelementptr i32, ptr %2, i32 %8
  %25 = extractvalue %struct.0 %p1, 0
  %26 = getelementptr i32, ptr %25, i32 %p0
  %27 = extractvalue %struct.0 %p1, 1
  %28 = icmp sge i64 %27, -2147483648
  %29 = icmp sle i64 %27, 2147483647
  %30 = and i1 %28, %29
  %31 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %32 = icmp sge i32 %p0, 0
  %33 = trunc i64 %27 to i32
  %34 = icmp slt i32 %p0, %33
  %35 = and i1 %32, %34
  %36 = icmp eq i32 %p0, 0
  %37 = icmp eq i32 %33, 0
  %38 = and i1 %36, %37
  %39 = or i1 %35, %38
  %40 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %41 = getelementptr i32, ptr %2, i32 %0
  %42 = extractvalue %struct.0 %p1, 0
  %43 = getelementptr i32, ptr %42, i32 %p0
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
  call void @ilgpu.debug.assert(i1 %13, ptr %14)
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  %44 = load i32, ptr %24
  store i32 %44, ptr %26
  br label %bb6

bb5:
  call void @ilgpu.debug.assert(i1 %30, ptr %31)
  call void @ilgpu.debug.assert(i1 %39, ptr %40)
  %45 = load i32, ptr %41
  store i32 %45, ptr %43
  br label %bb6

bb6:
  br label %bb7

bb7:
  ret void

}

