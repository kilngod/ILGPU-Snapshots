; stage: AfterBackendTransforms  backend: CPU  opt: O1
; module: MatrixMultiplyTiledKernel  [intptr: i64]

%struct.0 = type { i64, i32 }
%view.float = view float
%struct.1 = type { %view.float, i64, i64, i32 }
%struct.2 = type { i64, i64 }

@g0 = internal global float zeroinitializer ; shared
@g1 = internal global float zeroinitializer ; shared

define void @MatrixMultiplyTiledKernel(%struct.0 %p0, %struct.1 %p1, %struct.1 %p2, %struct.1 %p3, i32 %p4) {
entry:
  %0 = extractvalue %struct.1 %p1, 1 [Span: 2]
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
  %11 = extractvalue %struct.1 %p3, 1 [Span: 2]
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
  %23 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %24 = extractvalue %struct.2 %23, 1
  %25 = trunc i64 %24 to i32
  %26 = icmp sge i32 %22, %25
  %27 = extractvalue %struct.1 %p3, 0
  %28 = extractvalue %struct.1 %p3, 3
  %29 = mul i32 %22, %28
  %30 = add i32 %10, %29
  %31 = getelementptr float, ptr %27, i32 %30
  %32 = extractvalue %struct.1 %p1, 0
  %33 = extractvalue %struct.1 %p1, 3
  %34 = call %view.float @ilgpu.view.new(ptr @g0, i64 4)
  %35 = bitcast %view.float %34 to %view.float
  %36 = shl i32 %21, 1
  %37 = add i32 %9, %36
  %38 = getelementptr float, ptr %35, i32 %37
  %39 = extractvalue %struct.1 %p2, 0
  %40 = extractvalue %struct.1 %p2, 3
  %41 = mul i32 %22, %40
  %42 = call %view.float @ilgpu.view.new(ptr @g1, i64 4)
  %43 = bitcast %view.float %42 to %view.float
  %44 = shl i32 %21, 1
  %45 = add i32 %9, %44
  %46 = getelementptr float, ptr %43, i32 %45
  %47 = getelementptr float, ptr %34, i32 %9
  %48 = shl i32 %21, 1
  %49 = getelementptr float, ptr %42, i32 %48
  %50 = add i32 %9, 2
  %51 = getelementptr float, ptr %34, i32 %50
  %52 = shl i32 %21, 1
  %53 = add i32 %52, 1
  %54 = getelementptr float, ptr %42, i32 %53
  br label %bb1

bb1:
  br label %bb2

bb2:
  %55 = phi i32 [ 0, %bb1 ], [ %57, %bb7 ]
  %56 = phi float [ 0.0, %bb1 ], [ %76, %bb7 ]
  %57 = add i32 %55, 2
  %58 = icmp slt i32 %55, %2
  %59 = add i32 %21, %55
  %60 = mul i32 %59, %33
  %61 = add i32 %10, %60
  %62 = getelementptr float, ptr %32, i32 %61
  %63 = add i32 %9, %55
  %64 = add i32 %63, %41
  %65 = getelementptr float, ptr %39, i32 %64
  br i1 %58, label %bb6, label %bb3

bb3:
  %66 = or i1 %14, %26
  br i1 %66, label %bb5, label %bb4

bb4:
  store float %56, ptr %31
  br label %bb5

bb5:
  ret void

bb6:
  %67 = load float, ptr %62
  store float %67, ptr %38
  %68 = load float, ptr %65
  store float %68, ptr %46
  call void @ilgpu.barrier.group()
  %69 = load float, ptr %47
  %70 = load float, ptr %49
  %71 = load float, ptr %51
  %72 = fmul float %69, %70
  %73 = fadd float %56, %72
  br label %bb7

bb7:
  %74 = load float, ptr %54
  call void @ilgpu.barrier.group()
  %75 = fmul float %71, %74
  %76 = fadd float %73, %75
  br label %bb2

}