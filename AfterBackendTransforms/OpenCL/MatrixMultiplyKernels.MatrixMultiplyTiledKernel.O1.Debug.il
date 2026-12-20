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
  %26 = icmp sge i32 %24, %25
  %27 = icmp sge i64 %p14, -2147483648
  %28 = icmp sle i64 %p14, 2147483647
  %29 = and i1 %27, %28
  %30 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %31 = icmp sge i64 %p15, -2147483648
  %32 = icmp sle i64 %p15, 2147483647
  %33 = and i1 %31, %32
  %34 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %35 = extractvalue %struct.0 %p0, 0
  %36 = sext i32 %p1 to i64
  %37 = srem i64 %35, %36
  %38 = trunc i64 %37 to i32
  %39 = shl i32 %38, 1
  %40 = extractvalue %struct.0 %p0, 1
  %41 = srem i32 %40, 2
  %42 = add i32 %39, %41
  %43 = trunc i64 %p15 to i32
  %44 = icmp slt i32 %42, %43
  %45 = icmp sge i64 %p14, -2147483648
  %46 = icmp sle i64 %p14, 2147483647
  %47 = and i1 %45, %46
  %48 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %49 = icmp sge i64 %p15, -2147483648
  %50 = icmp sle i64 %p15, 2147483647
  %51 = and i1 %49, %50
  %52 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %53 = icmp sge i32 %24, 0
  %54 = trunc i64 %p14 to i32
  %55 = icmp slt i32 %24, %54
  %56 = and i1 %53, %55
  %57 = icmp eq i32 %24, 0
  %58 = icmp eq i32 %54, 0
  %59 = and i1 %57, %58
  %60 = or i1 %56, %59
  %61 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %62 = icmp sge i32 %42, 0
  %63 = trunc i64 %p15 to i32
  %64 = icmp slt i32 %42, %63
  %65 = and i1 %62, %64
  %66 = icmp eq i32 %42, 0
  %67 = icmp eq i32 %63, 0
  %68 = and i1 %66, %67
  %69 = or i1 %65, %68
  %70 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %71 = mul i32 %42, %p16
  %72 = add i32 %24, %71
  %73 = getelementptr float, ptr %p12, i32 %72
  %74 = icmp sge i32 %23, 0
  %75 = icmp slt i32 %23, 2
  %76 = and i1 %74, %75
  %77 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %78 = icmp sge i32 %41, 0
  %79 = icmp slt i32 %41, 2
  %80 = and i1 %78, %79
  %81 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %82 = icmp sge i64 %p4, -2147483648
  %83 = icmp sle i64 %p4, 2147483647
  %84 = and i1 %82, %83
  %85 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %86 = icmp sge i64 %p5, -2147483648
  %87 = icmp sle i64 %p5, 2147483647
  %88 = and i1 %86, %87
  %89 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %90 = icmp sge i32 %24, 0
  %91 = trunc i64 %p4 to i32
  %92 = icmp slt i32 %24, %91
  %93 = and i1 %90, %92
  %94 = icmp eq i32 %24, 0
  %95 = icmp eq i32 %91, 0
  %96 = and i1 %94, %95
  %97 = or i1 %93, %96
  %98 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %99 = trunc i64 %p5 to i32
  %100 = icmp eq i32 %99, 0
  %101 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %102 = addrspacecast ptr @g0 to ptr<float>
  %103 = shl i32 %41, 1
  %104 = add i32 %23, %103
  %105 = getelementptr float, ptr %102, i32 %104
  %106 = icmp sge i32 %23, 0
  %107 = icmp slt i32 %23, 2
  %108 = and i1 %106, %107
  %109 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %110 = icmp sge i32 %41, 0
  %111 = icmp slt i32 %41, 2
  %112 = and i1 %110, %111
  %113 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %114 = icmp sge i64 %p9, -2147483648
  %115 = icmp sle i64 %p9, 2147483647
  %116 = and i1 %114, %115
  %117 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %118 = icmp sge i64 %p10, -2147483648
  %119 = icmp sle i64 %p10, 2147483647
  %120 = and i1 %118, %119
  %121 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %122 = trunc i64 %p9 to i32
  %123 = icmp eq i32 %122, 0
  %124 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %125 = icmp sge i32 %42, 0
  %126 = trunc i64 %p10 to i32
  %127 = icmp slt i32 %42, %126
  %128 = and i1 %125, %127
  %129 = icmp eq i32 %42, 0
  %130 = icmp eq i32 %126, 0
  %131 = and i1 %129, %130
  %132 = or i1 %128, %131
  %133 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %134 = mul i32 %42, %p11
  %135 = addrspacecast ptr @g1 to ptr<float>
  %136 = shl i32 %41, 1
  %137 = add i32 %23, %136
  %138 = getelementptr float, ptr %135, i32 %137
  %139 = icmp sge i32 %23, 0
  %140 = icmp slt i32 %23, 2
  %141 = and i1 %139, %140
  %142 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %143 = getelementptr float, ptr @g0, i32 %23
  %144 = icmp sge i32 %41, 0
  %145 = icmp slt i32 %41, 2
  %146 = and i1 %144, %145
  %147 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %148 = shl i32 %41, 1
  %149 = getelementptr float, ptr @g1, i32 %148
  %150 = icmp sge i32 %23, 0
  %151 = icmp slt i32 %23, 2
  %152 = and i1 %150, %151
  %153 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %154 = add i32 %23, 2
  %155 = getelementptr float, ptr @g0, i32 %154
  %156 = icmp sge i32 %41, 0
  %157 = icmp slt i32 %41, 2
  %158 = and i1 %156, %157
  %159 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %160 = shl i32 %41, 1
  %161 = add i32 %160, 1
  %162 = getelementptr float, ptr @g1, i32 %161
  br label %bb1

bb1:
  br label %bb2

bb2:
  %163 = phi i32 [ 0, %bb1 ], [ %165, %bb11 ]
  %164 = phi float [ 0.0, %bb1 ], [ %197, %bb11 ]
  %165 = add i32 %163, 2
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  call void @ilgpu.debug.assert(i1 %6, ptr %7)
  %166 = icmp slt i32 %163, %8
  %167 = add i32 %41, %163
  %168 = icmp sge i32 %167, 0
  %169 = icmp slt i32 %167, %99
  %170 = and i1 %168, %169
  %171 = icmp eq i32 %167, 0
  %172 = and i1 %171, %100
  %173 = or i1 %170, %172
  %174 = mul i32 %167, %p6
  %175 = add i32 %24, %174
  %176 = getelementptr float, ptr %p2, i32 %175
  %177 = add i32 %23, %163
  %178 = icmp sge i32 %177, 0
  %179 = icmp slt i32 %177, %122
  %180 = and i1 %178, %179
  %181 = icmp eq i32 %177, 0
  %182 = and i1 %181, %123
  %183 = or i1 %180, %182
  %184 = add i32 %177, %134
  %185 = getelementptr float, ptr %p7, i32 %184
  br i1 %166, label %bb10, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %11, ptr %12)
  call void @ilgpu.debug.assert(i1 %15, ptr %16)
  br i1 %26, label %bb6, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %29, ptr %30)
  call void @ilgpu.debug.assert(i1 %33, ptr %34)
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %186 = phi i1 [ %44, %bb5 ], [ false, %bb6 ]
  %187 = xor i1 %186, -1
  br i1 %187, label %bb9, label %bb8

bb8:
  call void @ilgpu.debug.assert(i1 %47, ptr %48)
  call void @ilgpu.debug.assert(i1 %51, ptr %52)
  call void @ilgpu.debug.assert(i1 %60, ptr %61)
  call void @ilgpu.debug.assert(i1 %69, ptr %70)
  store float %164, ptr %73
  br label %bb9

bb9:
  ret void

bb10:
  call void @ilgpu.debug.assert(i1 %76, ptr %77)
  call void @ilgpu.debug.assert(i1 %80, ptr %81)
  call void @ilgpu.debug.assert(i1 %84, ptr %85)
  call void @ilgpu.debug.assert(i1 %88, ptr %89)
  call void @ilgpu.debug.assert(i1 %97, ptr %98)
  call void @ilgpu.debug.assert(i1 %173, ptr %101)
  %188 = load float, ptr %176
  store float %188, ptr %105
  call void @ilgpu.debug.assert(i1 %108, ptr %109)
  call void @ilgpu.debug.assert(i1 %112, ptr %113)
  call void @ilgpu.debug.assert(i1 %116, ptr %117)
  call void @ilgpu.debug.assert(i1 %120, ptr %121)
  call void @ilgpu.debug.assert(i1 %183, ptr %124)
  call void @ilgpu.debug.assert(i1 %132, ptr %133)
  %189 = load float, ptr %185
  store float %189, ptr %138
  call void @ilgpu.barrier.group()
  call void @ilgpu.debug.assert(i1 %141, ptr %142)
  %190 = load float, ptr %143
  call void @ilgpu.debug.assert(i1 %146, ptr %147)
  %191 = load float, ptr %149
  call void @ilgpu.debug.assert(i1 %152, ptr %153)
  %192 = load float, ptr %155
  call void @ilgpu.debug.assert(i1 %158, ptr %159)
  %193 = fmul float %190, %191
  %194 = fadd float %164, %193
  br label %bb11

bb11:
  %195 = load float, ptr %162
  call void @ilgpu.barrier.group()
  %196 = fmul float %192, %195
  %197 = fadd float %194, %196
  br label %bb2

}

