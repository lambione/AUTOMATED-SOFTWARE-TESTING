; ModuleID = 'binary_search.bc'
source_filename = "binary_search.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [42 x i8] c"Searching for position to insert %d in:\0A[\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [5 x i8] c"%d, \00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [5 x i8] c"%d]\0A\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !14
@.str.4 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !19
@.str.5 = private unnamed_addr constant [46 x i8] c"Please input an sorted array of 10 integers: \00", align 1, !dbg !21
@.str.6 = private unnamed_addr constant [33 x i8] c"The position to insert %d is %d\0A\00", align 1, !dbg !26
@.str.7 = private unnamed_addr constant [9 x i8] c"a[i] < x\00", align 1, !dbg !31
@.str.8 = private unnamed_addr constant [16 x i8] c"binary_search.c\00", align 1, !dbg !36
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !41
@.str.9 = private unnamed_addr constant [10 x i8] c"a[i] >= x\00", align 1, !dbg !47
@.str.10 = private unnamed_addr constant [41 x i8] c"The algorithm passed correctness check.\0A\00", align 1, !dbg !52

; Function Attrs: noinline nounwind uwtable
define dso_local void @print_data(ptr noundef %arr, i32 noundef %size, i32 noundef %target) #0 !dbg !67 {
entry:
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !75, metadata !DIExpression()), !dbg !76
  store i32 %target, ptr %target.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %target.addr, metadata !77, metadata !DIExpression()), !dbg !78
  %0 = load i32, ptr %target.addr, align 4, !dbg !79
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %0), !dbg !80
  call void @llvm.dbg.declare(metadata ptr %i, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 0, ptr %i, align 4, !dbg !83
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.body, %entry
  %1 = load i32, ptr %i, align 4, !dbg !85
  %2 = load i32, ptr %size.addr, align 4, !dbg !87
  %sub = sub nsw i32 %2, 1, !dbg !88
  %cmp = icmp slt i32 %1, %sub, !dbg !89
  br i1 %cmp, label %for.body, label %for.end, !dbg !90

for.body:                                         ; preds = %for.cond
  %3 = load ptr, ptr %arr.addr, align 8, !dbg !91
  %4 = load i32, ptr %i, align 4, !dbg !93
  %idxprom = sext i32 %4 to i64, !dbg !91
  %arrayidx = getelementptr inbounds i32, ptr %3, i64 %idxprom, !dbg !91
  %5 = load i32, ptr %arrayidx, align 4, !dbg !91
  %call1 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, i32 noundef %5), !dbg !94
  %6 = load i32, ptr %i, align 4, !dbg !95
  %inc = add nsw i32 %6, 1, !dbg !95
  store i32 %inc, ptr %i, align 4, !dbg !95
  br label %for.cond, !dbg !96, !llvm.loop !97

for.end:                                          ; preds = %for.cond
  %7 = load ptr, ptr %arr.addr, align 8, !dbg !100
  %8 = load i32, ptr %size.addr, align 4, !dbg !101
  %sub2 = sub nsw i32 %8, 1, !dbg !102
  %idxprom3 = sext i32 %sub2 to i64, !dbg !100
  %arrayidx4 = getelementptr inbounds i32, ptr %7, i64 %idxprom3, !dbg !100
  %9 = load i32, ptr %arrayidx4, align 4, !dbg !100
  %call5 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %9), !dbg !103
  ret void, !dbg !104
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @binary_search(ptr noundef %arr, i32 noundef %size, i32 noundef %target) #0 !dbg !105 {
entry:
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !110, metadata !DIExpression()), !dbg !111
  store i32 %target, ptr %target.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %target.addr, metadata !112, metadata !DIExpression()), !dbg !113
  %0 = load ptr, ptr %arr.addr, align 8, !dbg !114
  %1 = load i32, ptr %size.addr, align 4, !dbg !115
  %2 = load i32, ptr %target.addr, align 4, !dbg !116
  call void @print_data(ptr noundef %0, i32 noundef %1, i32 noundef %2), !dbg !117
  call void @llvm.dbg.declare(metadata ptr %left, metadata !118, metadata !DIExpression()), !dbg !119
  store i32 0, ptr %left, align 4, !dbg !119
  call void @llvm.dbg.declare(metadata ptr %right, metadata !120, metadata !DIExpression()), !dbg !121
  %3 = load i32, ptr %size.addr, align 4, !dbg !122
  store i32 %3, ptr %right, align 4, !dbg !121
  br label %while.cond, !dbg !123

while.cond:                                       ; preds = %if.end, %entry
  %4 = load i32, ptr %left, align 4, !dbg !124
  %5 = load i32, ptr %right, align 4, !dbg !125
  %cmp = icmp slt i32 %4, %5, !dbg !126
  br i1 %cmp, label %while.body, label %while.end, !dbg !123

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata ptr %mid, metadata !127, metadata !DIExpression()), !dbg !129
  %6 = load i32, ptr %left, align 4, !dbg !130
  %7 = load i32, ptr %right, align 4, !dbg !131
  %add = add nsw i32 %6, %7, !dbg !132
  %div = sdiv i32 %add, 2, !dbg !133
  store i32 %div, ptr %mid, align 4, !dbg !129
  %8 = load i32, ptr %target.addr, align 4, !dbg !134
  %9 = load ptr, ptr %arr.addr, align 8, !dbg !136
  %10 = load i32, ptr %mid, align 4, !dbg !137
  %idxprom = sext i32 %10 to i64, !dbg !136
  %arrayidx = getelementptr inbounds i32, ptr %9, i64 %idxprom, !dbg !136
  %11 = load i32, ptr %arrayidx, align 4, !dbg !136
  %cmp1 = icmp slt i32 %8, %11, !dbg !138
  br i1 %cmp1, label %if.then, label %if.else, !dbg !139

if.then:                                          ; preds = %while.body
  %12 = load i32, ptr %mid, align 4, !dbg !140
  store i32 %12, ptr %right, align 4, !dbg !142
  br label %if.end, !dbg !143

if.else:                                          ; preds = %while.body
  %13 = load i32, ptr %mid, align 4, !dbg !144
  %add2 = add nsw i32 %13, 1, !dbg !146
  store i32 %add2, ptr %left, align 4, !dbg !147
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !123, !llvm.loop !148

while.end:                                        ; preds = %while.cond
  %14 = load i32, ptr %left, align 4, !dbg !150
  ret i32 %14, !dbg !151
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_sorted(ptr noundef %arr, i32 noundef %size) #0 !dbg !152 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !155, metadata !DIExpression()), !dbg !156
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !157, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.declare(metadata ptr %i, metadata !159, metadata !DIExpression()), !dbg !161
  store i32 0, ptr %i, align 4, !dbg !161
  br label %for.cond, !dbg !162

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4, !dbg !163
  %1 = load i32, ptr %size.addr, align 4, !dbg !165
  %sub = sub nsw i32 %1, 1, !dbg !166
  %cmp = icmp slt i32 %0, %sub, !dbg !167
  br i1 %cmp, label %for.body, label %for.end, !dbg !168

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %arr.addr, align 8, !dbg !169
  %3 = load i32, ptr %i, align 4, !dbg !172
  %idxprom = sext i32 %3 to i64, !dbg !169
  %arrayidx = getelementptr inbounds i32, ptr %2, i64 %idxprom, !dbg !169
  %4 = load i32, ptr %arrayidx, align 4, !dbg !169
  %5 = load ptr, ptr %arr.addr, align 8, !dbg !173
  %6 = load i32, ptr %i, align 4, !dbg !174
  %add = add nsw i32 %6, 1, !dbg !175
  %idxprom1 = sext i32 %add to i64, !dbg !173
  %arrayidx2 = getelementptr inbounds i32, ptr %5, i64 %idxprom1, !dbg !173
  %7 = load i32, ptr %arrayidx2, align 4, !dbg !173
  %cmp3 = icmp sgt i32 %4, %7, !dbg !176
  br i1 %cmp3, label %if.then, label %for.inc, !dbg !177

if.then:                                          ; preds = %for.body
  store i32 0, ptr %retval, align 4, !dbg !178
  br label %return, !dbg !178

for.inc:                                          ; preds = %for.body
  %8 = load i32, ptr %i, align 4, !dbg !179
  %inc = add nsw i32 %8, 1, !dbg !179
  store i32 %inc, ptr %i, align 4, !dbg !179
  br label %for.cond, !dbg !180, !llvm.loop !181

for.end:                                          ; preds = %for.cond
  store i32 1, ptr %retval, align 4, !dbg !183
  br label %return, !dbg !183

return:                                           ; preds = %for.end, %if.then
  %9 = load i32, ptr %retval, align 4, !dbg !184
  ret i32 %9, !dbg !184
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !185 {
entry:
  %retval = alloca i32, align 4
  %a = alloca [10 x i32], align 16
  %x = alloca i32, align 4
  %pos = alloca i32, align 4
  %i = alloca i32, align 4
  %i9 = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @llvm.dbg.declare(metadata ptr %a, metadata !188, metadata !DIExpression()), !dbg !190
  call void @llvm.dbg.declare(metadata ptr %x, metadata !191, metadata !DIExpression()), !dbg !192
  %arraydecay = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !193
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 40, ptr noundef @.str.3), !dbg !194
  call void @klee_make_symbolic(ptr noundef %x, i64 noundef 4, ptr noundef @.str.4), !dbg !195
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.5), !dbg !196
  %arraydecay1 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !197
  %call2 = call i32 @is_sorted(ptr noundef %arraydecay1, i32 noundef 10), !dbg !198
  %conv = sext i32 %call2 to i64, !dbg !198
  call void @klee_assume(i64 noundef %conv), !dbg !199
  call void @llvm.dbg.declare(metadata ptr %pos, metadata !200, metadata !DIExpression()), !dbg !201
  %arraydecay3 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !202
  %0 = load i32, ptr %x, align 4, !dbg !203
  %call4 = call i32 @binary_search(ptr noundef %arraydecay3, i32 noundef 10, i32 noundef %0), !dbg !204
  store i32 %call4, ptr %pos, align 4, !dbg !201
  %1 = load i32, ptr %x, align 4, !dbg !205
  %2 = load i32, ptr %pos, align 4, !dbg !206
  %call5 = call i32 (ptr, ...) @printf(ptr noundef @.str.6, i32 noundef %1, i32 noundef %2), !dbg !207
  call void @llvm.dbg.declare(metadata ptr %i, metadata !208, metadata !DIExpression()), !dbg !210
  store i32 0, ptr %i, align 4, !dbg !210
  br label %for.cond, !dbg !211

for.cond:                                         ; preds = %for.inc, %entry
  %3 = load i32, ptr %i, align 4, !dbg !212
  %4 = load i32, ptr %pos, align 4, !dbg !214
  %cmp = icmp slt i32 %3, %4, !dbg !215
  br i1 %cmp, label %for.body, label %for.end, !dbg !216

for.body:                                         ; preds = %for.cond
  %5 = load i32, ptr %i, align 4, !dbg !217
  %idxprom = sext i32 %5 to i64, !dbg !217
  %arrayidx = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom, !dbg !217
  %6 = load i32, ptr %arrayidx, align 4, !dbg !217
  %7 = load i32, ptr %x, align 4, !dbg !217
  %cmp7 = icmp slt i32 %6, %7, !dbg !217
  br i1 %cmp7, label %for.inc, label %if.else, !dbg !221

if.else:                                          ; preds = %for.body
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !217
  unreachable, !dbg !217

for.inc:                                          ; preds = %for.body
  %8 = load i32, ptr %i, align 4, !dbg !222
  %inc = add nsw i32 %8, 1, !dbg !222
  store i32 %inc, ptr %i, align 4, !dbg !222
  br label %for.cond, !dbg !223, !llvm.loop !224

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata ptr %i9, metadata !226, metadata !DIExpression()), !dbg !228
  %9 = load i32, ptr %pos, align 4, !dbg !229
  store i32 %9, ptr %i9, align 4, !dbg !228
  br label %for.cond10, !dbg !230

for.cond10:                                       ; preds = %for.inc21, %for.end
  %10 = load i32, ptr %i9, align 4, !dbg !231
  %cmp11 = icmp slt i32 %10, 10, !dbg !233
  br i1 %cmp11, label %for.body13, label %for.end23, !dbg !234

for.body13:                                       ; preds = %for.cond10
  %11 = load i32, ptr %i9, align 4, !dbg !235
  %idxprom14 = sext i32 %11 to i64, !dbg !235
  %arrayidx15 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom14, !dbg !235
  %12 = load i32, ptr %arrayidx15, align 4, !dbg !235
  %13 = load i32, ptr %x, align 4, !dbg !235
  %cmp16 = icmp sge i32 %12, %13, !dbg !235
  br i1 %cmp16, label %for.inc21, label %if.else19, !dbg !239

if.else19:                                        ; preds = %for.body13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.8, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !235
  unreachable, !dbg !235

for.inc21:                                        ; preds = %for.body13
  %14 = load i32, ptr %i9, align 4, !dbg !240
  %inc22 = add nsw i32 %14, 1, !dbg !240
  store i32 %inc22, ptr %i9, align 4, !dbg !240
  br label %for.cond10, !dbg !241, !llvm.loop !242

for.end23:                                        ; preds = %for.cond10
  %call24 = call i32 (ptr, ...) @printf(ptr noundef @.str.10), !dbg !244
  ret i32 0, !dbg !245
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

declare void @klee_assume(i64 noundef) #2

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!57}
!llvm.module.flags = !{!59, !60, !61, !62, !63, !64, !65}
!llvm.ident = !{!66}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 9, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "binary_search.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "123dac7f4e25eea7dff272d0fa671703")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 336, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 42)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 11, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 5)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 13, type: !9, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 46, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 2)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 47, type: !16, isLocal: true, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !2, line: 48, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 46)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 33)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 9)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 16)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 88, elements: !45)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!45 = !{!46}
!46 = !DISubrange(count: 11)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 10)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 41)
!57 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !58, splitDebugInlining: false, nameTableKind: None)
!58 = !{!0, !7, !12, !14, !19, !21, !26, !31, !36, !41, !47, !52}
!59 = !{i32 7, !"Dwarf Version", i32 5}
!60 = !{i32 2, !"Debug Info Version", i32 3}
!61 = !{i32 1, !"wchar_size", i32 4}
!62 = !{i32 8, !"PIC Level", i32 2}
!63 = !{i32 7, !"PIE Level", i32 2}
!64 = !{i32 7, !"uwtable", i32 2}
!65 = !{i32 7, !"frame-pointer", i32 2}
!66 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!67 = distinct !DISubprogram(name: "print_data", scope: !2, file: !2, line: 8, type: !68, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !57, retainedNodes: !72)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !70, !71, !71}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!72 = !{}
!73 = !DILocalVariable(name: "arr", arg: 1, scope: !67, file: !2, line: 8, type: !70)
!74 = !DILocation(line: 8, column: 21, scope: !67)
!75 = !DILocalVariable(name: "size", arg: 2, scope: !67, file: !2, line: 8, type: !71)
!76 = !DILocation(line: 8, column: 32, scope: !67)
!77 = !DILocalVariable(name: "target", arg: 3, scope: !67, file: !2, line: 8, type: !71)
!78 = !DILocation(line: 8, column: 42, scope: !67)
!79 = !DILocation(line: 9, column: 58, scope: !67)
!80 = !DILocation(line: 9, column: 5, scope: !67)
!81 = !DILocalVariable(name: "i", scope: !82, file: !2, line: 10, type: !71)
!82 = distinct !DILexicalBlock(scope: !67, file: !2, line: 10, column: 5)
!83 = !DILocation(line: 10, column: 14, scope: !82)
!84 = !DILocation(line: 10, column: 10, scope: !82)
!85 = !DILocation(line: 10, column: 19, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !2, line: 10, column: 5)
!87 = !DILocation(line: 10, column: 23, scope: !86)
!88 = !DILocation(line: 10, column: 27, scope: !86)
!89 = !DILocation(line: 10, column: 21, scope: !86)
!90 = !DILocation(line: 10, column: 5, scope: !82)
!91 = !DILocation(line: 11, column: 24, scope: !92)
!92 = distinct !DILexicalBlock(scope: !86, file: !2, line: 10, column: 36)
!93 = !DILocation(line: 11, column: 28, scope: !92)
!94 = !DILocation(line: 11, column: 9, scope: !92)
!95 = !DILocation(line: 10, column: 32, scope: !86)
!96 = !DILocation(line: 10, column: 5, scope: !86)
!97 = distinct !{!97, !90, !98, !99}
!98 = !DILocation(line: 12, column: 5, scope: !82)
!99 = !{!"llvm.loop.mustprogress"}
!100 = !DILocation(line: 13, column: 21, scope: !67)
!101 = !DILocation(line: 13, column: 25, scope: !67)
!102 = !DILocation(line: 13, column: 29, scope: !67)
!103 = !DILocation(line: 13, column: 5, scope: !67)
!104 = !DILocation(line: 14, column: 1, scope: !67)
!105 = distinct !DISubprogram(name: "binary_search", scope: !2, file: !2, line: 17, type: !106, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !57, retainedNodes: !72)
!106 = !DISubroutineType(types: !107)
!107 = !{!71, !70, !71, !71}
!108 = !DILocalVariable(name: "arr", arg: 1, scope: !105, file: !2, line: 17, type: !70)
!109 = !DILocation(line: 17, column: 23, scope: !105)
!110 = !DILocalVariable(name: "size", arg: 2, scope: !105, file: !2, line: 17, type: !71)
!111 = !DILocation(line: 17, column: 34, scope: !105)
!112 = !DILocalVariable(name: "target", arg: 3, scope: !105, file: !2, line: 17, type: !71)
!113 = !DILocation(line: 17, column: 44, scope: !105)
!114 = !DILocation(line: 19, column: 16, scope: !105)
!115 = !DILocation(line: 19, column: 21, scope: !105)
!116 = !DILocation(line: 19, column: 27, scope: !105)
!117 = !DILocation(line: 19, column: 5, scope: !105)
!118 = !DILocalVariable(name: "left", scope: !105, file: !2, line: 21, type: !71)
!119 = !DILocation(line: 21, column: 9, scope: !105)
!120 = !DILocalVariable(name: "right", scope: !105, file: !2, line: 22, type: !71)
!121 = !DILocation(line: 22, column: 9, scope: !105)
!122 = !DILocation(line: 22, column: 17, scope: !105)
!123 = !DILocation(line: 23, column: 5, scope: !105)
!124 = !DILocation(line: 23, column: 12, scope: !105)
!125 = !DILocation(line: 23, column: 19, scope: !105)
!126 = !DILocation(line: 23, column: 17, scope: !105)
!127 = !DILocalVariable(name: "mid", scope: !128, file: !2, line: 24, type: !71)
!128 = distinct !DILexicalBlock(scope: !105, file: !2, line: 23, column: 26)
!129 = !DILocation(line: 24, column: 13, scope: !128)
!130 = !DILocation(line: 24, column: 20, scope: !128)
!131 = !DILocation(line: 24, column: 27, scope: !128)
!132 = !DILocation(line: 24, column: 25, scope: !128)
!133 = !DILocation(line: 24, column: 34, scope: !128)
!134 = !DILocation(line: 25, column: 13, scope: !135)
!135 = distinct !DILexicalBlock(scope: !128, file: !2, line: 25, column: 13)
!136 = !DILocation(line: 25, column: 22, scope: !135)
!137 = !DILocation(line: 25, column: 26, scope: !135)
!138 = !DILocation(line: 25, column: 20, scope: !135)
!139 = !DILocation(line: 25, column: 13, scope: !128)
!140 = !DILocation(line: 26, column: 21, scope: !141)
!141 = distinct !DILexicalBlock(scope: !135, file: !2, line: 25, column: 32)
!142 = !DILocation(line: 26, column: 19, scope: !141)
!143 = !DILocation(line: 27, column: 9, scope: !141)
!144 = !DILocation(line: 28, column: 20, scope: !145)
!145 = distinct !DILexicalBlock(scope: !135, file: !2, line: 27, column: 16)
!146 = !DILocation(line: 28, column: 24, scope: !145)
!147 = !DILocation(line: 28, column: 18, scope: !145)
!148 = distinct !{!148, !123, !149, !99}
!149 = !DILocation(line: 30, column: 5, scope: !105)
!150 = !DILocation(line: 31, column: 12, scope: !105)
!151 = !DILocation(line: 31, column: 5, scope: !105)
!152 = distinct !DISubprogram(name: "is_sorted", scope: !2, file: !2, line: 35, type: !153, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !57, retainedNodes: !72)
!153 = !DISubroutineType(types: !154)
!154 = !{!71, !70, !71}
!155 = !DILocalVariable(name: "arr", arg: 1, scope: !152, file: !2, line: 35, type: !70)
!156 = !DILocation(line: 35, column: 19, scope: !152)
!157 = !DILocalVariable(name: "size", arg: 2, scope: !152, file: !2, line: 35, type: !71)
!158 = !DILocation(line: 35, column: 30, scope: !152)
!159 = !DILocalVariable(name: "i", scope: !160, file: !2, line: 36, type: !71)
!160 = distinct !DILexicalBlock(scope: !152, file: !2, line: 36, column: 5)
!161 = !DILocation(line: 36, column: 13, scope: !160)
!162 = !DILocation(line: 36, column: 9, scope: !160)
!163 = !DILocation(line: 36, column: 20, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !2, line: 36, column: 5)
!165 = !DILocation(line: 36, column: 24, scope: !164)
!166 = !DILocation(line: 36, column: 28, scope: !164)
!167 = !DILocation(line: 36, column: 22, scope: !164)
!168 = !DILocation(line: 36, column: 5, scope: !160)
!169 = !DILocation(line: 37, column: 13, scope: !170)
!170 = distinct !DILexicalBlock(scope: !171, file: !2, line: 37, column: 13)
!171 = distinct !DILexicalBlock(scope: !164, file: !2, line: 36, column: 38)
!172 = !DILocation(line: 37, column: 17, scope: !170)
!173 = !DILocation(line: 37, column: 22, scope: !170)
!174 = !DILocation(line: 37, column: 26, scope: !170)
!175 = !DILocation(line: 37, column: 27, scope: !170)
!176 = !DILocation(line: 37, column: 20, scope: !170)
!177 = !DILocation(line: 37, column: 13, scope: !171)
!178 = !DILocation(line: 37, column: 32, scope: !170)
!179 = !DILocation(line: 36, column: 34, scope: !164)
!180 = !DILocation(line: 36, column: 5, scope: !164)
!181 = distinct !{!181, !168, !182, !99}
!182 = !DILocation(line: 38, column: 5, scope: !160)
!183 = !DILocation(line: 39, column: 5, scope: !152)
!184 = !DILocation(line: 40, column: 1, scope: !152)
!185 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 43, type: !186, scopeLine: 43, spFlags: DISPFlagDefinition, unit: !57, retainedNodes: !72)
!186 = !DISubroutineType(types: !187)
!187 = !{!71}
!188 = !DILocalVariable(name: "a", scope: !185, file: !2, line: 44, type: !189)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 320, elements: !50)
!190 = !DILocation(line: 44, column: 9, scope: !185)
!191 = !DILocalVariable(name: "x", scope: !185, file: !2, line: 45, type: !71)
!192 = !DILocation(line: 45, column: 9, scope: !185)
!193 = !DILocation(line: 46, column: 24, scope: !185)
!194 = !DILocation(line: 46, column: 5, scope: !185)
!195 = !DILocation(line: 47, column: 5, scope: !185)
!196 = !DILocation(line: 48, column: 5, scope: !185)
!197 = !DILocation(line: 55, column: 27, scope: !185)
!198 = !DILocation(line: 55, column: 17, scope: !185)
!199 = !DILocation(line: 55, column: 5, scope: !185)
!200 = !DILocalVariable(name: "pos", scope: !185, file: !2, line: 56, type: !71)
!201 = !DILocation(line: 56, column: 9, scope: !185)
!202 = !DILocation(line: 56, column: 29, scope: !185)
!203 = !DILocation(line: 56, column: 36, scope: !185)
!204 = !DILocation(line: 56, column: 15, scope: !185)
!205 = !DILocation(line: 58, column: 49, scope: !185)
!206 = !DILocation(line: 58, column: 52, scope: !185)
!207 = !DILocation(line: 58, column: 5, scope: !185)
!208 = !DILocalVariable(name: "i", scope: !209, file: !2, line: 62, type: !71)
!209 = distinct !DILexicalBlock(scope: !185, file: !2, line: 62, column: 5)
!210 = !DILocation(line: 62, column: 14, scope: !209)
!211 = !DILocation(line: 62, column: 10, scope: !209)
!212 = !DILocation(line: 62, column: 21, scope: !213)
!213 = distinct !DILexicalBlock(scope: !209, file: !2, line: 62, column: 5)
!214 = !DILocation(line: 62, column: 25, scope: !213)
!215 = !DILocation(line: 62, column: 23, scope: !213)
!216 = !DILocation(line: 62, column: 5, scope: !209)
!217 = !DILocation(line: 63, column: 9, scope: !218)
!218 = distinct !DILexicalBlock(scope: !219, file: !2, line: 63, column: 9)
!219 = distinct !DILexicalBlock(scope: !220, file: !2, line: 63, column: 9)
!220 = distinct !DILexicalBlock(scope: !213, file: !2, line: 62, column: 35)
!221 = !DILocation(line: 63, column: 9, scope: !219)
!222 = !DILocation(line: 62, column: 31, scope: !213)
!223 = !DILocation(line: 62, column: 5, scope: !213)
!224 = distinct !{!224, !216, !225, !99}
!225 = !DILocation(line: 64, column: 5, scope: !209)
!226 = !DILocalVariable(name: "i", scope: !227, file: !2, line: 65, type: !71)
!227 = distinct !DILexicalBlock(scope: !185, file: !2, line: 65, column: 5)
!228 = !DILocation(line: 65, column: 14, scope: !227)
!229 = !DILocation(line: 65, column: 18, scope: !227)
!230 = !DILocation(line: 65, column: 10, scope: !227)
!231 = !DILocation(line: 65, column: 23, scope: !232)
!232 = distinct !DILexicalBlock(scope: !227, file: !2, line: 65, column: 5)
!233 = !DILocation(line: 65, column: 25, scope: !232)
!234 = !DILocation(line: 65, column: 5, scope: !227)
!235 = !DILocation(line: 66, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !237, file: !2, line: 66, column: 9)
!237 = distinct !DILexicalBlock(scope: !238, file: !2, line: 66, column: 9)
!238 = distinct !DILexicalBlock(scope: !232, file: !2, line: 65, column: 36)
!239 = !DILocation(line: 66, column: 9, scope: !237)
!240 = !DILocation(line: 65, column: 32, scope: !232)
!241 = !DILocation(line: 65, column: 5, scope: !232)
!242 = distinct !{!242, !234, !243, !99}
!243 = !DILocation(line: 67, column: 5, scope: !227)
!244 = !DILocation(line: 69, column: 5, scope: !185)
!245 = !DILocation(line: 70, column: 5, scope: !185)
