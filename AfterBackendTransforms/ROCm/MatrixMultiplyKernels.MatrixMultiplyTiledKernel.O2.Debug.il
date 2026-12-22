; stage: AfterBackendTransforms  backend: ROCm  opt: O2
; module: MatrixMultiplyTiledKernel  [intptr: i64]

%struct.0 = type { i64, i32 }
%struct.1 = type { ptr<float> addrspace(global), i64, i64, i64, i32 }
%struct.2 = type { i64, i64 }

@g0 = internal global float zeroinitializer ; shared
@g1 = internal global float zeroinitializer ; shared

define void @MatrixMultiplyTiledKernel(%struct.0 %p0, %struct.1 %p1, %struct.1 %p2, %struct.1 %p3, i32 %p4) {
entry:
  %0 = extractvalue %struct.1 %p1, 2 [Span: 2]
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
  %13 = extractvalue %struct.1 %p3, 2 [Span: 2]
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
  %34 = extractvalue %struct.1 %p3, 2 [Span: 2]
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
  %56 = extractvalue %struct.1 %p3, 2 [Span: 2]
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
  %88 = extractvalue %struct.1 %p3, 4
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
  %100 = extractvalue %struct.1 %p1, 2 [Span: 2]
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
  %126 = extractvalue %struct.1 %p1, 4
  %127 = addrspacecast ptr @g0 to ptr<float>
  %128 = shl i32 %51, 1
  %129 = add i32 %30, %128
  %130 = getelementptr float, ptr %127, i32 %129
  %131 = icmp sge i32 %30, 0
  %132 = icmp slt i32 %30, 2
  %133 = and i1 %131, %132
  %134 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %135 = icmp sge i32 %51, 0
  %136 = icmp slt i32 %51, 2
  %137 = and i1 %135, %136
  %138 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %139 = extractvalue %struct.1 %p2, 2 [Span: 2]
  %140 = extractvalue %struct.2 %139, 0
  %141 = icmp sge i64 %140, -2147483648
  %142 = icmp sle i64 %140, 2147483647
  %143 = and i1 %141, %142
  %144 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %145 = extractvalue %struct.2 %139, 1
  %146 = icmp sge i64 %145, -2147483648
  %147 = icmp sle i64 %145, 2147483647
  %148 = and i1 %146, %147
  %149 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %150 = extractvalue %struct.2 %139, 0
  %151 = trunc i64 %150 to i32
  %152 = icmp eq i32 %151, 0
  %153 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %154 = icmp sge i32 %52, 0
  %155 = extractvalue %struct.2 %139, 1
  %156 = trunc i64 %155 to i32
  %157 = icmp slt i32 %52, %156
  %158 = and i1 %154, %157
  %159 = icmp eq i32 %52, 0
  %160 = icmp eq i32 %156, 0
  %161 = and i1 %159, %160
  %162 = or i1 %158, %161
  %163 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %164 = extractvalue %struct.1 %p2, 0
  %165 = extractvalue %struct.1 %p2, 4
  %166 = mul i32 %52, %165
  %167 = addrspacecast ptr @g1 to ptr<float>
  %168 = shl i32 %51, 1
  %169 = add i32 %30, %168
  %170 = getelementptr float, ptr %167, i32 %169
  %171 = icmp sge i32 %30, 0
  %172 = icmp slt i32 %30, 2
  %173 = and i1 %171, %172
  %174 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %175 = getelementptr float, ptr @g0, i32 %30
  %176 = icmp sge i32 %51, 0
  %177 = icmp slt i32 %51, 2
  %178 = and i1 %176, %177
  %179 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %180 = shl i32 %51, 1
  %181 = getelementptr float, ptr @g1, i32 %180
  %182 = icmp sge i32 %30, 0
  %183 = icmp slt i32 %30, 2
  %184 = and i1 %182, %183
  %185 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %186 = add i32 %30, 2
  %187 = getelementptr float, ptr @g0, i32 %186
  %188 = icmp sge i32 %51, 0
  %189 = icmp slt i32 %51, 2
  %190 = and i1 %188, %189
  %191 = call ptr @ilgpu.string("Y_index_out_of_bounds")
  %192 = shl i32 %51, 1
  %193 = add i32 %192, 1
  %194 = getelementptr float, ptr @g1, i32 %193
  br label %bb1

bb1:
  br label %bb2

bb2:
  %195 = phi i32 [ 0, %bb1 ], [ %197, %bb11 ]
  %196 = phi float [ 0.0, %bb1 ], [ %230, %bb11 ]
  %197 = add i32 %195, 2
  call void @ilgpu.debug.assert(i1 %4, ptr %5)
  call void @ilgpu.debug.assert(i1 %9, ptr %10)
  %198 = icmp slt i32 %195, %12
  %199 = add i32 %51, %195
  %200 = icmp sge i32 %199, 0
  %201 = icmp slt i32 %199, %122
  %202 = and i1 %200, %201
  %203 = icmp eq i32 %199, 0
  %204 = and i1 %203, %123
  %205 = or i1 %202, %204
  %206 = mul i32 %199, %126
  %207 = add i32 %31, %206
  %208 = getelementptr float, ptr %125, i32 %207
  %209 = add i32 %30, %195
  %210 = icmp sge i32 %209, 0
  %211 = icmp slt i32 %209, %151
  %212 = and i1 %210, %211
  %213 = icmp eq i32 %209, 0
  %214 = and i1 %213, %152
  %215 = or i1 %212, %214
  %216 = add i32 %209, %166
  %217 = getelementptr float, ptr %164, i32 %216
  br i1 %198, label %bb10, label %bb3

bb3:
  call void @ilgpu.debug.assert(i1 %17, ptr %18)
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  %218 = icmp sge i32 %31, %33
  br i1 %218, label %bb6, label %bb4

bb4:
  call void @ilgpu.debug.assert(i1 %38, ptr %39)
  call void @ilgpu.debug.assert(i1 %43, ptr %44)
  br label %bb5

bb5:
  br label %bb7

bb6:
  br label %bb7

bb7:
  %219 = phi i1 [ %55, %bb5 ], [ false, %bb6 ]
  %220 = xor i1 %219, -1
  br i1 %220, label %bb9, label %bb8

bb8:
  call void @ilgpu.debug.assert(i1 %60, ptr %61)
  call void @ilgpu.debug.assert(i1 %65, ptr %66)
  call void @ilgpu.debug.assert(i1 %75, ptr %76)
  call void @ilgpu.debug.assert(i1 %85, ptr %86)
  store float %196, ptr %91
  br label %bb9

bb9:
  ret void

bb10:
  call void @ilgpu.debug.assert(i1 %94, ptr %95)
  call void @ilgpu.debug.assert(i1 %98, ptr %99)
  call void @ilgpu.debug.assert(i1 %104, ptr %105)
  call void @ilgpu.debug.assert(i1 %109, ptr %110)
  call void @ilgpu.debug.assert(i1 %119, ptr %120)
  call void @ilgpu.debug.assert(i1 %205, ptr %124)
  %221 = load float, ptr %208
  store float %221, ptr %130
  call void @ilgpu.debug.assert(i1 %133, ptr %134)
  call void @ilgpu.debug.assert(i1 %137, ptr %138)
  call void @ilgpu.debug.assert(i1 %143, ptr %144)
  call void @ilgpu.debug.assert(i1 %148, ptr %149)
  call void @ilgpu.debug.assert(i1 %215, ptr %153)
  call void @ilgpu.debug.assert(i1 %162, ptr %163)
  %222 = load float, ptr %217
  store float %222, ptr %170
  call void @ilgpu.barrier.group()
  call void @ilgpu.debug.assert(i1 %173, ptr %174)
  %223 = load float, ptr %175
  call void @ilgpu.debug.assert(i1 %178, ptr %179)
  %224 = load float, ptr %181
  call void @ilgpu.debug.assert(i1 %184, ptr %185)
  %225 = load float, ptr %187
  call void @ilgpu.debug.assert(i1 %190, ptr %191)
  %226 = fmul float %223, %224
  %227 = fadd float %196, %226
  br label %bb11

bb11:
  %228 = load float, ptr %194
  call void @ilgpu.barrier.group()
  %229 = fmul float %225, %228
  %230 = fadd float %227, %229
  br label %bb2

}