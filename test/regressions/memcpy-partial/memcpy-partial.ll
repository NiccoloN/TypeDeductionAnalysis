target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

define void @f() {
  %61 = alloca [1648 x i8], align 8
  %62 = alloca [6 x i8], align 1
  %63 = alloca [1664 x i8], align 8
  %67 = alloca [1656 x i8], align 8
  %132 = getelementptr inbounds i8, ptr %63, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr %62, ptr %132, i64 6, i1 false)
  %133 = getelementptr inbounds i8, ptr %63, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr %61, ptr %133, i64 1648, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr %67, ptr %62, i64 6, i1 false)
  %134 = getelementptr inbounds i8, ptr %67, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %134, ptr %61, i64 1648, i1 false)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
