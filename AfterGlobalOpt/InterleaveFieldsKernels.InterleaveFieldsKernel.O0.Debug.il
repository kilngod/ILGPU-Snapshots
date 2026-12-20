; stage: AfterGlobalOpt  opt: O0
; module: InterleaveFieldsKernel  [intptr: i64]

%struct.0 = type { i32, i32, i32, i32 }
%struct.1 = type { i32, i32, i32, i32, i32, i32, i32, i32 }
%view.struct = view %struct.1
%struct.2 = type { %view.struct, i64, i8 }
%struct.3 = type { view<%struct.1>, i64, i8 }

define void @InterleaveFieldsKernel(i32 %p0, %struct.3 %p1) {
entry:
  %0 = alloca %struct.3, i32 1
  store %struct.3 %p1, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.3>
  %2 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %3 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %4 = getelementptr %struct.1, ptr %2, i32 %3
  %5 = getelementptr inbounds %struct.1, ptr %4, i32 0, i32 0
  %6 = bitcast ptr %5 to ptr ; %struct.0 -> i8
  %7 = load i8, ptr %6
  %8 = alloca i32, i32 1
  store i32 %p0, ptr %8
  %9 = addrspacecast ptr %8 to ptr<i32>
  %10 = call i32 @get_X(ptr<i32> %9)
  %11 = bitcast ptr %5 to ptr ; %struct.0 -> i32
  store i32 %10, ptr %11
  %12 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %13 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %14 = getelementptr %struct.1, ptr %12, i32 %13
  %15 = getelementptr inbounds %struct.1, ptr %14, i32 0, i32 0
  %16 = bitcast ptr %15 to ptr ; %struct.0 -> i8
  %17 = load i8, ptr %16
  %18 = alloca i32, i32 1
  store i32 0, ptr %18
  %19 = addrspacecast ptr %18 to ptr<i32>
  call void @.ctor(ptr<i32> %19, i32 1)
  %20 = load i32, ptr %18
  %21 = alloca i32, i32 1
  store i32 %p0, ptr %21
  %22 = alloca i32, i32 1
  store i32 %20, ptr %22
  %23 = alloca i32, i32 1
  %24 = addrspacecast ptr %21 to ptr<i32>
  %25 = call i32 @get_X(ptr<i32> %24)
  %26 = addrspacecast ptr %22 to ptr<i32>
  %27 = call i32 @get_X(ptr<i32> %26)
  store i32 0, ptr %23
  %28 = addrspacecast ptr %23 to ptr<i32>
  %29 = add i32 %25, %27
  call void @.ctor(ptr<i32> %28, i32 %29)
  %30 = load i32, ptr %23
  %31 = alloca i32, i32 1
  store i32 %30, ptr %31
  %32 = addrspacecast ptr %31 to ptr<i32>
  %33 = call i32 @get_X(ptr<i32> %32)
  %34 = bitcast ptr %15 to ptr ; %struct.0 -> i32
  %35 = getelementptr i32, ptr %34, i32 1
  store i32 %33, ptr %35
  %36 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %37 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %38 = getelementptr %struct.1, ptr %36, i32 %37
  %39 = getelementptr inbounds %struct.1, ptr %38, i32 0, i32 0
  %40 = bitcast ptr %39 to ptr ; %struct.0 -> i8
  %41 = load i8, ptr %40
  %42 = alloca i32, i32 1
  store i32 0, ptr %42
  %43 = addrspacecast ptr %42 to ptr<i32>
  call void @.ctor(ptr<i32> %43, i32 2)
  %44 = load i32, ptr %42
  %45 = alloca i32, i32 1
  store i32 %p0, ptr %45
  %46 = alloca i32, i32 1
  store i32 %44, ptr %46
  %47 = alloca i32, i32 1
  %48 = addrspacecast ptr %45 to ptr<i32>
  %49 = call i32 @get_X(ptr<i32> %48)
  %50 = addrspacecast ptr %46 to ptr<i32>
  %51 = call i32 @get_X(ptr<i32> %50)
  store i32 0, ptr %47
  %52 = addrspacecast ptr %47 to ptr<i32>
  %53 = add i32 %49, %51
  call void @.ctor(ptr<i32> %52, i32 %53)
  %54 = load i32, ptr %47
  %55 = alloca i32, i32 1
  store i32 %54, ptr %55
  %56 = addrspacecast ptr %55 to ptr<i32>
  %57 = call i32 @get_X(ptr<i32> %56)
  %58 = bitcast ptr %39 to ptr ; %struct.0 -> i32
  %59 = getelementptr i32, ptr %58, i32 2
  store i32 %57, ptr %59
  %60 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %61 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %62 = getelementptr %struct.1, ptr %60, i32 %61
  %63 = getelementptr inbounds %struct.1, ptr %62, i32 0, i32 0
  %64 = bitcast ptr %63 to ptr ; %struct.0 -> i8
  %65 = load i8, ptr %64
  %66 = alloca i32, i32 1
  store i32 0, ptr %66
  %67 = addrspacecast ptr %66 to ptr<i32>
  call void @.ctor(ptr<i32> %67, i32 3)
  %68 = load i32, ptr %66
  %69 = alloca i32, i32 1
  store i32 %p0, ptr %69
  %70 = alloca i32, i32 1
  store i32 %68, ptr %70
  %71 = alloca i32, i32 1
  %72 = addrspacecast ptr %69 to ptr<i32>
  %73 = call i32 @get_X(ptr<i32> %72)
  %74 = addrspacecast ptr %70 to ptr<i32>
  %75 = call i32 @get_X(ptr<i32> %74)
  store i32 0, ptr %71
  %76 = addrspacecast ptr %71 to ptr<i32>
  %77 = add i32 %73, %75
  call void @.ctor(ptr<i32> %76, i32 %77)
  %78 = load i32, ptr %71
  %79 = alloca i32, i32 1
  store i32 %78, ptr %79
  %80 = addrspacecast ptr %79 to ptr<i32>
  %81 = call i32 @get_X(ptr<i32> %80)
  %82 = bitcast ptr %63 to ptr ; %struct.0 -> i32
  %83 = getelementptr i32, ptr %82, i32 3
  store i32 %81, ptr %83
  %84 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %85 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %86 = getelementptr %struct.1, ptr %84, i32 %85
  %87 = getelementptr inbounds %struct.1, ptr %86, i32 0, i32 4
  %88 = bitcast ptr %87 to ptr ; %struct.0 -> i8
  %89 = load i8, ptr %88
  %90 = alloca i32, i32 1
  store i32 0, ptr %90
  %91 = addrspacecast ptr %90 to ptr<i32>
  call void @.ctor(ptr<i32> %91, i32 4)
  %92 = load i32, ptr %90
  %93 = alloca i32, i32 1
  store i32 %p0, ptr %93
  %94 = alloca i32, i32 1
  store i32 %92, ptr %94
  %95 = alloca i32, i32 1
  %96 = addrspacecast ptr %93 to ptr<i32>
  %97 = call i32 @get_X(ptr<i32> %96)
  %98 = addrspacecast ptr %94 to ptr<i32>
  %99 = call i32 @get_X(ptr<i32> %98)
  store i32 0, ptr %95
  %100 = addrspacecast ptr %95 to ptr<i32>
  %101 = add i32 %97, %99
  call void @.ctor(ptr<i32> %100, i32 %101)
  %102 = load i32, ptr %95
  %103 = alloca i32, i32 1
  store i32 %102, ptr %103
  %104 = addrspacecast ptr %103 to ptr<i32>
  %105 = call i32 @get_X(ptr<i32> %104)
  %106 = bitcast ptr %87 to ptr ; %struct.0 -> i32
  store i32 %105, ptr %106
  %107 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %108 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %109 = getelementptr %struct.1, ptr %107, i32 %108
  %110 = getelementptr inbounds %struct.1, ptr %109, i32 0, i32 4
  %111 = bitcast ptr %110 to ptr ; %struct.0 -> i8
  %112 = load i8, ptr %111
  %113 = alloca i32, i32 1
  store i32 0, ptr %113
  %114 = addrspacecast ptr %113 to ptr<i32>
  call void @.ctor(ptr<i32> %114, i32 5)
  %115 = load i32, ptr %113
  %116 = alloca i32, i32 1
  store i32 %p0, ptr %116
  %117 = alloca i32, i32 1
  store i32 %115, ptr %117
  %118 = alloca i32, i32 1
  %119 = addrspacecast ptr %116 to ptr<i32>
  %120 = call i32 @get_X(ptr<i32> %119)
  %121 = addrspacecast ptr %117 to ptr<i32>
  %122 = call i32 @get_X(ptr<i32> %121)
  store i32 0, ptr %118
  %123 = addrspacecast ptr %118 to ptr<i32>
  %124 = add i32 %120, %122
  call void @.ctor(ptr<i32> %123, i32 %124)
  %125 = load i32, ptr %118
  %126 = alloca i32, i32 1
  store i32 %125, ptr %126
  %127 = addrspacecast ptr %126 to ptr<i32>
  %128 = call i32 @get_X(ptr<i32> %127)
  %129 = bitcast ptr %110 to ptr ; %struct.0 -> i32
  %130 = getelementptr i32, ptr %129, i32 1
  store i32 %128, ptr %130
  %131 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %132 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %133 = getelementptr %struct.1, ptr %131, i32 %132
  %134 = getelementptr inbounds %struct.1, ptr %133, i32 0, i32 4
  %135 = bitcast ptr %134 to ptr ; %struct.0 -> i8
  %136 = load i8, ptr %135
  %137 = alloca i32, i32 1
  store i32 0, ptr %137
  %138 = addrspacecast ptr %137 to ptr<i32>
  call void @.ctor(ptr<i32> %138, i32 6)
  %139 = load i32, ptr %137
  %140 = alloca i32, i32 1
  store i32 %p0, ptr %140
  %141 = alloca i32, i32 1
  store i32 %139, ptr %141
  %142 = alloca i32, i32 1
  %143 = addrspacecast ptr %140 to ptr<i32>
  %144 = call i32 @get_X(ptr<i32> %143)
  %145 = addrspacecast ptr %141 to ptr<i32>
  %146 = call i32 @get_X(ptr<i32> %145)
  store i32 0, ptr %142
  %147 = addrspacecast ptr %142 to ptr<i32>
  %148 = add i32 %144, %146
  call void @.ctor(ptr<i32> %147, i32 %148)
  %149 = load i32, ptr %142
  %150 = alloca i32, i32 1
  store i32 %149, ptr %150
  %151 = addrspacecast ptr %150 to ptr<i32>
  %152 = call i32 @get_X(ptr<i32> %151)
  %153 = bitcast ptr %134 to ptr ; %struct.0 -> i32
  %154 = getelementptr i32, ptr %153, i32 2
  store i32 %152, ptr %154
  %155 = call %view.struct @get_BaseView(ptr<%struct.3> %1)
  %156 = call i32 @ComputeLinearIndex(ptr<%struct.3> %1, i32 %p0)
  %157 = getelementptr %struct.1, ptr %155, i32 %156
  %158 = getelementptr inbounds %struct.1, ptr %157, i32 0, i32 4
  %159 = bitcast ptr %158 to ptr ; %struct.0 -> i8
  %160 = load i8, ptr %159
  %161 = alloca i32, i32 1
  store i32 0, ptr %161
  %162 = addrspacecast ptr %161 to ptr<i32>
  call void @.ctor(ptr<i32> %162, i32 7)
  %163 = load i32, ptr %161
  %164 = alloca i32, i32 1
  store i32 %p0, ptr %164
  %165 = alloca i32, i32 1
  store i32 %163, ptr %165
  %166 = alloca i32, i32 1
  %167 = addrspacecast ptr %164 to ptr<i32>
  %168 = call i32 @get_X(ptr<i32> %167)
  %169 = addrspacecast ptr %165 to ptr<i32>
  %170 = call i32 @get_X(ptr<i32> %169)
  store i32 0, ptr %166
  %171 = addrspacecast ptr %166 to ptr<i32>
  %172 = add i32 %168, %170
  call void @.ctor(ptr<i32> %171, i32 %172)
  %173 = load i32, ptr %166
  %174 = alloca i32, i32 1
  store i32 %173, ptr %174
  %175 = addrspacecast ptr %174 to ptr<i32>
  %176 = call i32 @get_X(ptr<i32> %175)
  %177 = bitcast ptr %158 to ptr ; %struct.0 -> i32
  %178 = getelementptr i32, ptr %177, i32 3
  store i32 %176, ptr %178
  ret void

}

define void @.ctor(ptr<i32> %p0, i32 %p1) {
entry:
  store i32 %p1, ptr %p0
  ret void

}

define i32 @ComputeLinearIndex(ptr<%struct.2> %p0, i32 %p1) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 2
  %1 = load i8, ptr %0
  %2 = alloca i64, i32 1
  store i64 0, ptr %2
  %3 = call i64 @get_Extent(ptr<%struct.2> %p0)
  store i64 %3, ptr %2
  %4 = addrspacecast ptr %2 to ptr<i64>
  %5 = call i32 @ToIntIndex(ptr<i64> %4)
  %6 = call i32 @ComputeElementIndexChecked(i8 %1, i32 %p1, i32 %5)
  ret i32 %6

}

define i32 @ComputeElementIndexChecked(i8 %p0, i32 %p1, i32 %p2) {
entry:
  %0 = icmp sge i32 %p1, 0
  %1 = icmp slt i32 %p1, %p2
  %2 = and i1 %0, %1
  %3 = icmp eq i32 %p1, 0
  %4 = icmp eq i32 %p2, 0
  %5 = and i1 %3, %4
  %6 = or i1 %2, %5
  %7 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %6, ptr %7)
  %8 = alloca i8, i32 1
  store i8 %p0, ptr %8
  %9 = alloca i32, i32 1
  store i32 %p1, ptr %9
  %10 = addrspacecast ptr %9 to ptr<i32>
  %11 = call i32 @get_X(ptr<i32> %10)
  %12 = addrspacecast ptr %8 to ptr<i8>
  %13 = call i32 @get_XStride(ptr<i8> %12)
  %14 = mul i32 %11, %13
  ret i32 %14

}

define i32 @get_XStride(ptr<i8> %p0) {
entry:
  ret i32 1

}

define i32 @get_X(ptr<i32> %p0) {
entry:
  %0 = load i32, ptr %p0
  ret i32 %0

}

define i32 @ToIntIndex(ptr<i64> %p0) {
entry:
  %0 = load i64, ptr %p0
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = load i64, ptr %p0
  %6 = trunc i64 %5 to i32
  ret i32 %6

}

define i64 @get_Extent(ptr<%struct.2> %p0) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 1
  %1 = load i64, ptr %0
  ret i64 %1

}

define %view.struct @get_BaseView(ptr<%struct.2> %p0) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 0
  %1 = load %view.struct, ptr %0
  ret %view.struct %1

}

