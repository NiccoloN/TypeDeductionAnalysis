; ModuleID = 'reduced.bc'
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%0 = type { %1, %1, %1, %1, i8, i8, [6 x i8] }
%1 = type { %2 }
%2 = type { %3, i64 }
%3 = type { %4, %6 }
%4 = type { i64, ptr, %5 }
%5 = type {}
%6 = type {}

define ptr @0(ptr %0) {
  %2 = call ptr @1(ptr %0)
  %3 = getelementptr i8, ptr %0, i64 24
  %4 = call ptr @1(ptr %3)
  %5 = getelementptr i8, ptr %0, i64 48
  %6 = call ptr @1(ptr %5)
  %7 = getelementptr i8, ptr %0, i64 72
  ret ptr %7
}

define ptr @1(ptr %0) {
  ret ptr %0
}

define ptr @2(ptr %0) {
  %2 = getelementptr %0, ptr %0, i64 0
  %3 = call ptr @0(ptr %0)
  ret ptr %3
}
