; ModuleID = 'binary_search.bc'
source_filename = "binary_search.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [46 x i8] c"Please input an sorted array of 10 integers: \00", align 1, !dbg !9
@.str.3 = private unnamed_addr constant [9 x i8] c"a[i] < x\00", align 1, !dbg !14
@.str.4 = private unnamed_addr constant [16 x i8] c"binary_search.c\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !24
@.str.5 = private unnamed_addr constant [10 x i8] c"a[i] >= x\00", align 1, !dbg !30
@.str.6 = private unnamed_addr constant [41 x i8] c"The algorithm passed correctness check.\0A\00", align 1, !dbg !35

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @binary_search(ptr noundef %arr, i32 noundef %size, i32 noundef %target) #0 !dbg !50 {
entry:
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !58, metadata !DIExpression()), !dbg !59
  store i32 %target, ptr %target.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %target.addr, metadata !60, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.declare(metadata ptr %left, metadata !62, metadata !DIExpression()), !dbg !63
  store i32 0, ptr %left, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata ptr %right, metadata !64, metadata !DIExpression()), !dbg !65
  %0 = load i32, ptr %size.addr, align 4, !dbg !66
  store i32 %0, ptr %right, align 4, !dbg !65
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %if.end, %entry
  %1 = load i32, ptr %left, align 4, !dbg !68
  %2 = load i32, ptr %right, align 4, !dbg !69
  %cmp = icmp slt i32 %1, %2, !dbg !70
  br i1 %cmp, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata ptr %mid, metadata !71, metadata !DIExpression()), !dbg !73
  %3 = load i32, ptr %left, align 4, !dbg !74
  %4 = load i32, ptr %right, align 4, !dbg !75
  %add = add nsw i32 %3, %4, !dbg !76
  %div = sdiv i32 %add, 2, !dbg !77
  store i32 %div, ptr %mid, align 4, !dbg !73
  %5 = load i32, ptr %target.addr, align 4, !dbg !78
  %6 = load ptr, ptr %arr.addr, align 8, !dbg !80
  %7 = load i32, ptr %mid, align 4, !dbg !81
  %idxprom = sext i32 %7 to i64, !dbg !80
  %arrayidx = getelementptr inbounds i32, ptr %6, i64 %idxprom, !dbg !80
  %8 = load i32, ptr %arrayidx, align 4, !dbg !80
  %cmp1 = icmp slt i32 %5, %8, !dbg !82
  br i1 %cmp1, label %if.then, label %if.else, !dbg !83

if.then:                                          ; preds = %while.body
  %9 = load i32, ptr %mid, align 4, !dbg !84
  store i32 %9, ptr %right, align 4, !dbg !86
  br label %if.end, !dbg !87

if.else:                                          ; preds = %while.body
  %10 = load i32, ptr %mid, align 4, !dbg !88
  %add2 = add nsw i32 %10, 1, !dbg !90
  store i32 %add2, ptr %left, align 4, !dbg !91
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !67, !llvm.loop !92

while.end:                                        ; preds = %while.cond
  %11 = load i32, ptr %left, align 4, !dbg !95
  ret i32 %11, !dbg !96
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !97 {
entry:
  %retval = alloca i32, align 4
  %a = alloca [10 x i32], align 16
  %x = alloca i32, align 4
  %pos = alloca i32, align 4
  %i = alloca i32, align 4
  %i4 = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @llvm.dbg.declare(metadata ptr %a, metadata !100, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.declare(metadata ptr %x, metadata !103, metadata !DIExpression()), !dbg !104
  %arraydecay = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !105
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 40, ptr noundef @.str), !dbg !106
  call void @klee_make_symbolic(ptr noundef %x, i64 noundef 4, ptr noundef @.str.1), !dbg !107
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2), !dbg !108
  call void @llvm.dbg.declare(metadata ptr %pos, metadata !109, metadata !DIExpression()), !dbg !110
  %arraydecay1 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !111
  %0 = load i32, ptr %x, align 4, !dbg !112
  %call2 = call i32 @binary_search(ptr noundef %arraydecay1, i32 noundef 10, i32 noundef %0), !dbg !113
  store i32 %call2, ptr %pos, align 4, !dbg !110
  call void @llvm.dbg.declare(metadata ptr %i, metadata !114, metadata !DIExpression()), !dbg !116
  store i32 0, ptr %i, align 4, !dbg !116
  br label %for.cond, !dbg !117

for.cond:                                         ; preds = %for.inc, %entry
  %1 = load i32, ptr %i, align 4, !dbg !118
  %2 = load i32, ptr %pos, align 4, !dbg !120
  %cmp = icmp slt i32 %1, %2, !dbg !121
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %3 = load i32, ptr %i, align 4, !dbg !123
  %idxprom = sext i32 %3 to i64, !dbg !123
  %arrayidx = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom, !dbg !123
  %4 = load i32, ptr %arrayidx, align 4, !dbg !123
  %5 = load i32, ptr %x, align 4, !dbg !123
  %cmp3 = icmp slt i32 %4, %5, !dbg !123
  br i1 %cmp3, label %for.inc, label %if.else, !dbg !127

if.else:                                          ; preds = %for.body
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.4, i32 noundef 58, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !123
  unreachable, !dbg !123

for.inc:                                          ; preds = %for.body
  %6 = load i32, ptr %i, align 4, !dbg !128
  %inc = add nsw i32 %6, 1, !dbg !128
  store i32 %inc, ptr %i, align 4, !dbg !128
  br label %for.cond, !dbg !129, !llvm.loop !130

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata ptr %i4, metadata !132, metadata !DIExpression()), !dbg !134
  %7 = load i32, ptr %pos, align 4, !dbg !135
  store i32 %7, ptr %i4, align 4, !dbg !134
  br label %for.cond5, !dbg !136

for.cond5:                                        ; preds = %for.inc14, %for.end
  %8 = load i32, ptr %i4, align 4, !dbg !137
  %cmp6 = icmp slt i32 %8, 10, !dbg !139
  br i1 %cmp6, label %for.body7, label %for.end16, !dbg !140

for.body7:                                        ; preds = %for.cond5
  %9 = load i32, ptr %i4, align 4, !dbg !141
  %idxprom8 = sext i32 %9 to i64, !dbg !141
  %arrayidx9 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom8, !dbg !141
  %10 = load i32, ptr %arrayidx9, align 4, !dbg !141
  %11 = load i32, ptr %x, align 4, !dbg !141
  %cmp10 = icmp sge i32 %10, %11, !dbg !141
  br i1 %cmp10, label %for.inc14, label %if.else12, !dbg !145

if.else12:                                        ; preds = %for.body7
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.4, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !141
  unreachable, !dbg !141

for.inc14:                                        ; preds = %for.body7
  %12 = load i32, ptr %i4, align 4, !dbg !146
  %inc15 = add nsw i32 %12, 1, !dbg !146
  store i32 %inc15, ptr %i4, align 4, !dbg !146
  br label %for.cond5, !dbg !147, !llvm.loop !148

for.end16:                                        ; preds = %for.cond5
  %call17 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !150
  ret i32 0, !dbg !151
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!40}
!llvm.module.flags = !{!42, !43, !44, !45, !46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 42, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "binary_search.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "ab39ac1e5e9538d2c03c7eb029aa8d20")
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
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 9)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 16)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 58, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 88, elements: !28)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!28 = !{!29}
!29 = !DISubrange(count: 11)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !2, line: 61, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 10)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !2, line: 64, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 41)
!40 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !41, splitDebugInlining: false, nameTableKind: None)
!41 = !{!0, !7, !9, !14, !19, !24, !30, !35}
!42 = !{i32 7, !"Dwarf Version", i32 5}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{i32 8, !"PIC Level", i32 2}
!46 = !{i32 7, !"PIE Level", i32 2}
!47 = !{i32 7, !"uwtable", i32 2}
!48 = !{i32 7, !"frame-pointer", i32 2}
!49 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!50 = distinct !DISubprogram(name: "binary_search", scope: !2, file: !2, line: 17, type: !51, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !40, retainedNodes: !55)
!51 = !DISubroutineType(types: !52)
!52 = !{!53, !54, !53, !53}
!53 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!55 = !{}
!56 = !DILocalVariable(name: "arr", arg: 1, scope: !50, file: !2, line: 17, type: !54)
!57 = !DILocation(line: 17, column: 23, scope: !50)
!58 = !DILocalVariable(name: "size", arg: 2, scope: !50, file: !2, line: 17, type: !53)
!59 = !DILocation(line: 17, column: 34, scope: !50)
!60 = !DILocalVariable(name: "target", arg: 3, scope: !50, file: !2, line: 17, type: !53)
!61 = !DILocation(line: 17, column: 44, scope: !50)
!62 = !DILocalVariable(name: "left", scope: !50, file: !2, line: 21, type: !53)
!63 = !DILocation(line: 21, column: 9, scope: !50)
!64 = !DILocalVariable(name: "right", scope: !50, file: !2, line: 22, type: !53)
!65 = !DILocation(line: 22, column: 9, scope: !50)
!66 = !DILocation(line: 22, column: 17, scope: !50)
!67 = !DILocation(line: 23, column: 5, scope: !50)
!68 = !DILocation(line: 23, column: 12, scope: !50)
!69 = !DILocation(line: 23, column: 19, scope: !50)
!70 = !DILocation(line: 23, column: 17, scope: !50)
!71 = !DILocalVariable(name: "mid", scope: !72, file: !2, line: 24, type: !53)
!72 = distinct !DILexicalBlock(scope: !50, file: !2, line: 23, column: 26)
!73 = !DILocation(line: 24, column: 13, scope: !72)
!74 = !DILocation(line: 24, column: 20, scope: !72)
!75 = !DILocation(line: 24, column: 27, scope: !72)
!76 = !DILocation(line: 24, column: 25, scope: !72)
!77 = !DILocation(line: 24, column: 34, scope: !72)
!78 = !DILocation(line: 25, column: 13, scope: !79)
!79 = distinct !DILexicalBlock(scope: !72, file: !2, line: 25, column: 13)
!80 = !DILocation(line: 25, column: 22, scope: !79)
!81 = !DILocation(line: 25, column: 26, scope: !79)
!82 = !DILocation(line: 25, column: 20, scope: !79)
!83 = !DILocation(line: 25, column: 13, scope: !72)
!84 = !DILocation(line: 26, column: 21, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !2, line: 25, column: 32)
!86 = !DILocation(line: 26, column: 19, scope: !85)
!87 = !DILocation(line: 27, column: 9, scope: !85)
!88 = !DILocation(line: 28, column: 20, scope: !89)
!89 = distinct !DILexicalBlock(scope: !79, file: !2, line: 27, column: 16)
!90 = !DILocation(line: 28, column: 24, scope: !89)
!91 = !DILocation(line: 28, column: 18, scope: !89)
!92 = distinct !{!92, !67, !93, !94}
!93 = !DILocation(line: 30, column: 5, scope: !50)
!94 = !{!"llvm.loop.mustprogress"}
!95 = !DILocation(line: 31, column: 12, scope: !50)
!96 = !DILocation(line: 31, column: 5, scope: !50)
!97 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 39, type: !98, scopeLine: 39, spFlags: DISPFlagDefinition, unit: !40, retainedNodes: !55)
!98 = !DISubroutineType(types: !99)
!99 = !{!53}
!100 = !DILocalVariable(name: "a", scope: !97, file: !2, line: 40, type: !101)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 320, elements: !33)
!102 = !DILocation(line: 40, column: 9, scope: !97)
!103 = !DILocalVariable(name: "x", scope: !97, file: !2, line: 41, type: !53)
!104 = !DILocation(line: 41, column: 9, scope: !97)
!105 = !DILocation(line: 42, column: 24, scope: !97)
!106 = !DILocation(line: 42, column: 5, scope: !97)
!107 = !DILocation(line: 43, column: 5, scope: !97)
!108 = !DILocation(line: 44, column: 5, scope: !97)
!109 = !DILocalVariable(name: "pos", scope: !97, file: !2, line: 51, type: !53)
!110 = !DILocation(line: 51, column: 9, scope: !97)
!111 = !DILocation(line: 51, column: 29, scope: !97)
!112 = !DILocation(line: 51, column: 36, scope: !97)
!113 = !DILocation(line: 51, column: 15, scope: !97)
!114 = !DILocalVariable(name: "i", scope: !115, file: !2, line: 57, type: !53)
!115 = distinct !DILexicalBlock(scope: !97, file: !2, line: 57, column: 5)
!116 = !DILocation(line: 57, column: 14, scope: !115)
!117 = !DILocation(line: 57, column: 10, scope: !115)
!118 = !DILocation(line: 57, column: 21, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !2, line: 57, column: 5)
!120 = !DILocation(line: 57, column: 25, scope: !119)
!121 = !DILocation(line: 57, column: 23, scope: !119)
!122 = !DILocation(line: 57, column: 5, scope: !115)
!123 = !DILocation(line: 58, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !2, line: 58, column: 9)
!125 = distinct !DILexicalBlock(scope: !126, file: !2, line: 58, column: 9)
!126 = distinct !DILexicalBlock(scope: !119, file: !2, line: 57, column: 35)
!127 = !DILocation(line: 58, column: 9, scope: !125)
!128 = !DILocation(line: 57, column: 31, scope: !119)
!129 = !DILocation(line: 57, column: 5, scope: !119)
!130 = distinct !{!130, !122, !131, !94}
!131 = !DILocation(line: 59, column: 5, scope: !115)
!132 = !DILocalVariable(name: "i", scope: !133, file: !2, line: 60, type: !53)
!133 = distinct !DILexicalBlock(scope: !97, file: !2, line: 60, column: 5)
!134 = !DILocation(line: 60, column: 14, scope: !133)
!135 = !DILocation(line: 60, column: 18, scope: !133)
!136 = !DILocation(line: 60, column: 10, scope: !133)
!137 = !DILocation(line: 60, column: 23, scope: !138)
!138 = distinct !DILexicalBlock(scope: !133, file: !2, line: 60, column: 5)
!139 = !DILocation(line: 60, column: 25, scope: !138)
!140 = !DILocation(line: 60, column: 5, scope: !133)
!141 = !DILocation(line: 61, column: 9, scope: !142)
!142 = distinct !DILexicalBlock(scope: !143, file: !2, line: 61, column: 9)
!143 = distinct !DILexicalBlock(scope: !144, file: !2, line: 61, column: 9)
!144 = distinct !DILexicalBlock(scope: !138, file: !2, line: 60, column: 36)
!145 = !DILocation(line: 61, column: 9, scope: !143)
!146 = !DILocation(line: 60, column: 32, scope: !138)
!147 = !DILocation(line: 60, column: 5, scope: !138)
!148 = distinct !{!148, !140, !149, !94}
!149 = !DILocation(line: 62, column: 5, scope: !133)
!150 = !DILocation(line: 64, column: 5, scope: !97)
!151 = !DILocation(line: 65, column: 5, scope: !97)
