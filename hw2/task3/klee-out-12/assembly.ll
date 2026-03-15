; ModuleID = 'binary_search.bc'
source_filename = "binary_search.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [46 x i8] c"Please input an sorted array of 10 integers: \00", align 1, !dbg !9
@.str.3 = private unnamed_addr constant [10 x i8] c"a[i] <= x\00", align 1, !dbg !14
@.str.4 = private unnamed_addr constant [16 x i8] c"binary_search.c\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !24
@.str.5 = private unnamed_addr constant [10 x i8] c"a[i] >= x\00", align 1, !dbg !30
@.str.6 = private unnamed_addr constant [41 x i8] c"The algorithm passed correctness check.\0A\00", align 1, !dbg !32

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @binary_search(ptr noundef %arr, i32 noundef %size, i32 noundef %target) #0 !dbg !47 {
entry:
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !55, metadata !DIExpression()), !dbg !56
  store i32 %target, ptr %target.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %target.addr, metadata !57, metadata !DIExpression()), !dbg !58
  call void @llvm.dbg.declare(metadata ptr %left, metadata !59, metadata !DIExpression()), !dbg !60
  store i32 0, ptr %left, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata ptr %right, metadata !61, metadata !DIExpression()), !dbg !62
  %0 = load i32, ptr %size.addr, align 4, !dbg !63
  store i32 %0, ptr %right, align 4, !dbg !62
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %if.end, %entry
  %1 = load i32, ptr %left, align 4, !dbg !65
  %2 = load i32, ptr %right, align 4, !dbg !66
  %cmp = icmp slt i32 %1, %2, !dbg !67
  br i1 %cmp, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata ptr %mid, metadata !68, metadata !DIExpression()), !dbg !70
  %3 = load i32, ptr %left, align 4, !dbg !71
  %4 = load i32, ptr %right, align 4, !dbg !72
  %add = add nsw i32 %3, %4, !dbg !73
  %div = sdiv i32 %add, 2, !dbg !74
  store i32 %div, ptr %mid, align 4, !dbg !70
  %5 = load i32, ptr %target.addr, align 4, !dbg !75
  %6 = load ptr, ptr %arr.addr, align 8, !dbg !77
  %7 = load i32, ptr %mid, align 4, !dbg !78
  %idxprom = sext i32 %7 to i64, !dbg !77
  %arrayidx = getelementptr inbounds i32, ptr %6, i64 %idxprom, !dbg !77
  %8 = load i32, ptr %arrayidx, align 4, !dbg !77
  %cmp1 = icmp sle i32 %5, %8, !dbg !79
  br i1 %cmp1, label %if.then, label %if.else, !dbg !80

if.then:                                          ; preds = %while.body
  %9 = load i32, ptr %mid, align 4, !dbg !81
  store i32 %9, ptr %right, align 4, !dbg !83
  br label %if.end, !dbg !84

if.else:                                          ; preds = %while.body
  %10 = load i32, ptr %mid, align 4, !dbg !85
  %add2 = add nsw i32 %10, 1, !dbg !87
  store i32 %add2, ptr %left, align 4, !dbg !88
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !64, !llvm.loop !89

while.end:                                        ; preds = %while.cond
  %11 = load i32, ptr %left, align 4, !dbg !92
  ret i32 %11, !dbg !93
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_sorted(ptr noundef %arr, i32 noundef %size) #0 !dbg !94 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !99, metadata !DIExpression()), !dbg !100
  call void @llvm.dbg.declare(metadata ptr %i, metadata !101, metadata !DIExpression()), !dbg !103
  store i32 0, ptr %i, align 4, !dbg !103
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4, !dbg !105
  %1 = load i32, ptr %size.addr, align 4, !dbg !107
  %sub = sub nsw i32 %1, 1, !dbg !108
  %cmp = icmp slt i32 %0, %sub, !dbg !109
  br i1 %cmp, label %for.body, label %for.end, !dbg !110

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %arr.addr, align 8, !dbg !111
  %3 = load i32, ptr %i, align 4, !dbg !114
  %idxprom = sext i32 %3 to i64, !dbg !111
  %arrayidx = getelementptr inbounds i32, ptr %2, i64 %idxprom, !dbg !111
  %4 = load i32, ptr %arrayidx, align 4, !dbg !111
  %5 = load ptr, ptr %arr.addr, align 8, !dbg !115
  %6 = load i32, ptr %i, align 4, !dbg !116
  %add = add nsw i32 %6, 1, !dbg !117
  %idxprom1 = sext i32 %add to i64, !dbg !115
  %arrayidx2 = getelementptr inbounds i32, ptr %5, i64 %idxprom1, !dbg !115
  %7 = load i32, ptr %arrayidx2, align 4, !dbg !115
  %cmp3 = icmp sgt i32 %4, %7, !dbg !118
  br i1 %cmp3, label %if.then, label %for.inc, !dbg !119

if.then:                                          ; preds = %for.body
  store i32 0, ptr %retval, align 4, !dbg !120
  br label %return, !dbg !120

for.inc:                                          ; preds = %for.body
  %8 = load i32, ptr %i, align 4, !dbg !121
  %inc = add nsw i32 %8, 1, !dbg !121
  store i32 %inc, ptr %i, align 4, !dbg !121
  br label %for.cond, !dbg !122, !llvm.loop !123

for.end:                                          ; preds = %for.cond
  store i32 1, ptr %retval, align 4, !dbg !125
  br label %return, !dbg !125

return:                                           ; preds = %for.end, %if.then
  %9 = load i32, ptr %retval, align 4, !dbg !126
  ret i32 %9, !dbg !126
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !127 {
entry:
  %retval = alloca i32, align 4
  %a = alloca [10 x i32], align 16
  %x = alloca i32, align 4
  %pos = alloca i32, align 4
  %i = alloca i32, align 4
  %i8 = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @llvm.dbg.declare(metadata ptr %a, metadata !130, metadata !DIExpression()), !dbg !132
  call void @llvm.dbg.declare(metadata ptr %x, metadata !133, metadata !DIExpression()), !dbg !134
  %arraydecay = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !135
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 40, ptr noundef @.str), !dbg !136
  call void @klee_make_symbolic(ptr noundef %x, i64 noundef 4, ptr noundef @.str.1), !dbg !137
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2), !dbg !138
  %arraydecay1 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !139
  %call2 = call i32 @is_sorted(ptr noundef %arraydecay1, i32 noundef 10), !dbg !140
  %conv = sext i32 %call2 to i64, !dbg !140
  call void @klee_assume(i64 noundef %conv), !dbg !141
  call void @llvm.dbg.declare(metadata ptr %pos, metadata !142, metadata !DIExpression()), !dbg !143
  %arraydecay3 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !144
  %0 = load i32, ptr %x, align 4, !dbg !145
  %call4 = call i32 @binary_search(ptr noundef %arraydecay3, i32 noundef 10, i32 noundef %0), !dbg !146
  store i32 %call4, ptr %pos, align 4, !dbg !143
  call void @llvm.dbg.declare(metadata ptr %i, metadata !147, metadata !DIExpression()), !dbg !149
  store i32 0, ptr %i, align 4, !dbg !149
  br label %for.cond, !dbg !150

for.cond:                                         ; preds = %for.inc, %entry
  %1 = load i32, ptr %i, align 4, !dbg !151
  %2 = load i32, ptr %pos, align 4, !dbg !153
  %cmp = icmp slt i32 %1, %2, !dbg !154
  br i1 %cmp, label %for.body, label %for.end, !dbg !155

for.body:                                         ; preds = %for.cond
  %3 = load i32, ptr %i, align 4, !dbg !156
  %idxprom = sext i32 %3 to i64, !dbg !156
  %arrayidx = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom, !dbg !156
  %4 = load i32, ptr %arrayidx, align 4, !dbg !156
  %5 = load i32, ptr %x, align 4, !dbg !156
  %cmp6 = icmp sle i32 %4, %5, !dbg !156
  br i1 %cmp6, label %for.inc, label %if.else, !dbg !160

if.else:                                          ; preds = %for.body
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.4, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !156
  unreachable, !dbg !156

for.inc:                                          ; preds = %for.body
  %6 = load i32, ptr %i, align 4, !dbg !161
  %inc = add nsw i32 %6, 1, !dbg !161
  store i32 %inc, ptr %i, align 4, !dbg !161
  br label %for.cond, !dbg !162, !llvm.loop !163

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata ptr %i8, metadata !165, metadata !DIExpression()), !dbg !167
  %7 = load i32, ptr %pos, align 4, !dbg !168
  store i32 %7, ptr %i8, align 4, !dbg !167
  br label %for.cond9, !dbg !169

for.cond9:                                        ; preds = %for.inc20, %for.end
  %8 = load i32, ptr %i8, align 4, !dbg !170
  %cmp10 = icmp slt i32 %8, 10, !dbg !172
  br i1 %cmp10, label %for.body12, label %for.end22, !dbg !173

for.body12:                                       ; preds = %for.cond9
  %9 = load i32, ptr %i8, align 4, !dbg !174
  %idxprom13 = sext i32 %9 to i64, !dbg !174
  %arrayidx14 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom13, !dbg !174
  %10 = load i32, ptr %arrayidx14, align 4, !dbg !174
  %11 = load i32, ptr %x, align 4, !dbg !174
  %cmp15 = icmp sge i32 %10, %11, !dbg !174
  br i1 %cmp15, label %for.inc20, label %if.else18, !dbg !178

if.else18:                                        ; preds = %for.body12
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.4, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !174
  unreachable, !dbg !174

for.inc20:                                        ; preds = %for.body12
  %12 = load i32, ptr %i8, align 4, !dbg !179
  %inc21 = add nsw i32 %12, 1, !dbg !179
  store i32 %inc21, ptr %i8, align 4, !dbg !179
  br label %for.cond9, !dbg !180, !llvm.loop !181

for.end22:                                        ; preds = %for.cond9
  %call23 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !183
  ret i32 0, !dbg !184
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

declare i32 @printf(ptr noundef, ...) #2

declare void @klee_assume(i64 noundef) #2

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!37}
!llvm.module.flags = !{!39, !40, !41, !42, !43, !44, !45}
!llvm.ident = !{!46}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 46, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "binary_search.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "f82fe3c7b4ffdfed8901a77be6c1a098")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 2)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 47, type: !3, isLocal: true, isDefinition: true)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(scope: null, file: !2, line: 48, type: !11, isLocal: true, isDefinition: true)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !12)
!12 = !{!13}
!13 = !DISubrange(count: 46)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 10)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 16)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 88, elements: !28)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!28 = !{!29}
!29 = !DISubrange(count: 11)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !16, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 41)
!37 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !38, splitDebugInlining: false, nameTableKind: None)
!38 = !{!0, !7, !9, !14, !19, !24, !30, !32}
!39 = !{i32 7, !"Dwarf Version", i32 5}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 4}
!42 = !{i32 8, !"PIC Level", i32 2}
!43 = !{i32 7, !"PIE Level", i32 2}
!44 = !{i32 7, !"uwtable", i32 2}
!45 = !{i32 7, !"frame-pointer", i32 2}
!46 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!47 = distinct !DISubprogram(name: "binary_search", scope: !2, file: !2, line: 17, type: !48, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !52)
!48 = !DISubroutineType(types: !49)
!49 = !{!50, !51, !50, !50}
!50 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!52 = !{}
!53 = !DILocalVariable(name: "arr", arg: 1, scope: !47, file: !2, line: 17, type: !51)
!54 = !DILocation(line: 17, column: 23, scope: !47)
!55 = !DILocalVariable(name: "size", arg: 2, scope: !47, file: !2, line: 17, type: !50)
!56 = !DILocation(line: 17, column: 34, scope: !47)
!57 = !DILocalVariable(name: "target", arg: 3, scope: !47, file: !2, line: 17, type: !50)
!58 = !DILocation(line: 17, column: 44, scope: !47)
!59 = !DILocalVariable(name: "left", scope: !47, file: !2, line: 21, type: !50)
!60 = !DILocation(line: 21, column: 9, scope: !47)
!61 = !DILocalVariable(name: "right", scope: !47, file: !2, line: 22, type: !50)
!62 = !DILocation(line: 22, column: 9, scope: !47)
!63 = !DILocation(line: 22, column: 17, scope: !47)
!64 = !DILocation(line: 23, column: 5, scope: !47)
!65 = !DILocation(line: 23, column: 12, scope: !47)
!66 = !DILocation(line: 23, column: 19, scope: !47)
!67 = !DILocation(line: 23, column: 17, scope: !47)
!68 = !DILocalVariable(name: "mid", scope: !69, file: !2, line: 24, type: !50)
!69 = distinct !DILexicalBlock(scope: !47, file: !2, line: 23, column: 26)
!70 = !DILocation(line: 24, column: 13, scope: !69)
!71 = !DILocation(line: 24, column: 20, scope: !69)
!72 = !DILocation(line: 24, column: 27, scope: !69)
!73 = !DILocation(line: 24, column: 25, scope: !69)
!74 = !DILocation(line: 24, column: 34, scope: !69)
!75 = !DILocation(line: 25, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !69, file: !2, line: 25, column: 13)
!77 = !DILocation(line: 25, column: 23, scope: !76)
!78 = !DILocation(line: 25, column: 27, scope: !76)
!79 = !DILocation(line: 25, column: 20, scope: !76)
!80 = !DILocation(line: 25, column: 13, scope: !69)
!81 = !DILocation(line: 26, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !76, file: !2, line: 25, column: 33)
!83 = !DILocation(line: 26, column: 19, scope: !82)
!84 = !DILocation(line: 27, column: 9, scope: !82)
!85 = !DILocation(line: 28, column: 20, scope: !86)
!86 = distinct !DILexicalBlock(scope: !76, file: !2, line: 27, column: 16)
!87 = !DILocation(line: 28, column: 24, scope: !86)
!88 = !DILocation(line: 28, column: 18, scope: !86)
!89 = distinct !{!89, !64, !90, !91}
!90 = !DILocation(line: 30, column: 5, scope: !47)
!91 = !{!"llvm.loop.mustprogress"}
!92 = !DILocation(line: 31, column: 12, scope: !47)
!93 = !DILocation(line: 31, column: 5, scope: !47)
!94 = distinct !DISubprogram(name: "is_sorted", scope: !2, file: !2, line: 35, type: !95, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !52)
!95 = !DISubroutineType(types: !96)
!96 = !{!50, !51, !50}
!97 = !DILocalVariable(name: "arr", arg: 1, scope: !94, file: !2, line: 35, type: !51)
!98 = !DILocation(line: 35, column: 19, scope: !94)
!99 = !DILocalVariable(name: "size", arg: 2, scope: !94, file: !2, line: 35, type: !50)
!100 = !DILocation(line: 35, column: 30, scope: !94)
!101 = !DILocalVariable(name: "i", scope: !102, file: !2, line: 36, type: !50)
!102 = distinct !DILexicalBlock(scope: !94, file: !2, line: 36, column: 5)
!103 = !DILocation(line: 36, column: 13, scope: !102)
!104 = !DILocation(line: 36, column: 9, scope: !102)
!105 = !DILocation(line: 36, column: 20, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !2, line: 36, column: 5)
!107 = !DILocation(line: 36, column: 24, scope: !106)
!108 = !DILocation(line: 36, column: 28, scope: !106)
!109 = !DILocation(line: 36, column: 22, scope: !106)
!110 = !DILocation(line: 36, column: 5, scope: !102)
!111 = !DILocation(line: 37, column: 13, scope: !112)
!112 = distinct !DILexicalBlock(scope: !113, file: !2, line: 37, column: 13)
!113 = distinct !DILexicalBlock(scope: !106, file: !2, line: 36, column: 38)
!114 = !DILocation(line: 37, column: 17, scope: !112)
!115 = !DILocation(line: 37, column: 22, scope: !112)
!116 = !DILocation(line: 37, column: 26, scope: !112)
!117 = !DILocation(line: 37, column: 27, scope: !112)
!118 = !DILocation(line: 37, column: 20, scope: !112)
!119 = !DILocation(line: 37, column: 13, scope: !113)
!120 = !DILocation(line: 37, column: 32, scope: !112)
!121 = !DILocation(line: 36, column: 34, scope: !106)
!122 = !DILocation(line: 36, column: 5, scope: !106)
!123 = distinct !{!123, !110, !124, !91}
!124 = !DILocation(line: 38, column: 5, scope: !102)
!125 = !DILocation(line: 39, column: 5, scope: !94)
!126 = !DILocation(line: 40, column: 1, scope: !94)
!127 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 43, type: !128, scopeLine: 43, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !52)
!128 = !DISubroutineType(types: !129)
!129 = !{!50}
!130 = !DILocalVariable(name: "a", scope: !127, file: !2, line: 44, type: !131)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 320, elements: !17)
!132 = !DILocation(line: 44, column: 9, scope: !127)
!133 = !DILocalVariable(name: "x", scope: !127, file: !2, line: 45, type: !50)
!134 = !DILocation(line: 45, column: 9, scope: !127)
!135 = !DILocation(line: 46, column: 24, scope: !127)
!136 = !DILocation(line: 46, column: 5, scope: !127)
!137 = !DILocation(line: 47, column: 5, scope: !127)
!138 = !DILocation(line: 48, column: 5, scope: !127)
!139 = !DILocation(line: 55, column: 27, scope: !127)
!140 = !DILocation(line: 55, column: 17, scope: !127)
!141 = !DILocation(line: 55, column: 5, scope: !127)
!142 = !DILocalVariable(name: "pos", scope: !127, file: !2, line: 56, type: !50)
!143 = !DILocation(line: 56, column: 9, scope: !127)
!144 = !DILocation(line: 56, column: 29, scope: !127)
!145 = !DILocation(line: 56, column: 36, scope: !127)
!146 = !DILocation(line: 56, column: 15, scope: !127)
!147 = !DILocalVariable(name: "i", scope: !148, file: !2, line: 62, type: !50)
!148 = distinct !DILexicalBlock(scope: !127, file: !2, line: 62, column: 5)
!149 = !DILocation(line: 62, column: 14, scope: !148)
!150 = !DILocation(line: 62, column: 10, scope: !148)
!151 = !DILocation(line: 62, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !148, file: !2, line: 62, column: 5)
!153 = !DILocation(line: 62, column: 25, scope: !152)
!154 = !DILocation(line: 62, column: 23, scope: !152)
!155 = !DILocation(line: 62, column: 5, scope: !148)
!156 = !DILocation(line: 63, column: 9, scope: !157)
!157 = distinct !DILexicalBlock(scope: !158, file: !2, line: 63, column: 9)
!158 = distinct !DILexicalBlock(scope: !159, file: !2, line: 63, column: 9)
!159 = distinct !DILexicalBlock(scope: !152, file: !2, line: 62, column: 35)
!160 = !DILocation(line: 63, column: 9, scope: !158)
!161 = !DILocation(line: 62, column: 31, scope: !152)
!162 = !DILocation(line: 62, column: 5, scope: !152)
!163 = distinct !{!163, !155, !164, !91}
!164 = !DILocation(line: 64, column: 5, scope: !148)
!165 = !DILocalVariable(name: "i", scope: !166, file: !2, line: 65, type: !50)
!166 = distinct !DILexicalBlock(scope: !127, file: !2, line: 65, column: 5)
!167 = !DILocation(line: 65, column: 14, scope: !166)
!168 = !DILocation(line: 65, column: 18, scope: !166)
!169 = !DILocation(line: 65, column: 10, scope: !166)
!170 = !DILocation(line: 65, column: 23, scope: !171)
!171 = distinct !DILexicalBlock(scope: !166, file: !2, line: 65, column: 5)
!172 = !DILocation(line: 65, column: 25, scope: !171)
!173 = !DILocation(line: 65, column: 5, scope: !166)
!174 = !DILocation(line: 66, column: 9, scope: !175)
!175 = distinct !DILexicalBlock(scope: !176, file: !2, line: 66, column: 9)
!176 = distinct !DILexicalBlock(scope: !177, file: !2, line: 66, column: 9)
!177 = distinct !DILexicalBlock(scope: !171, file: !2, line: 65, column: 36)
!178 = !DILocation(line: 66, column: 9, scope: !176)
!179 = !DILocation(line: 65, column: 32, scope: !171)
!180 = !DILocation(line: 65, column: 5, scope: !171)
!181 = distinct !{!181, !173, !182, !91}
!182 = !DILocation(line: 67, column: 5, scope: !166)
!183 = !DILocation(line: 69, column: 5, scope: !127)
!184 = !DILocation(line: 70, column: 5, scope: !127)
