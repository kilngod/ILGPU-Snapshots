; stage: AfterGlobalOpt  opt: O1
; module: IfChainKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @IfChainKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = icmp ne i32 %p2, 0
  %1 = extractvalue %struct.0 %p1, 1
  %2 = icmp sge i64 %1, -2147483648
  %3 = icmp sle i64 %1, 2147483647
  %4 = and i1 %2, %3
  %5 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %6 = icmp sge i32 %p0, 0
  %7 = trunc i64 %1 to i32
  %8 = icmp slt i32 %p0, %7
  %9 = and i1 %6, %8
  %10 = icmp eq i32 %p0, 0
  %11 = icmp eq i32 %7, 0
  %12 = and i1 %10, %11
  %13 = or i1 %9, %12
  %14 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %15 = extractvalue %struct.0 %p1, 0
  %16 = getelementptr i32, ptr %15, i32 %p0
  %17 = extractvalue %struct.0 %p1, 1
  %18 = icmp sge i64 %17, -2147483648
  %19 = icmp sle i64 %17, 2147483647
  %20 = and i1 %18, %19
  %21 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %22 = icmp sge i32 %p0, 0
  %23 = trunc i64 %17 to i32
  %24 = icmp slt i32 %p0, %23
  %25 = and i1 %22, %24
  %26 = icmp eq i32 %p0, 0
  %27 = icmp eq i32 %23, 0
  %28 = and i1 %26, %27
  %29 = or i1 %25, %28
  %30 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %31 = extractvalue %struct.0 %p1, 0
  %32 = getelementptr i32, ptr %31, i32 %p0
  %33 = extractvalue %struct.0 %p1, 1
  %34 = icmp sge i64 %33, -2147483648
  %35 = icmp sle i64 %33, 2147483647
  %36 = and i1 %34, %35
  %37 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %38 = icmp sge i32 %p0, 0
  %39 = trunc i64 %33 to i32
  %40 = icmp slt i32 %p0, %39
  %41 = and i1 %38, %40
  %42 = icmp eq i32 %p0, 0
  %43 = icmp eq i32 %39, 0
  %44 = and i1 %42, %43
  %45 = or i1 %41, %44
  %46 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %47 = extractvalue %struct.0 %p1, 0
  %48 = getelementptr i32, ptr %47, i32 %p0
  %49 = extractvalue %struct.0 %p1, 1
  %50 = icmp sge i64 %49, -2147483648
  %51 = icmp sle i64 %49, 2147483647
  %52 = and i1 %50, %51
  %53 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %54 = icmp sge i32 %p0, 0
  %55 = trunc i64 %49 to i32
  %56 = icmp slt i32 %p0, %55
  %57 = and i1 %54, %56
  %58 = icmp eq i32 %p0, 0
  %59 = icmp eq i32 %55, 0
  %60 = and i1 %58, %59
  %61 = or i1 %57, %60
  %62 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %63 = extractvalue %struct.0 %p1, 0
  %64 = getelementptr i32, ptr %63, i32 %p0
  br i1 %0, label %bb2, label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %4, ptr %5)
  call void @ilgpu.debug.assert(i1 %13, ptr %14)
  store i32 10, ptr %16
  br label %bb7

bb2:
  %65 = icmp ne i32 %p2, 1
  br i1 %65, label %bb4, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %20, ptr %21)
  call void @ilgpu.debug.assert(i1 %29, ptr %30)
  store i32 20, ptr %32
  br label %bb7

bb4:
  %66 = icmp ne i32 %p2, 2
  br i1 %66, label %bb6, label %bb5

bb5:
  call void @ilgpu.debug.assert(i1 %36, ptr %37)
  call void @ilgpu.debug.assert(i1 %45, ptr %46)
  store i32 30, ptr %48
  br label %bb7

bb6:
  call void @ilgpu.debug.assert(i1 %52, ptr %53)
  call void @ilgpu.debug.assert(i1 %61, ptr %62)
  store i32 40, ptr %64
  br label %bb7

bb7:
  ret void

}