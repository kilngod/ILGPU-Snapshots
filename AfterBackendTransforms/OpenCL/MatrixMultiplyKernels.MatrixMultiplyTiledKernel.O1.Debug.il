; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: MatrixMultiplyTiledKernel  [intptr: i64]

%struct.0 = type { i64, i32 }

@g0 = internal global float zeroinitializer ; shared
@g1 = internal global float zeroinitializer ; shared

define void @MatrixMultiplyTiledKernel(%struct.0 %p0, i32 %p1, ptr<float> addrspace(global) %p2, i64 %p3, i64 %p4, i64 %p5, i32 %p6, ptr<float> addrspace(global) %p7, i64 %p8, i64 %p9, i64 %p10, i32 %p11, ptr<float> addrspace(global) %p12, i64 %p13, i64 %p14, i64 %p15, i32 %p16) {
entry:
  %0 = icmp sge i64 %p4, -2147483648
  %1 = icmp sle i64 %p4, 2147483647
  %2 = and i1 %0, %1
  %3 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %4 = icmp sge i64 %p5, -2147483648
  %5 = icmp sle i64 %p5, 2147483647
  %6 = and i1 %4, %5
  %7 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %8 = trunc i64 %p5 to i32
  %9 = icmp sge i64 %p14, -2147483648
  %10 = icmp sle i64 %p14, 2147483647
  %11 = and i1 %9, %10
  %12 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %13 = icmp sge i64 %p15, -2147483648
  %14 = icmp sle i64 %p15, 2147483647
  %15 = and i1 %13, %14
  %16 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %17 = extractvalue %struct.0 %p0, 0
  %18 = sext i32 %p1 to i64
  %19 = sdiv i64 %17, %18
  %20 = trunc i64 %19 to i32
  %21 = shl i32 %20, 1
  %22 = extractvalue %struct.0 %p0, 1
  %23 = ashr i32 %22, 1
  %24 = add i32 %21, %23
  %25 = trunc i64 %p14 to i32
  %26 = icmp sge i64 %p14, -2147483648
  %27 = icmp sle i64 %p14, 2147483647
  %28 = and i1 %26, %27
  %29 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %30 = icmp sge i64 %p15, -2147483648
  %31 = icmp sle i64 %p15, 2147483647
  %32 = and i1 %30, %31
  %33 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %34 = extractvalue %struct.0 %p0, 0
  %35 = sext i32 %p1 to i64
  %36 = srem i64 %34, %35
  %37 = trunc i64 %36 to i32
  %38 = shl i32 %37, 1
  %39 = extractvalue %struct.0 %p0, 1
  %40 = srem i32 %39, 2
  %41 = add i32 %38, %40
  %42 = trunc i64 %p15 to i32
  %43 = icmp slt i32 %41, %42
  %44 = icmp sge i64 %p14, -2147483648
  %45 = icmp sle i64 %p14, 2147483647
  %46 = and i1 %44, %45
  %47 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %48 = icmp sge i64 %p15, -2147483648
  %49 = icmp sle i64 %p15, 2147483647
  %50 = and i1 %48, %49
  %51 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %52 = icmp sge i32 %24, 0
  %53 = trunc i64 %p14 to i32
  %54 = icmp slt i32 %24, %53
  %55 = and i1 %52, %54
  %56 = icmp eq i32 %24, 0
  %57 = icmp eq i32 %53, 0
  %58 = and i1 %56, %57
  %59 = or i1 %55, %58
  %60 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %61 = icmp sge i32 %41, 0
  %62 = trunc i64 %p15 to i32
  %63 = icmp slt i32 %41, %62
  %64 = and i1 %61, %63
  %65 = icmp eq i32 %41, 0
  %66 = icmp eq i32 %62, 0
  %67 = and i1 %65, %66
  %68 = or i1 %64, %67
  %69 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %70 = mul i32 %41, %p16
  %71 = add i32 %24, %70
  %72 = getelementptr float, ptr %p12, i32 %71
  %73 = icmp sge i32 %23, 0
  %74 = icmp slt i32 %23, 2
  %75 = and i1 %73, %74
  %76 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %77 = icmp sge i32 %40, 0
  %78 = icmp slt i32 %40, 2
  %79 = and i1 %77, %78
  %80 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %81 = icmp sge i64 %p4, -2147483648
  %82 = icmp sle i64 %p4, 2147483647
  %83 = and i1 %81, %82
  %84 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %85 = icmp sge i64 %p5, -2147483648
  %86 = icmp sle i64 %p5, 2147483647
  %87 = and i1 %85, %86
  %88 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %89 = icmp sge i32 %24, 0
  %90 = trunc i64 %p4 to i32
  %91 = icmp slt i32 %24, %90
  %92 = and i1 %89, %91
  %93 = icmp eq i32 %24, 0
  %94 = icmp eq i32 %90, 0
  %95 = and i1 %93, %94
  %96 = or i1 %92, %95
  %97 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %98 = trunc i64 %p5 to i32
  %99 = icmp eq i32 %98, 0
  %100 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %101 = addrspacecast ptr @g0 to ptr<float>
  %102 = shl i32 %40, 1
  %103 = add i32 %23, %102
  %104 = getelementptr float, ptr %101, i32 %103
  %105 = icmp sge i32 %23, 0
  %106 = icmp slt i32 %23, 2
  %107 = and i1 %105, %106
  %108 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %109 = icmp sge i32 %40, 0
  %110 = icmp slt i32 %40, 2
  %111 = and i1 %109, %110
  %112 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %113 = icmp sge i64 %p9, -2147483648
  %114 = icmp sle i64 %p9, 2147483647
  %115 = and i1 %113, %114
  %116 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %117 = icmp sge i64 %p10, -2147483648
  %118 = icmp sle i64 %p10, 2147483647
  %119 = and i1 %117, %118
  %120 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %121 = trunc i64 %p9 to i32
  %122 = icmp eq i32 %121, 0
  %123 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %124 = icmp sge i32 %41, 0
  %125 = trunc i64 %p10 to i32
  %126 = icmp slt i32 %41, %125
  %127 = and i1 %124, %126
  %128 = icmp eq i32 %41, 0
  %129 = icmp eq i32 %125, 0
  %130 = and i1 %128, %129
  %131 = or i1 %127, %130
  %132 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %133 = mul i32 %41, %p11
  %134 = addrspacecast ptr @g1 to ptr<float>
  %135 = shl i32 %40, 1
  %136 = add i32 %23, %135
  %137 = getelementptr float, ptr %134, i32 %136
  %138 = icmp sge i32 %23, 0
  %139 = icmp slt i32 %23, 2
  %140 = and i1 %138, %139
  %141 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %142 = getelementptr float, ptr @g0, i32 %23
  %143 = icmp sge i32 %40, 0
  %144 = icmp slt i32 %40, 2
  %145 = and i1 %143, %144
  %146 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %147 = shl i32 %40, 1
  %148 = getelementptr float, ptr @g1, i32 %147
  %149 = icmp sge i32 %23, 0
  %150 = icmp slt i32 %23, 2
  %151 = and i1 %149, %150
  %152 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %153 = add i32 %23, 2
  %154 = getelementptr float, ptr @g0, i32 %153
  %155 = icmp sge i32 %40, 0
  %156 = icmp slt i32 %40, 2
  %157 = and i1 %155, %156
  %158 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %159 = shl i32 %40, 1
  %160 = add i32 %159, 1
  %161 = getelementptr float, ptr @g1, i32 %160
  br label %bb1

bb1:
  br label %bb2

bb2:
  %162 = phi i32 [ 0, %bb1 ], [ %164, %bb11 ]
  %163 = phi float [ 0.0, %bb1 ], [ %197, %bb11 ]
  %164 = add i32 %162, 2
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  call void @ilgpu.debug.assert(i1 %6, ptr %7)
  %165 = icmp slt i32 %162, %8
  %166 = add i32 %40, %162
  %167 = icmp sge i32 %166, 0
  %168 = icmp slt i32 %166, %98
  %169 = and i1 %167, %168
  %170 = icmp eq i32 %166, 0
  %171 = and i1 %170, %99
  %172 = or i1 %169, %171
  %173 = mul i32 %166, %p6
  %174 = add i32 %24, %173
  %175 = getelementptr float, ptr %p2, i32 %174
  %176 = add i32 %23, %162
  %177 = icmp sge i32 %176, 0
  %178 = icmp slt i32 %176, %121
  %179 = and i1 %177, %178
  %180 = icmp eq i32 %176, 0
  %181 = and i1 %180, %122
  %182 = or i1 %179, %181
  %183 = add i32 %176, %133
  %184 = getelementptr float, ptr %p7, i32 %183
  br i1 %165, label %bb10, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %11, ptr %12)
  call void @ilgpu.debug.assert(i1 %15, ptr %16)
  %185 = icmp sge i32 %24, %25
  br i1 %185, label %bb6, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %28, ptr %29)
  call void @ilgpu.debug.assert(i1 %32, ptr %33)
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %186 = phi i1 [ %43, %bb5 ], [ false, %bb6 ]
  %187 = xor i1 %186, -1
  br i1 %187, label %bb9, label %bb8

bb8:
  call void @ilgpu.debug.assert(i1 %46, ptr %47)
  call void @ilgpu.debug.assert(i1 %50, ptr %51)
  call void @ilgpu.debug.assert(i1 %59, ptr %60)
  call void @ilgpu.debug.assert(i1 %68, ptr %69)
  store float %163, ptr %72
  br label %bb9

bb9:
  ret void

bb10:
  call void @ilgpu.debug.assert(i1 %75, ptr %76)
  call void @ilgpu.debug.assert(i1 %79, ptr %80)
  call void @ilgpu.debug.assert(i1 %83, ptr %84)
  call void @ilgpu.debug.assert(i1 %87, ptr %88)
  call void @ilgpu.debug.assert(i1 %96, ptr %97)
  call void @ilgpu.debug.assert(i1 %172, ptr %100)
  %188 = load float, ptr %175
  store float %188, ptr %104
  call void @ilgpu.debug.assert(i1 %107, ptr %108)
  call void @ilgpu.debug.assert(i1 %111, ptr %112)
  call void @ilgpu.debug.assert(i1 %115, ptr %116)
  call void @ilgpu.debug.assert(i1 %119, ptr %120)
  call void @ilgpu.debug.assert(i1 %182, ptr %123)
  call void @ilgpu.debug.assert(i1 %131, ptr %132)
  %189 = load float, ptr %184
  store float %189, ptr %137
  call void @ilgpu.barrier.group()
  call void @ilgpu.debug.assert(i1 %140, ptr %141)
  %190 = load float, ptr %142
  call void @ilgpu.debug.assert(i1 %145, ptr %146)
  %191 = load float, ptr %148
  call void @ilgpu.debug.assert(i1 %151, ptr %152)
  %192 = load float, ptr %154
  call void @ilgpu.debug.assert(i1 %157, ptr %158)
  %193 = fmul float %190, %191
  %194 = fadd float %163, %193
  br label %bb11

bb11:
  %195 = load float, ptr %161
  call void @ilgpu.barrier.group()
  %196 = fmul float %192, %195
  %197 = fadd float %194, %196
  br label %bb2

}