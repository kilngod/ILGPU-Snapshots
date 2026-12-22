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
  %1 = extractvalue %struct.2 %0, 0
  %2 = icmp sge i64 %1, -2147483648
  %3 = icmp sle i64 %1, 2147483647
  %4 = and i1 %2, %3
  %5 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %6 = extractvalue %struct.2 %0, 1
  %7 = icmp sge i64 %6, -2147483648
  %8 = icmp sle i64 %6, 2147483647
  %9 = and i1 %7, %8
  %10 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %11 = extractvalue %struct.2 %0, 1
  %12 = trunc i64 %11 to i32
  %13 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %14 = extractvalue %struct.2 %13, 0
  %15 = icmp sge i64 %14, -2147483648
  %16 = icmp sle i64 %14, 2147483647
  %17 = and i1 %15, %16
  %18 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %19 = extractvalue %struct.2 %13, 1
  %20 = icmp sge i64 %19, -2147483648
  %21 = icmp sle i64 %19, 2147483647
  %22 = and i1 %20, %21
  %23 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %24 = extractvalue %struct.0 %p0, 0
  %25 = sext i32 %p4 to i64
  %26 = sdiv i64 %24, %25
  %27 = trunc i64 %26 to i32
  %28 = shl i32 %27, 1
  %29 = extractvalue %struct.0 %p0, 1
  %30 = ashr i32 %29, 1
  %31 = add i32 %28, %30
  %32 = extractvalue %struct.2 %13, 0
  %33 = trunc i64 %32 to i32
  %34 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %35 = extractvalue %struct.2 %34, 0
  %36 = icmp sge i64 %35, -2147483648
  %37 = icmp sle i64 %35, 2147483647
  %38 = and i1 %36, %37
  %39 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %40 = extractvalue %struct.2 %34, 1
  %41 = icmp sge i64 %40, -2147483648
  %42 = icmp sle i64 %40, 2147483647
  %43 = and i1 %41, %42
  %44 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %45 = extractvalue %struct.0 %p0, 0
  %46 = sext i32 %p4 to i64
  %47 = srem i64 %45, %46
  %48 = trunc i64 %47 to i32
  %49 = shl i32 %48, 1
  %50 = extractvalue %struct.0 %p0, 1
  %51 = srem i32 %50, 2
  %52 = add i32 %49, %51
  %53 = extractvalue %struct.2 %34, 1
  %54 = trunc i64 %53 to i32
  %55 = icmp slt i32 %52, %54
  %56 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %57 = extractvalue %struct.2 %56, 0
  %58 = icmp sge i64 %57, -2147483648
  %59 = icmp sle i64 %57, 2147483647
  %60 = and i1 %58, %59
  %61 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %62 = extractvalue %struct.2 %56, 1
  %63 = icmp sge i64 %62, -2147483648
  %64 = icmp sle i64 %62, 2147483647
  %65 = and i1 %63, %64
  %66 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %67 = icmp sge i32 %31, 0
  %68 = extractvalue %struct.2 %56, 0
  %69 = trunc i64 %68 to i32
  %70 = icmp slt i32 %31, %69
  %71 = and i1 %67, %70
  %72 = icmp eq i32 %31, 0
  %73 = icmp eq i32 %69, 0
  %74 = and i1 %72, %73
  %75 = or i1 %71, %74
  %76 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %77 = icmp sge i32 %52, 0
  %78 = extractvalue %struct.2 %56, 1
  %79 = trunc i64 %78 to i32
  %80 = icmp slt i32 %52, %79
  %81 = and i1 %77, %80
  %82 = icmp eq i32 %52, 0
  %83 = icmp eq i32 %79, 0
  %84 = and i1 %82, %83
  %85 = or i1 %81, %84
  %86 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %87 = extractvalue %struct.1 %p3, 0
  %88 = extractvalue %struct.1 %p3, 3
  %89 = mul i32 %52, %88
  %90 = add i32 %31, %89
  %91 = getelementptr float, ptr %87, i32 %90
  %92 = icmp sge i32 %30, 0
  %93 = icmp slt i32 %30, 2
  %94 = and i1 %92, %93
  %95 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %96 = icmp sge i32 %51, 0
  %97 = icmp slt i32 %51, 2
  %98 = and i1 %96, %97
  %99 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %100 = extractvalue %struct.1 %p1, 1 [Span: 2]
  %101 = extractvalue %struct.2 %100, 0
  %102 = icmp sge i64 %101, -2147483648
  %103 = icmp sle i64 %101, 2147483647
  %104 = and i1 %102, %103
  %105 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %106 = extractvalue %struct.2 %100, 1
  %107 = icmp sge i64 %106, -2147483648
  %108 = icmp sle i64 %106, 2147483647
  %109 = and i1 %107, %108
  %110 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %111 = icmp sge i32 %31, 0
  %112 = extractvalue %struct.2 %100, 0
  %113 = trunc i64 %112 to i32
  %114 = icmp slt i32 %31, %113
  %115 = and i1 %111, %114
  %116 = icmp eq i32 %31, 0
  %117 = icmp eq i32 %113, 0
  %118 = and i1 %116, %117
  %119 = or i1 %115, %118
  %120 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %121 = extractvalue %struct.2 %100, 1
  %122 = trunc i64 %121 to i32
  %123 = icmp eq i32 %122, 0
  %124 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %125 = extractvalue %struct.1 %p1, 0
  %126 = extractvalue %struct.1 %p1, 3
  %127 = call %view.float @ilgpu.view.new(ptr @g0, i64 4)
  %128 = bitcast %view.float %127 to %view.float
  %129 = shl i32 %51, 1
  %130 = add i32 %30, %129
  %131 = getelementptr float, ptr %128, i32 %130
  %132 = icmp sge i32 %30, 0
  %133 = icmp slt i32 %30, 2
  %134 = and i1 %132, %133
  %135 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %136 = icmp sge i32 %51, 0
  %137 = icmp slt i32 %51, 2
  %138 = and i1 %136, %137
  %139 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %140 = extractvalue %struct.1 %p2, 1 [Span: 2]
  %141 = extractvalue %struct.2 %140, 0
  %142 = icmp sge i64 %141, -2147483648
  %143 = icmp sle i64 %141, 2147483647
  %144 = and i1 %142, %143
  %145 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %146 = extractvalue %struct.2 %140, 1
  %147 = icmp sge i64 %146, -2147483648
  %148 = icmp sle i64 %146, 2147483647
  %149 = and i1 %147, %148
  %150 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %151 = extractvalue %struct.2 %140, 0
  %152 = trunc i64 %151 to i32
  %153 = icmp eq i32 %152, 0
  %154 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %155 = icmp sge i32 %52, 0
  %156 = extractvalue %struct.2 %140, 1
  %157 = trunc i64 %156 to i32
  %158 = icmp slt i32 %52, %157
  %159 = and i1 %155, %158
  %160 = icmp eq i32 %52, 0
  %161 = icmp eq i32 %157, 0
  %162 = and i1 %160, %161
  %163 = or i1 %159, %162
  %164 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %165 = extractvalue %struct.1 %p2, 0
  %166 = extractvalue %struct.1 %p2, 3
  %167 = mul i32 %52, %166
  %168 = call %view.float @ilgpu.view.new(ptr @g1, i64 4)
  %169 = bitcast %view.float %168 to %view.float
  %170 = shl i32 %51, 1
  %171 = add i32 %30, %170
  %172 = getelementptr float, ptr %169, i32 %171
  %173 = icmp sge i32 %30, 0
  %174 = icmp slt i32 %30, 2
  %175 = and i1 %173, %174
  %176 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %177 = getelementptr float, ptr %127, i32 %30
  %178 = icmp sge i32 %51, 0
  %179 = icmp slt i32 %51, 2
  %180 = and i1 %178, %179
  %181 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %182 = shl i32 %51, 1
  %183 = getelementptr float, ptr %168, i32 %182
  %184 = icmp sge i32 %30, 0
  %185 = icmp slt i32 %30, 2
  %186 = and i1 %184, %185
  %187 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %188 = add i32 %30, 2
  %189 = getelementptr float, ptr %127, i32 %188
  %190 = icmp sge i32 %51, 0
  %191 = icmp slt i32 %51, 2
  %192 = and i1 %190, %191
  %193 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %194 = shl i32 %51, 1
  %195 = add i32 %194, 1
  %196 = getelementptr float, ptr %168, i32 %195
  br label %bb1

bb1:
  br label %bb2

bb2:
  %197 = phi i32 [ 0, %bb1 ], [ %199, %bb11 ]
  %198 = phi float [ 0.0, %bb1 ], [ %232, %bb11 ]
  %199 = add i32 %197, 2
  call void @ilgpu.debug.assert(i1 %4, ptr %5)
  call void @ilgpu.debug.assert(i1 %9, ptr %10)
  %200 = icmp slt i32 %197, %12
  %201 = add i32 %51, %197
  %202 = icmp sge i32 %201, 0
  %203 = icmp slt i32 %201, %122
  %204 = and i1 %202, %203
  %205 = icmp eq i32 %201, 0
  %206 = and i1 %205, %123
  %207 = or i1 %204, %206
  %208 = mul i32 %201, %126
  %209 = add i32 %31, %208
  %210 = getelementptr float, ptr %125, i32 %209
  %211 = add i32 %30, %197
  %212 = icmp sge i32 %211, 0
  %213 = icmp slt i32 %211, %152
  %214 = and i1 %212, %213
  %215 = icmp eq i32 %211, 0
  %216 = and i1 %215, %153
  %217 = or i1 %214, %216
  %218 = add i32 %211, %167
  %219 = getelementptr float, ptr %165, i32 %218
  br i1 %200, label %bb10, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %17, ptr %18)
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  %220 = icmp sge i32 %31, %33
  br i1 %220, label %bb6, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %38, ptr %39)
  call void @ilgpu.debug.assert(i1 %43, ptr %44)
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %221 = phi i1 [ %55, %bb5 ], [ false, %bb6 ]
  %222 = xor i1 %221, -1
  br i1 %222, label %bb9, label %bb8

bb8:
  call void @ilgpu.debug.assert(i1 %60, ptr %61)
  call void @ilgpu.debug.assert(i1 %65, ptr %66)
  call void @ilgpu.debug.assert(i1 %75, ptr %76)
  call void @ilgpu.debug.assert(i1 %85, ptr %86)
  store float %198, ptr %91
  br label %bb9

bb9:
  ret void

bb10:
  call void @ilgpu.debug.assert(i1 %94, ptr %95)
  call void @ilgpu.debug.assert(i1 %98, ptr %99)
  call void @ilgpu.debug.assert(i1 %104, ptr %105)
  call void @ilgpu.debug.assert(i1 %109, ptr %110)
  call void @ilgpu.debug.assert(i1 %119, ptr %120)
  call void @ilgpu.debug.assert(i1 %207, ptr %124)
  %223 = load float, ptr %210
  store float %223, ptr %131
  call void @ilgpu.debug.assert(i1 %134, ptr %135)
  call void @ilgpu.debug.assert(i1 %138, ptr %139)
  call void @ilgpu.debug.assert(i1 %144, ptr %145)
  call void @ilgpu.debug.assert(i1 %149, ptr %150)
  call void @ilgpu.debug.assert(i1 %217, ptr %154)
  call void @ilgpu.debug.assert(i1 %163, ptr %164)
  %224 = load float, ptr %219
  store float %224, ptr %172
  call void @ilgpu.barrier.group()
  call void @ilgpu.debug.assert(i1 %175, ptr %176)
  %225 = load float, ptr %177
  call void @ilgpu.debug.assert(i1 %180, ptr %181)
  %226 = load float, ptr %183
  call void @ilgpu.debug.assert(i1 %186, ptr %187)
  %227 = load float, ptr %189
  call void @ilgpu.debug.assert(i1 %192, ptr %193)
  %228 = fmul float %225, %226
  %229 = fadd float %198, %228
  br label %bb11

bb11:
  %230 = load float, ptr %196
  call void @ilgpu.barrier.group()
  %231 = fmul float %227, %230
  %232 = fadd float %229, %231
  br label %bb2

}