; ModuleID = 'reduced.bc'
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

define i8 @fn_77() {
  %1 = alloca [1648 x i8], align 8
  %2 = alloca [6 x i8], align 1
  %3 = alloca [1664 x i8], align 8
  %4 = alloca [1656 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %2, ptr %3, i64 0, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr %1, ptr %3, i64 0, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr %4, ptr %2, i64 0, i1 false)
  %5 = getelementptr i8, ptr %4, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr %5, ptr %1, i64 0, i1 false)
  ret i8 0
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

attributes #0 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
