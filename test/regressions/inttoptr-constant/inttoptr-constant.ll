; ModuleID = 'reduced.bc'
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%0 = type { [38 x i32], i32, [1 x i32] }
%1 = type { i64, [1 x i64] }
%2 = type { %3, ptr }
%3 = type { i64, [4 x i64] }
%4 = type { i8, i8 }
%5 = type { %6, %6, %6, %6, i8, i8, [6 x i8] }
%6 = type { %7 }
%7 = type { %8, i64 }
%8 = type { %9, %10 }
%9 = type { i64, ptr, %10 }
%10 = type {}

@0 = external constant [1 x i8]

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

define ptr @fn_1165() {
  %1 = call ptr @fn_1178(ptr @0)
  ret ptr %1
}

define ptr @fn_1178(ptr %0) {
  %2 = call ptr @fn_1196(ptr %0)
  ret ptr %2
}

define ptr @1(ptr %0) {
  ret ptr %0
}

define ptr @fn_1196(ptr %0) {
  %2 = call ptr @2(ptr %0)
  ret ptr %2
}

define ptr @2(ptr %0) {
  %2 = call ptr @1(ptr %0)
  ret ptr %2
}

define ptr @fn_1285() {
  %1 = getelementptr %0, ptr null, i64 0
  %2 = call ptr @1(ptr %1)
  ret ptr %2
}

define ptr @fn_1303() {
  %1 = getelementptr %1, ptr null, i64 0
  %2 = call ptr @1(ptr %1)
  ret ptr %2
}

define ptr @fn_1317() {
  %1 = getelementptr %2, ptr null, i64 0
  %2 = call ptr @1(ptr %1)
  ret ptr %2
}

define ptr @fn_2960() {
  %1 = getelementptr %4, ptr null, i64 0
  %2 = call ptr @1(ptr %1)
  ret ptr %2
}

define void @3(ptr %0) {
  %2 = load ptr, ptr %0, align 8
  store ptr inttoptr (i64 1 to ptr), ptr %0, align 8
  %3 = call ptr @1(ptr %2)
  store i32 0, ptr %2, align 4
  ret void
}

define ptr @4(ptr %0) {
  ret ptr %0
}

define void @5() personality ptr null {
  %1 = alloca [24 x i8], align 8
  %.sroa.1.0..sroa_idx = getelementptr i8, ptr %1, i64 8
  store ptr inttoptr (i64 1 to ptr), ptr %.sroa.1.0..sroa_idx, align 8
  ret void

2:                                                ; No predecessors!
  %3 = call ptr @4(ptr %1)
  resume { ptr, i32 } zeroinitializer
}

define ptr @fn_6457(ptr %0) personality ptr null {
  %2 = getelementptr %5, ptr null, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr %2, ptr %0, i64 104, i1 false)
  ret ptr null

3:                                                ; No predecessors!
  %4 = call ptr @6(ptr %0)
  resume { ptr, i32 } zeroinitializer
}

define ptr @6(ptr %0) {
  %2 = call ptr @4(ptr %0)
  %3 = getelementptr i8, ptr %0, i64 48
  %4 = call ptr @4(ptr %3)
  %5 = getelementptr i8, ptr %0, i64 72
  %6 = call ptr @4(ptr %5)
  ret ptr %6
}

attributes #0 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
