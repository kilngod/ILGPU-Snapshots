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
  %8 = extractvalue %struct.0 %p1, 1
  %9 = icmp sge i64 %8, -2147483648
  %10 = icmp sle i64 %8, 2147483647
  %11 = and i1 %9, %10
  %12 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %13 = icmp sge i32 %p0, 0
  %14 = trunc i64 %8 to i32
  %15 = icmp slt i32 %p0, %14
  %16 = and i1 %13, %15
  %17 = icmp eq i32 %p0, 0
  %18 = icmp eq i32 %14, 0
  %19 = and i1 %17, %18
  %20 = or i1 %16, %19
  %21 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %22 = getelementptr i32, ptr %2, i32 %7
  %23 = extractvalue %struct.0 %p1, 0
  %24 = getelementptr i32, ptr %23, i32 %p0
  %25 = extractvalue %struct.0 %p1, 1
  %26 = icmp sge i64 %25, -2147483648
  %27 = icmp sle i64 %25, 2147483647
  %28 = and i1 %26, %27
  %29 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %30 = icmp sge i32 %p0, 0
  %31 = trunc i64 %25 to i32
  %32 = icmp slt i32 %p0, %31
  %33 = and i1 %30, %32
  %34 = icmp eq i32 %p0, 0
  %35 = icmp eq i32 %31, 0
  %36 = and i1 %34, %35
  %37 = or i1 %33, %36
  %38 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %39 = getelementptr i32, ptr %2, i32 %0
  %40 = extractvalue %struct.0 %p1, 0
  %41 = getelementptr i32, ptr %40, i32 %p0
  br i1 %1, label %bb2, label %bb1

bb1:
  store i32 %p0, ptr %4
  br label %bb2

bb2:
  call void @ilgpu.barrier.group()
  %42 = icmp sge i32 %0, 64
  br i1 %42, label %bb7, label %bb3

bb3:
  %43 = icmp sge i32 %7, 64
  br i1 %43, label %bb5, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %11, ptr %12)
  call void @ilgpu.debug.assert(i1 %20, ptr %21)
  %44 = load i32, ptr %22
  store i32 %44, ptr %24
  br label %bb6

bb5:
  call void @ilgpu.debug.assert(i1 %28, ptr %29)
  call void @ilgpu.debug.assert(i1 %37, ptr %38)
  %45 = load i32, ptr %39
  store i32 %45, ptr %41
  br label %bb6

bb6:
  br label %bb7

bb7:
  ret void

}