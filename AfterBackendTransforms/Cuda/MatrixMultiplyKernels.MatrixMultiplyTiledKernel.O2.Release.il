; stage: AfterBackendTransforms  backend: Cuda  opt: O2
; module: MatrixMultiplyTiledKernel  [intptr: i64]

%struct.0 = type { i64, i32 }
%struct.1 = type { ptr<float> addrspace(global), i64, i64, i64, i32 }
%struct.2 = type { i64, i64 }

@g0 = internal global float zeroinitializer ; shared
@g1 = internal global float zeroinitializer ; shared

define void @MatrixMultiplyTiledKernel(%struct.0 %p0, %struct.1 %p1, %struct.1 %p2, %struct.1 %p3, i32 %p4) {
entry:
  %0 = extractvalue %struct.1 %p1, 2 [Span: 2]
  %1 = extractvalue %struct.2 %0, 1
  %2 = trunc i64 %1 to i32
  %3 = extractvalue %struct.0 %p0, 0
  %4 = sext i32 %p4 to i64
  %5 = sdiv i64 %3, %4
  %6 = trunc i64 %5 to i32
  %7 = shl i32 %6, 1
  %8 = extractvalue %struct.0 %p0, 1
  %9 = ashr i32 %8, 1
  %10 = add i32 %7, %9
  %11 = extractvalue %struct.1 %p3, 2 [Span: 2]
  %12 = extractvalue %struct.2 %11, 0
  %13 = trunc i64 %12 to i32
  %14 = icmp sge i32 %10, %13
  %15 = extractvalue %struct.0 %p0, 0
  %16 = sext i32 %p4 to i64
  %17 = srem i64 %15, %16
  %18 = trunc i64 %17 to i32
  %19 = shl i32 %18, 1
  %20 = extractvalue %struct.0 %p0, 1
  %21 = srem i32 %20, 2
  %22 = add i32 %19, %21
  %23 = extractvalue %struct.1 %p3, 2 [Span: 2]
  %24 = extractvalue %struct.2 %23, 1
  %25 = trunc i64 %24 to i32
  %26 = icmp sge i32 %22, %25
  %27 = extractvalue %struct.1 %p3, 0
  %28 = extractvalue %struct.1 %p3, 4
  %29 = mul i32 %22, %28
  %30 = add i32 %10, %29
  %31 = getelementptr float, ptr %27, i32 %30
  %32 = extractvalue %struct.1 %p1, 0
  %33 = extractvalue %struct.1 %p1, 4
  %34 = addrspacecast ptr @g0 to ptr<float>
  %35 = shl i32 %21, 1
  %36 = add i32 %9, %35
  %37 = getelementptr float, ptr %34, i32 %36
  %38 = extractvalue %struct.1 %p2, 0
  %39 = extractvalue %struct.1 %p2, 4
  %40 = mul i32 %22, %39
  %41 = addrspacecast ptr @g1 to ptr<float>
  %42 = shl i32 %21, 1
  %43 = add i32 %9, %42
  %44 = getelementptr float, ptr %41, i32 %43
  %45 = getelementptr float, ptr @g0, i32 %9
  %46 = shl i32 %21, 1
  %47 = getelementptr float, ptr @g1, i32 %46
  %48 = add i32 %9, 2
  %49 = getelementptr float, ptr @g0, i32 %48
  %50 = shl i32 %21, 1
  %51 = add i32 %50, 1
  %52 = getelementptr float, ptr @g1, i32 %51
  br label %bb1

bb1:
  br label %bb2

bb2:
  %53 = phi i32 [ 0, %bb1 ], [ %55, %bb7 ]
  %54 = phi float [ 0.0, %bb1 ], [ %74, %bb7 ]
  %55 = add i32 %53, 2
  %56 = icmp slt i32 %53, %2
  %57 = add i32 %21, %53
  %58 = mul i32 %57, %33
  %59 = add i32 %10, %58
  %60 = getelementptr float, ptr %32, i32 %59
  %61 = add i32 %9, %53
  %62 = add i32 %61, %40
  %63 = getelementptr float, ptr %38, i32 %62
  br i1 %56, label %bb6, label %bb3

bb3:
  %64 = or i1 %14, %26
  br i1 %64, label %bb5, label %bb4

bb4:
  store float %54, ptr %31
  br label %bb5

bb5:
  ret void

bb6:
  %65 = load float, ptr %60
  store float %65, ptr %37
  %66 = load float, ptr %63
  store float %66, ptr %44
  call void @ilgpu.barrier.group()
  %67 = load float, ptr %45
  %68 = load float, ptr %47
  %69 = load float, ptr %49
  %70 = fmul float %67, %68
  %71 = fadd float %54, %70
  br label %bb7

bb7:
  %72 = load float, ptr %52
  call void @ilgpu.barrier.group()
  %73 = fmul float %69, %72
  %74 = fadd float %71, %73
  br label %bb2

}