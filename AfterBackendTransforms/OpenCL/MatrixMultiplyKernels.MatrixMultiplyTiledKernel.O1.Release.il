; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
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
  %21 = mul i32 %18, %p16
  %22 = add i32 %8, %21
  %23 = getelementptr float, ptr %p12, i32 %22
  %24 = addrspacecast ptr @g0 to ptr<float>
  %25 = shl i32 %17, 1
  %26 = add i32 %7, %25
  %27 = getelementptr float, ptr %24, i32 %26
  %28 = mul i32 %18, %p11
  %29 = addrspacecast ptr @g1 to ptr<float>
  %30 = shl i32 %17, 1
  %31 = add i32 %7, %30
  %32 = getelementptr float, ptr %29, i32 %31
  %33 = getelementptr float, ptr @g0, i32 %7
  %34 = shl i32 %17, 1
  %35 = getelementptr float, ptr @g1, i32 %34
  %36 = add i32 %7, 2
  %37 = getelementptr float, ptr @g0, i32 %36
  %38 = shl i32 %17, 1
  %39 = add i32 %38, 1
  %40 = getelementptr float, ptr @g1, i32 %39
  br label %bb1

bb1:
  br label %bb2

bb2:
  %41 = phi i32 [ 0, %bb1 ], [ %43, %bb7 ]
  %42 = phi float [ 0.0, %bb1 ], [ %62, %bb7 ]
  %43 = add i32 %41, 2
  %44 = icmp slt i32 %41, %0
  %45 = add i32 %17, %41
  %46 = mul i32 %45, %p6
  %47 = add i32 %8, %46
  %48 = getelementptr float, ptr %p2, i32 %47
  %49 = add i32 %7, %41
  %50 = add i32 %49, %28
  %51 = getelementptr float, ptr %p7, i32 %50
  br i1 %44, label %bb6, label %bb3

bb3:
  %52 = or i1 %10, %20
  br i1 %52, label %bb5, label %bb4

bb4:
  store float %42, ptr %23
  br label %bb5

bb5:
  ret void

bb6:
  %53 = load float, ptr %48
  store float %53, ptr %27
  %54 = load float, ptr %51
  store float %54, ptr %32
  call void @ilgpu.barrier.group()
  %55 = load float, ptr %33
  %56 = load float, ptr %35
  %57 = load float, ptr %37
  %58 = fmul float %55, %56
  %59 = fadd float %42, %58
  br label %bb7

bb7:
  %60 = load float, ptr %40
  call void @ilgpu.barrier.group()
  %61 = fmul float %57, %60
  %62 = fadd float %59, %61
  br label %bb2

}