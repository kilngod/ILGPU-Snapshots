; stage: AfterBackendTransforms  backend: OpenCL  opt: O2
; module: MatrixMultiplyTiledKernel  [intptr: i64]

%struct.0 = type { i64, i32 }

@g0 = internal global float zeroinitializer ; shared
@g1 = internal global float zeroinitializer ; shared

define void @MatrixMultiplyTiledKernel(%struct.0 %p0, i32 %p1, ptr<float> addrspace(global) %p2, i64 %p3, i64 %p4, i64 %p5, i32 %p6, ptr<float> addrspace(global) %p7, i64 %p8, i64 %p9, i64 %p10, i32 %p11, ptr<float> addrspace(global) %p12, i64 %p13, i64 %p14, i64 %p15, i32 %p16) {
entry:
  %0 = trunc i64 %p5 to i32
  %1 = extractvalue %struct.0 %p0, 0
  %2 = sext i32 %p1 to i64
  %3 = sdiv i64 %1, %2
  %4 = trunc i64 %3 to i32
  %5 = shl i32 %4, 1
  %6 = extractvalue %struct.0 %p0, 1
  %7 = ashr i32 %6, 1
  %8 = add i32 %5, %7
  %9 = trunc i64 %p14 to i32
  %10 = icmp sge i32 %8, %9
  %11 = extractvalue %struct.0 %p0, 0
  %12 = sext i32 %p1 to i64
  %13 = srem i64 %11, %12
  %14 = trunc i64 %13 to i32
  %15 = shl i32 %14, 1
  %16 = extractvalue %struct.0 %p0, 1
  %17 = srem i32 %16, 2
  %18 = add i32 %15, %17
  %19 = trunc i64 %p15 to i32
  %20 = icmp sge i32 %18, %19
  %21 = or i1 %10, %20
  %22 = mul i32 %18, %p16
  %23 = add i32 %8, %22
  %24 = getelementptr float, ptr %p12, i32 %23
  %25 = addrspacecast ptr @g0 to ptr<float>
  %26 = shl i32 %17, 1
  %27 = add i32 %7, %26
  %28 = getelementptr float, ptr %25, i32 %27
  %29 = mul i32 %18, %p11
  %30 = addrspacecast ptr @g1 to ptr<float>
  %31 = shl i32 %17, 1
  %32 = add i32 %7, %31
  %33 = getelementptr float, ptr %30, i32 %32
  %34 = getelementptr float, ptr @g0, i32 %7
  %35 = shl i32 %17, 1
  %36 = getelementptr float, ptr @g1, i32 %35
  %37 = add i32 %7, 2
  %38 = getelementptr float, ptr @g0, i32 %37
  %39 = shl i32 %17, 1
  %40 = add i32 %39, 1
  %41 = getelementptr float, ptr @g1, i32 %40
  br label %bb1

bb1:
  br label %bb2

bb2:
  %42 = phi i32 [ 0, %bb1 ], [ %44, %bb7 ]
  %43 = phi float [ 0.0, %bb1 ], [ %62, %bb7 ]
  %44 = add i32 %42, 2
  %45 = icmp slt i32 %42, %0
  %46 = add i32 %17, %42
  %47 = mul i32 %46, %p6
  %48 = add i32 %8, %47
  %49 = getelementptr float, ptr %p2, i32 %48
  %50 = add i32 %7, %42
  %51 = add i32 %50, %29
  %52 = getelementptr float, ptr %p7, i32 %51
  br i1 %45, label %bb6, label %bb3

bb3:
  br i1 %21, label %bb5, label %bb4

bb4:
  store float %43, ptr %24
  br label %bb5

bb5:
  ret void

bb6:
  %53 = load float, ptr %49
  store float %53, ptr %28
  %54 = load float, ptr %52
  store float %54, ptr %33
  call void @ilgpu.barrier.group()
  %55 = load float, ptr %34
  %56 = load float, ptr %36
  %57 = load float, ptr %38
  %58 = fmul float %55, %56
  %59 = fadd float %43, %58
  br label %bb7

bb7:
  %60 = load float, ptr %41
  call void @ilgpu.barrier.group()
  %61 = fmul float %57, %60
  %62 = fadd float %59, %61
  br label %bb2

}

