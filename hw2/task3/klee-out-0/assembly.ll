; ModuleID = 'binary_search.bc'
source_filename = "binary_search.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [46 x i8] c"Please input an sorted array of 10 integers: \00", align 1, !dbg !9
@.str.3 = private unnamed_addr constant [3 x i8] c"%d\00", align 1, !dbg !14
@.str.4 = private unnamed_addr constant [26 x i8] c"Please input an integer: \00", align 1, !dbg !19
@.str.5 = private unnamed_addr constant [9 x i8] c"a[i] < x\00", align 1, !dbg !24
@.str.6 = private unnamed_addr constant [16 x i8] c"binary_search.c\00", align 1, !dbg !29
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !34
@.str.7 = private unnamed_addr constant [10 x i8] c"a[i] >= x\00", align 1, !dbg !40
@.str.8 = private unnamed_addr constant [41 x i8] c"The algorithm passed correctness check.\0A\00", align 1, !dbg !45

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @binary_search(ptr noundef %arr, i32 noundef %size, i32 noundef %target) #0 !dbg !60 {
entry:
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !66, metadata !DIExpression()), !dbg !67
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 %target, ptr %target.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %target.addr, metadata !70, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.declare(metadata ptr %left, metadata !72, metadata !DIExpression()), !dbg !73
  store i32 0, ptr %left, align 4, !dbg !73
  call void @llvm.dbg.declare(metadata ptr %right, metadata !74, metadata !DIExpression()), !dbg !75
  %0 = load i32, ptr %size.addr, align 4, !dbg !76
  store i32 %0, ptr %right, align 4, !dbg !75
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %if.end, %entry
  %1 = load i32, ptr %left, align 4, !dbg !78
  %2 = load i32, ptr %right, align 4, !dbg !79
  %cmp = icmp slt i32 %1, %2, !dbg !80
  br i1 %cmp, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata ptr %mid, metadata !81, metadata !DIExpression()), !dbg !83
  %3 = load i32, ptr %left, align 4, !dbg !84
  %4 = load i32, ptr %right, align 4, !dbg !85
  %add = add nsw i32 %3, %4, !dbg !86
  %div = sdiv i32 %add, 2, !dbg !87
  store i32 %div, ptr %mid, align 4, !dbg !83
  %5 = load i32, ptr %target.addr, align 4, !dbg !88
  %6 = load ptr, ptr %arr.addr, align 8, !dbg !90
  %7 = load i32, ptr %mid, align 4, !dbg !91
  %idxprom = sext i32 %7 to i64, !dbg !90
  %arrayidx = getelementptr inbounds i32, ptr %6, i64 %idxprom, !dbg !90
  %8 = load i32, ptr %arrayidx, align 4, !dbg !90
  %cmp1 = icmp slt i32 %5, %8, !dbg !92
  br i1 %cmp1, label %if.then, label %if.else, !dbg !93

if.then:                                          ; preds = %while.body
  %9 = load i32, ptr %mid, align 4, !dbg !94
  store i32 %9, ptr %right, align 4, !dbg !96
  br label %if.end, !dbg !97

if.else:                                          ; preds = %while.body
  %10 = load i32, ptr %mid, align 4, !dbg !98
  %add2 = add nsw i32 %10, 1, !dbg !100
  store i32 %add2, ptr %left, align 4, !dbg !101
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !77, !llvm.loop !102

while.end:                                        ; preds = %while.cond
  %11 = load i32, ptr %left, align 4, !dbg !105
  ret i32 %11, !dbg !106
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !107 {
entry:
  %retval = alloca i32, align 4
  %a = alloca [10 x i32], align 16
  %x = alloca i32, align 4
  %i = alloca i32, align 4
  %pos = alloca i32, align 4
  %i6 = alloca i32, align 4
  %i16 = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @llvm.dbg.declare(metadata ptr %a, metadata !110, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.declare(metadata ptr %x, metadata !113, metadata !DIExpression()), !dbg !114
  %arraydecay = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !115
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 10, ptr noundef @.str), !dbg !116
  call void @klee_make_symbolic(ptr noundef %x, i64 noundef 4, ptr noundef @.str.1), !dbg !117
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2), !dbg !118
  call void @llvm.dbg.declare(metadata ptr %i, metadata !119, metadata !DIExpression()), !dbg !121
  store i32 0, ptr %i, align 4, !dbg !121
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, ptr %i, align 4, !dbg !123
  %cmp = icmp slt i32 %0, 10, !dbg !125
  br i1 %cmp, label %for.body, label %for.end, !dbg !126

for.body:                                         ; preds = %for.cond
  %1 = load i32, ptr %i, align 4, !dbg !127
  %idxprom = sext i32 %1 to i64, !dbg !129
  %arrayidx = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom, !dbg !129
  %call1 = call i32 (ptr, ...) @__isoc99_scanf(ptr noundef @.str.3, ptr noundef %arrayidx), !dbg !130
  %2 = load i32, ptr %i, align 4, !dbg !131
  %inc = add nsw i32 %2, 1, !dbg !131
  store i32 %inc, ptr %i, align 4, !dbg !131
  br label %for.cond, !dbg !132, !llvm.loop !133

for.end:                                          ; preds = %for.cond
  %call2 = call i32 (ptr, ...) @printf(ptr noundef @.str.4), !dbg !135
  %call3 = call i32 (ptr, ...) @__isoc99_scanf(ptr noundef @.str.3, ptr noundef %x), !dbg !136
  call void @llvm.dbg.declare(metadata ptr %pos, metadata !137, metadata !DIExpression()), !dbg !138
  %arraydecay4 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !139
  %3 = load i32, ptr %x, align 4, !dbg !140
  %call5 = call i32 @binary_search(ptr noundef %arraydecay4, i32 noundef 10, i32 noundef %3), !dbg !141
  store i32 %call5, ptr %pos, align 4, !dbg !138
  call void @llvm.dbg.declare(metadata ptr %i6, metadata !142, metadata !DIExpression()), !dbg !144
  store i32 0, ptr %i6, align 4, !dbg !144
  br label %for.cond7, !dbg !145

for.cond7:                                        ; preds = %for.inc13, %for.end
  %4 = load i32, ptr %i6, align 4, !dbg !146
  %5 = load i32, ptr %pos, align 4, !dbg !148
  %cmp8 = icmp slt i32 %4, %5, !dbg !149
  br i1 %cmp8, label %for.body9, label %for.end15, !dbg !150

for.body9:                                        ; preds = %for.cond7
  %6 = load i32, ptr %i6, align 4, !dbg !151
  %idxprom10 = sext i32 %6 to i64, !dbg !151
  %arrayidx11 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom10, !dbg !151
  %7 = load i32, ptr %arrayidx11, align 4, !dbg !151
  %8 = load i32, ptr %x, align 4, !dbg !151
  %cmp12 = icmp slt i32 %7, %8, !dbg !151
  br i1 %cmp12, label %for.inc13, label %if.else, !dbg !155

if.else:                                          ; preds = %for.body9
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.6, i32 noundef 58, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !151
  unreachable, !dbg !151

for.inc13:                                        ; preds = %for.body9
  %9 = load i32, ptr %i6, align 4, !dbg !156
  %inc14 = add nsw i32 %9, 1, !dbg !156
  store i32 %inc14, ptr %i6, align 4, !dbg !156
  br label %for.cond7, !dbg !157, !llvm.loop !158

for.end15:                                        ; preds = %for.cond7
  call void @llvm.dbg.declare(metadata ptr %i16, metadata !160, metadata !DIExpression()), !dbg !162
  %10 = load i32, ptr %pos, align 4, !dbg !163
  store i32 %10, ptr %i16, align 4, !dbg !162
  br label %for.cond17, !dbg !164

for.cond17:                                       ; preds = %for.inc26, %for.end15
  %11 = load i32, ptr %i16, align 4, !dbg !165
  %cmp18 = icmp slt i32 %11, 10, !dbg !167
  br i1 %cmp18, label %for.body19, label %for.end28, !dbg !168

for.body19:                                       ; preds = %for.cond17
  %12 = load i32, ptr %i16, align 4, !dbg !169
  %idxprom20 = sext i32 %12 to i64, !dbg !169
  %arrayidx21 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom20, !dbg !169
  %13 = load i32, ptr %arrayidx21, align 4, !dbg !169
  %14 = load i32, ptr %x, align 4, !dbg !169
  %cmp22 = icmp sge i32 %13, %14, !dbg !169
  br i1 %cmp22, label %for.inc26, label %if.else24, !dbg !173

if.else24:                                        ; preds = %for.body19
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.6, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !169
  unreachable, !dbg !169

for.inc26:                                        ; preds = %for.body19
  %15 = load i32, ptr %i16, align 4, !dbg !174
  %inc27 = add nsw i32 %15, 1, !dbg !174
  store i32 %inc27, ptr %i16, align 4, !dbg !174
  br label %for.cond17, !dbg !175, !llvm.loop !176

for.end28:                                        ; preds = %for.cond17
  %call29 = call i32 (ptr, ...) @printf(ptr noundef @.str.8), !dbg !178
  ret i32 0, !dbg !179
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

declare i32 @printf(ptr noundef, ...) #2

declare i32 @__isoc99_scanf(ptr noundef, ...) #2

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!50}
!llvm.module.flags = !{!52, !53, !54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 42, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "binary_search.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "bc39066233d9d8d57a562523b1a643e5")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 2)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 43, type: !3, isLocal: true, isDefinition: true)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(scope: null, file: !2, line: 44, type: !11, isLocal: true, isDefinition: true)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !12)
!12 = !{!13}
!13 = !DISubrange(count: 46)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 46, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 3)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 48, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 26)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 9)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 16)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 88, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!38 = !{!39}
!39 = !DISubrange(count: 11)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !2, line: 61, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 10)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !2, line: 64, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 41)
!50 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !51, splitDebugInlining: false, nameTableKind: None)
!51 = !{!0, !7, !9, !14, !19, !24, !29, !34, !40, !45}
!52 = !{i32 7, !"Dwarf Version", i32 5}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"uwtable", i32 2}
!58 = !{i32 7, !"frame-pointer", i32 2}
!59 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!60 = distinct !DISubprogram(name: "binary_search", scope: !2, file: !2, line: 17, type: !61, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !50, retainedNodes: !65)
!61 = !DISubroutineType(types: !62)
!62 = !{!63, !64, !63, !63}
!63 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!65 = !{}
!66 = !DILocalVariable(name: "arr", arg: 1, scope: !60, file: !2, line: 17, type: !64)
!67 = !DILocation(line: 17, column: 23, scope: !60)
!68 = !DILocalVariable(name: "size", arg: 2, scope: !60, file: !2, line: 17, type: !63)
!69 = !DILocation(line: 17, column: 34, scope: !60)
!70 = !DILocalVariable(name: "target", arg: 3, scope: !60, file: !2, line: 17, type: !63)
!71 = !DILocation(line: 17, column: 44, scope: !60)
!72 = !DILocalVariable(name: "left", scope: !60, file: !2, line: 21, type: !63)
!73 = !DILocation(line: 21, column: 9, scope: !60)
!74 = !DILocalVariable(name: "right", scope: !60, file: !2, line: 22, type: !63)
!75 = !DILocation(line: 22, column: 9, scope: !60)
!76 = !DILocation(line: 22, column: 17, scope: !60)
!77 = !DILocation(line: 23, column: 5, scope: !60)
!78 = !DILocation(line: 23, column: 12, scope: !60)
!79 = !DILocation(line: 23, column: 19, scope: !60)
!80 = !DILocation(line: 23, column: 17, scope: !60)
!81 = !DILocalVariable(name: "mid", scope: !82, file: !2, line: 24, type: !63)
!82 = distinct !DILexicalBlock(scope: !60, file: !2, line: 23, column: 26)
!83 = !DILocation(line: 24, column: 13, scope: !82)
!84 = !DILocation(line: 24, column: 20, scope: !82)
!85 = !DILocation(line: 24, column: 27, scope: !82)
!86 = !DILocation(line: 24, column: 25, scope: !82)
!87 = !DILocation(line: 24, column: 34, scope: !82)
!88 = !DILocation(line: 25, column: 13, scope: !89)
!89 = distinct !DILexicalBlock(scope: !82, file: !2, line: 25, column: 13)
!90 = !DILocation(line: 25, column: 22, scope: !89)
!91 = !DILocation(line: 25, column: 26, scope: !89)
!92 = !DILocation(line: 25, column: 20, scope: !89)
!93 = !DILocation(line: 25, column: 13, scope: !82)
!94 = !DILocation(line: 26, column: 21, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !2, line: 25, column: 32)
!96 = !DILocation(line: 26, column: 19, scope: !95)
!97 = !DILocation(line: 27, column: 9, scope: !95)
!98 = !DILocation(line: 28, column: 20, scope: !99)
!99 = distinct !DILexicalBlock(scope: !89, file: !2, line: 27, column: 16)
!100 = !DILocation(line: 28, column: 24, scope: !99)
!101 = !DILocation(line: 28, column: 18, scope: !99)
!102 = distinct !{!102, !77, !103, !104}
!103 = !DILocation(line: 30, column: 5, scope: !60)
!104 = !{!"llvm.loop.mustprogress"}
!105 = !DILocation(line: 31, column: 12, scope: !60)
!106 = !DILocation(line: 31, column: 5, scope: !60)
!107 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 39, type: !108, scopeLine: 39, spFlags: DISPFlagDefinition, unit: !50, retainedNodes: !65)
!108 = !DISubroutineType(types: !109)
!109 = !{!63}
!110 = !DILocalVariable(name: "a", scope: !107, file: !2, line: 40, type: !111)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !63, size: 320, elements: !43)
!112 = !DILocation(line: 40, column: 9, scope: !107)
!113 = !DILocalVariable(name: "x", scope: !107, file: !2, line: 41, type: !63)
!114 = !DILocation(line: 41, column: 9, scope: !107)
!115 = !DILocation(line: 42, column: 24, scope: !107)
!116 = !DILocation(line: 42, column: 5, scope: !107)
!117 = !DILocation(line: 43, column: 5, scope: !107)
!118 = !DILocation(line: 44, column: 5, scope: !107)
!119 = !DILocalVariable(name: "i", scope: !120, file: !2, line: 45, type: !63)
!120 = distinct !DILexicalBlock(scope: !107, file: !2, line: 45, column: 5)
!121 = !DILocation(line: 45, column: 14, scope: !120)
!122 = !DILocation(line: 45, column: 10, scope: !120)
!123 = !DILocation(line: 45, column: 21, scope: !124)
!124 = distinct !DILexicalBlock(scope: !120, file: !2, line: 45, column: 5)
!125 = !DILocation(line: 45, column: 23, scope: !124)
!126 = !DILocation(line: 45, column: 5, scope: !120)
!127 = !DILocation(line: 46, column: 24, scope: !128)
!128 = distinct !DILexicalBlock(scope: !124, file: !2, line: 45, column: 34)
!129 = !DILocation(line: 46, column: 22, scope: !128)
!130 = !DILocation(line: 46, column: 9, scope: !128)
!131 = !DILocation(line: 45, column: 30, scope: !124)
!132 = !DILocation(line: 45, column: 5, scope: !124)
!133 = distinct !{!133, !126, !134, !104}
!134 = !DILocation(line: 47, column: 5, scope: !120)
!135 = !DILocation(line: 48, column: 5, scope: !107)
!136 = !DILocation(line: 49, column: 5, scope: !107)
!137 = !DILocalVariable(name: "pos", scope: !107, file: !2, line: 51, type: !63)
!138 = !DILocation(line: 51, column: 9, scope: !107)
!139 = !DILocation(line: 51, column: 29, scope: !107)
!140 = !DILocation(line: 51, column: 36, scope: !107)
!141 = !DILocation(line: 51, column: 15, scope: !107)
!142 = !DILocalVariable(name: "i", scope: !143, file: !2, line: 57, type: !63)
!143 = distinct !DILexicalBlock(scope: !107, file: !2, line: 57, column: 5)
!144 = !DILocation(line: 57, column: 14, scope: !143)
!145 = !DILocation(line: 57, column: 10, scope: !143)
!146 = !DILocation(line: 57, column: 21, scope: !147)
!147 = distinct !DILexicalBlock(scope: !143, file: !2, line: 57, column: 5)
!148 = !DILocation(line: 57, column: 25, scope: !147)
!149 = !DILocation(line: 57, column: 23, scope: !147)
!150 = !DILocation(line: 57, column: 5, scope: !143)
!151 = !DILocation(line: 58, column: 9, scope: !152)
!152 = distinct !DILexicalBlock(scope: !153, file: !2, line: 58, column: 9)
!153 = distinct !DILexicalBlock(scope: !154, file: !2, line: 58, column: 9)
!154 = distinct !DILexicalBlock(scope: !147, file: !2, line: 57, column: 35)
!155 = !DILocation(line: 58, column: 9, scope: !153)
!156 = !DILocation(line: 57, column: 31, scope: !147)
!157 = !DILocation(line: 57, column: 5, scope: !147)
!158 = distinct !{!158, !150, !159, !104}
!159 = !DILocation(line: 59, column: 5, scope: !143)
!160 = !DILocalVariable(name: "i", scope: !161, file: !2, line: 60, type: !63)
!161 = distinct !DILexicalBlock(scope: !107, file: !2, line: 60, column: 5)
!162 = !DILocation(line: 60, column: 14, scope: !161)
!163 = !DILocation(line: 60, column: 18, scope: !161)
!164 = !DILocation(line: 60, column: 10, scope: !161)
!165 = !DILocation(line: 60, column: 23, scope: !166)
!166 = distinct !DILexicalBlock(scope: !161, file: !2, line: 60, column: 5)
!167 = !DILocation(line: 60, column: 25, scope: !166)
!168 = !DILocation(line: 60, column: 5, scope: !161)
!169 = !DILocation(line: 61, column: 9, scope: !170)
!170 = distinct !DILexicalBlock(scope: !171, file: !2, line: 61, column: 9)
!171 = distinct !DILexicalBlock(scope: !172, file: !2, line: 61, column: 9)
!172 = distinct !DILexicalBlock(scope: !166, file: !2, line: 60, column: 36)
!173 = !DILocation(line: 61, column: 9, scope: !171)
!174 = !DILocation(line: 60, column: 32, scope: !166)
!175 = !DILocation(line: 60, column: 5, scope: !166)
!176 = distinct !{!176, !168, !177, !104}
!177 = !DILocation(line: 62, column: 5, scope: !161)
!178 = !DILocation(line: 64, column: 5, scope: !107)
!179 = !DILocation(line: 65, column: 5, scope: !107)
