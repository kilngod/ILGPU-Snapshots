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
  %34 = icmp sge i32 %31, %33
  %35 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %36 = extractvalue %struct.2 %35, 0
  %37 = icmp sge i64 %36, -2147483648
  %38 = icmp sle i64 %36, 2147483647
  %39 = and i1 %37, %38
  %40 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %41 = extractvalue %struct.2 %35, 1
  %42 = icmp sge i64 %41, -2147483648
  %43 = icmp sle i64 %41, 2147483647
  %44 = and i1 %42, %43
  %45 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %46 = extractvalue %struct.0 %p0, 0
  %47 = sext i32 %p4 to i64
  %48 = srem i64 %46, %47
  %49 = trunc i64 %48 to i32
  %50 = shl i32 %49, 1
  %51 = extractvalue %struct.0 %p0, 1
  %52 = srem i32 %51, 2
  %53 = add i32 %50, %52
  %54 = extractvalue %struct.2 %35, 1
  %55 = trunc i64 %54 to i32
  %56 = icmp slt i32 %53, %55
  %57 = extractvalue %struct.1 %p3, 1 [Span: 2]
  %58 = extractvalue %struct.2 %57, 0
  %59 = icmp sge i64 %58, -2147483648
  %60 = icmp sle i64 %58, 2147483647
  %61 = and i1 %59, %60
  %62 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %63 = extractvalue %struct.2 %57, 1
  %64 = icmp sge i64 %63, -2147483648
  %65 = icmp sle i64 %63, 2147483647
  %66 = and i1 %64, %65
  %67 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %68 = icmp sge i32 %31, 0
  %69 = extractvalue %struct.2 %57, 0
  %70 = trunc i64 %69 to i32
  %71 = icmp slt i32 %31, %70
  %72 = and i1 %68, %71
  %73 = icmp eq i32 %31, 0
  %74 = icmp eq i32 %70, 0
  %75 = and i1 %73, %74
  %76 = or i1 %72, %75
  %77 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %78 = icmp sge i32 %53, 0
  %79 = extractvalue %struct.2 %57, 1
  %80 = trunc i64 %79 to i32
  %81 = icmp slt i32 %53, %80
  %82 = and i1 %78, %81
  %83 = icmp eq i32 %53, 0
  %84 = icmp eq i32 %80, 0
  %85 = and i1 %83, %84
  %86 = or i1 %82, %85
  %87 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %88 = extractvalue %struct.1 %p3, 0
  %89 = extractvalue %struct.1 %p3, 3
  %90 = mul i32 %53, %89
  %91 = add i32 %31, %90
  %92 = getelementptr float, ptr %88, i32 %91
  %93 = icmp sge i32 %30, 0
  %94 = icmp slt i32 %30, 2
  %95 = and i1 %93, %94
  %96 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %97 = icmp sge i32 %52, 0
  %98 = icmp slt i32 %52, 2
  %99 = and i1 %97, %98
  %100 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %101 = extractvalue %struct.1 %p1, 1 [Span: 2]
  %102 = extractvalue %struct.2 %101, 0
  %103 = icmp sge i64 %102, -2147483648
  %104 = icmp sle i64 %102, 2147483647
  %105 = and i1 %103, %104
  %106 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %107 = extractvalue %struct.2 %101, 1
  %108 = icmp sge i64 %107, -2147483648
  %109 = icmp sle i64 %107, 2147483647
  %110 = and i1 %108, %109
  %111 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %112 = icmp sge i32 %31, 0
  %113 = extractvalue %struct.2 %101, 0
  %114 = trunc i64 %113 to i32
  %115 = icmp slt i32 %31, %114
  %116 = and i1 %112, %115
  %117 = icmp eq i32 %31, 0
  %118 = icmp eq i32 %114, 0
  %119 = and i1 %117, %118
  %120 = or i1 %116, %119
  %121 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %122 = extractvalue %struct.2 %101, 1
  %123 = trunc i64 %122 to i32
  %124 = icmp eq i32 %123, 0
  %125 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %126 = extractvalue %struct.1 %p1, 0
  %127 = extractvalue %struct.1 %p1, 3
  %128 = call %view.float @ilgpu.view.new(ptr @g0, i64 4)
  %129 = bitcast %view.float %128 to %view.float
  %130 = shl i32 %52, 1
  %131 = add i32 %30, %130
  %132 = getelementptr float, ptr %129, i32 %131
  %133 = icmp sge i32 %30, 0
  %134 = icmp slt i32 %30, 2
  %135 = and i1 %133, %134
  %136 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %137 = icmp sge i32 %52, 0
  %138 = icmp slt i32 %52, 2
  %139 = and i1 %137, %138
  %140 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %141 = extractvalue %struct.1 %p2, 1 [Span: 2]
  %142 = extractvalue %struct.2 %141, 0
  %143 = icmp sge i64 %142, -2147483648
  %144 = icmp sle i64 %142, 2147483647
  %145 = and i1 %143, %144
  %146 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %147 = extractvalue %struct.2 %141, 1
  %148 = icmp sge i64 %147, -2147483648
  %149 = icmp sle i64 %147, 2147483647
  %150 = and i1 %148, %149
  %151 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %152 = extractvalue %struct.2 %141, 0
  %153 = trunc i64 %152 to i32
  %154 = icmp eq i32 %153, 0
  %155 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %156 = icmp sge i32 %53, 0
  %157 = extractvalue %struct.2 %141, 1
  %158 = trunc i64 %157 to i32
  %159 = icmp slt i32 %53, %158
  %160 = and i1 %156, %159
  %161 = icmp eq i32 %53, 0
  %162 = icmp eq i32 %158, 0
  %163 = and i1 %161, %162
  %164 = or i1 %160, %163
  %165 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %166 = extractvalue %struct.1 %p2, 0
  %167 = extractvalue %struct.1 %p2, 3
  %168 = mul i32 %53, %167
  %169 = call %view.float @ilgpu.view.new(ptr @g1, i64 4)
  %170 = bitcast %view.float %169 to %view.float
  %171 = shl i32 %52, 1
  %172 = add i32 %30, %171
  %173 = getelementptr float, ptr %170, i32 %172
  %174 = icmp sge i32 %30, 0
  %175 = icmp slt i32 %30, 2
  %176 = and i1 %174, %175
  %177 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %178 = getelementptr float, ptr %128, i32 %30
  %179 = icmp sge i32 %52, 0
  %180 = icmp slt i32 %52, 2
  %181 = and i1 %179, %180
  %182 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %183 = shl i32 %52, 1
  %184 = getelementptr float, ptr %169, i32 %183
  %185 = icmp sge i32 %30, 0
  %186 = icmp slt i32 %30, 2
  %187 = and i1 %185, %186
  %188 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %189 = add i32 %30, 2
  %190 = getelementptr float, ptr %128, i32 %189
  %191 = icmp sge i32 %52, 0
  %192 = icmp slt i32 %52, 2
  %193 = and i1 %191, %192
  %194 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %195 = shl i32 %52, 1
  %196 = add i32 %195, 1
  %197 = getelementptr float, ptr %169, i32 %196
  br label %bb1

bb1:
  br label %bb2

bb2:
  %198 = phi i32 [ 0, %bb1 ], [ %200, %bb11 ]
  %199 = phi float [ 0.0, %bb1 ], [ %232, %bb11 ]
  %200 = add i32 %198, 2
  call void @ilgpu.debug.assert(i1 %4, ptr %5)
  call void @ilgpu.debug.assert(i1 %9, ptr %10)
  %201 = icmp slt i32 %198, %12
  %202 = add i32 %52, %198
  %203 = icmp sge i32 %202, 0
  %204 = icmp slt i32 %202, %123
  %205 = and i1 %203, %204
  %206 = icmp eq i32 %202, 0
  %207 = and i1 %206, %124
  %208 = or i1 %205, %207
  %209 = mul i32 %202, %127
  %210 = add i32 %31, %209
  %211 = getelementptr float, ptr %126, i32 %210
  %212 = add i32 %30, %198
  %213 = icmp sge i32 %212, 0
  %214 = icmp slt i32 %212, %153
  %215 = and i1 %213, %214
  %216 = icmp eq i32 %212, 0
  %217 = and i1 %216, %154
  %218 = or i1 %215, %217
  %219 = add i32 %212, %168
  %220 = getelementptr float, ptr %166, i32 %219
  br i1 %201, label %bb10, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %17, ptr %18)
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  br i1 %34, label %bb6, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %39, ptr %40)
  call void @ilgpu.debug.assert(i1 %44, ptr %45)
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %221 = phi i1 [ %56, %bb5 ], [ false, %bb6 ]
  %222 = xor i1 %221, -1
  br i1 %222, label %bb9, label %bb8

bb8:
  call void @ilgpu.debug.assert(i1 %61, ptr %62)
  call void @ilgpu.debug.assert(i1 %66, ptr %67)
  call void @ilgpu.debug.assert(i1 %76, ptr %77)
  call void @ilgpu.debug.assert(i1 %86, ptr %87)
  store float %199, ptr %92
  br label %bb9

bb9:
  ret void

bb10:
  call void @ilgpu.debug.assert(i1 %95, ptr %96)
  call void @ilgpu.debug.assert(i1 %99, ptr %100)
  call void @ilgpu.debug.assert(i1 %105, ptr %106)
  call void @ilgpu.debug.assert(i1 %110, ptr %111)
  call void @ilgpu.debug.assert(i1 %120, ptr %121)
  call void @ilgpu.debug.assert(i1 %208, ptr %125)
  %223 = load float, ptr %211
  store float %223, ptr %132
  call void @ilgpu.debug.assert(i1 %135, ptr %136)
  call void @ilgpu.debug.assert(i1 %139, ptr %140)
  call void @ilgpu.debug.assert(i1 %145, ptr %146)
  call void @ilgpu.debug.assert(i1 %150, ptr %151)
  call void @ilgpu.debug.assert(i1 %218, ptr %155)
  call void @ilgpu.debug.assert(i1 %164, ptr %165)
  %224 = load float, ptr %220
  store float %224, ptr %173
  call void @ilgpu.barrier.group()
  call void @ilgpu.debug.assert(i1 %176, ptr %177)
  %225 = load float, ptr %178
  call void @ilgpu.debug.assert(i1 %181, ptr %182)
  %226 = load float, ptr %184
  call void @ilgpu.debug.assert(i1 %187, ptr %188)
  %227 = load float, ptr %190
  call void @ilgpu.debug.assert(i1 %193, ptr %194)
  %228 = fmul float %225, %226
  %229 = fadd float %199, %228
  br label %bb11

bb11:
  %230 = load float, ptr %197
  call void @ilgpu.barrier.group()
  %231 = fmul float %227, %230
  %232 = fadd float %229, %231
  br label %bb2

}

