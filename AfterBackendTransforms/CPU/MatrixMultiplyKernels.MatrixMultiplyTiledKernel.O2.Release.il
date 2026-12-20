; stage: AfterBackendTransforms  backend: CPU  opt: O2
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
  %27 = or i1 %14, %26
  %28 = extractvalue %struct.1 %p3, 0
  %29 = extractvalue %struct.1 %p3, 3
  %30 = mul i32 %22, %29
  %31 = add i32 %10, %30
  %32 = getelementptr float, ptr %28, i32 %31
  %33 = extractvalue %struct.1 %p1, 0
  %34 = extractvalue %struct.1 %p1, 3
  %35 = call %view.float @ilgpu.view.new(ptr @g0, i64 4)
  %36 = bitcast %view.float %35 to %view.float
  %37 = shl i32 %21, 1
  %38 = add i32 %9, %37
  %39 = getelementptr float, ptr %36, i32 %38
  %40 = extractvalue %struct.1 %p2, 0
  %41 = extractvalue %struct.1 %p2, 3
  %42 = mul i32 %22, %41
  %43 = call %view.float @ilgpu.view.new(ptr @g1, i64 4)
  %44 = bitcast %view.float %43 to %view.float
  %45 = shl i32 %21, 1
  %46 = add i32 %9, %45
  %47 = getelementptr float, ptr %44, i32 %46
  %48 = getelementptr float, ptr %35, i32 %9
  %49 = shl i32 %21, 1
  %50 = getelementptr float, ptr %43, i32 %49
  %51 = add i32 %9, 2
  %52 = getelementptr float, ptr %35, i32 %51
  %53 = shl i32 %21, 1
  %54 = add i32 %53, 1
  %55 = getelementptr float, ptr %43, i32 %54
  br label %bb1

bb1:
  br label %bb2

bb2:
  %56 = phi i32 [ 0, %bb1 ], [ %58, %bb7 ]
  %57 = phi float [ 0.0, %bb1 ], [ %76, %bb7 ]
  %58 = add i32 %56, 2
  %59 = icmp slt i32 %56, %2
  %60 = add i32 %21, %56
  %61 = mul i32 %60, %34
  %62 = add i32 %10, %61
  %63 = getelementptr float, ptr %33, i32 %62
  %64 = add i32 %9, %56
  %65 = add i32 %64, %42
  %66 = getelementptr float, ptr %40, i32 %65
  br i1 %59, label %bb6, label %bb3

bb3:
  br i1 %27, label %bb5, label %bb4

bb4:
  store float %57, ptr %32
  br label %bb5

bb5:
  ret void

bb6:
  %67 = load float, ptr %63
  store float %67, ptr %39
  %68 = load float, ptr %66
  store float %68, ptr %47
  call void @ilgpu.barrier.group()
  %69 = load float, ptr %48
  %70 = load float, ptr %50
  %71 = load float, ptr %52
  %72 = fmul float %69, %70
  %73 = fadd float %57, %72
  br label %bb7

bb7:
  %74 = load float, ptr %55
  call void @ilgpu.barrier.group()
  %75 = fmul float %71, %74
  %76 = fadd float %73, %75
  br label %bb2

}

