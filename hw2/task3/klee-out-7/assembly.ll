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
define dso_local i32 @is_sorted(ptr noundef %arr, i32 noundef %size) #0 !dbg !97 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca ptr, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store ptr %arr, ptr %arr.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %arr.addr, metadata !100, metadata !DIExpression()), !dbg !101
  store i32 %size, ptr %size.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %size.addr, metadata !102, metadata !DIExpression()), !dbg !103
  call void @llvm.dbg.declare(metadata ptr %i, metadata !104, metadata !DIExpression()), !dbg !106
  store i32 0, ptr %i, align 4, !dbg !106
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, ptr %i, align 4, !dbg !108
  %1 = load i32, ptr %size.addr, align 4, !dbg !110
  %sub = sub nsw i32 %1, 1, !dbg !111
  %cmp = icmp slt i32 %0, %sub, !dbg !112
  br i1 %cmp, label %for.body, label %for.end, !dbg !113

for.body:                                         ; preds = %for.cond
  %2 = load ptr, ptr %arr.addr, align 8, !dbg !114
  %3 = load i32, ptr %i, align 4, !dbg !117
  %idxprom = sext i32 %3 to i64, !dbg !114
  %arrayidx = getelementptr inbounds i32, ptr %2, i64 %idxprom, !dbg !114
  %4 = load i32, ptr %arrayidx, align 4, !dbg !114
  %5 = load ptr, ptr %arr.addr, align 8, !dbg !118
  %6 = load i32, ptr %i, align 4, !dbg !119
  %add = add nsw i32 %6, 1, !dbg !120
  %idxprom1 = sext i32 %add to i64, !dbg !118
  %arrayidx2 = getelementptr inbounds i32, ptr %5, i64 %idxprom1, !dbg !118
  %7 = load i32, ptr %arrayidx2, align 4, !dbg !118
  %cmp3 = icmp sgt i32 %4, %7, !dbg !121
  br i1 %cmp3, label %if.then, label %for.inc, !dbg !122

if.then:                                          ; preds = %for.body
  store i32 0, ptr %retval, align 4, !dbg !123
  br label %return, !dbg !123

for.inc:                                          ; preds = %for.body
  %8 = load i32, ptr %i, align 4, !dbg !124
  %inc = add nsw i32 %8, 1, !dbg !124
  store i32 %inc, ptr %i, align 4, !dbg !124
  br label %for.cond, !dbg !125, !llvm.loop !126

for.end:                                          ; preds = %for.cond
  store i32 1, ptr %retval, align 4, !dbg !128
  br label %return, !dbg !128

return:                                           ; preds = %for.end, %if.then
  %9 = load i32, ptr %retval, align 4, !dbg !129
  ret i32 %9, !dbg !129
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !130 {
entry:
  %retval = alloca i32, align 4
  %a = alloca [10 x i32], align 16
  %x = alloca i32, align 4
  %pos = alloca i32, align 4
  %i = alloca i32, align 4
  %i8 = alloca i32, align 4
  store i32 0, ptr %retval, align 4
  call void @llvm.dbg.declare(metadata ptr %a, metadata !133, metadata !DIExpression()), !dbg !135
  call void @llvm.dbg.declare(metadata ptr %x, metadata !136, metadata !DIExpression()), !dbg !137
  %arraydecay = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !138
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 40, ptr noundef @.str), !dbg !139
  call void @klee_make_symbolic(ptr noundef %x, i64 noundef 4, ptr noundef @.str.1), !dbg !140
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2), !dbg !141
  %arraydecay1 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !142
  %call2 = call i32 @is_sorted(ptr noundef %arraydecay1, i32 noundef 10), !dbg !143
  %conv = sext i32 %call2 to i64, !dbg !143
  call void @klee_assume(i64 noundef %conv), !dbg !144
  call void @llvm.dbg.declare(metadata ptr %pos, metadata !145, metadata !DIExpression()), !dbg !146
  %arraydecay3 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 0, !dbg !147
  %0 = load i32, ptr %x, align 4, !dbg !148
  %call4 = call i32 @binary_search(ptr noundef %arraydecay3, i32 noundef 10, i32 noundef %0), !dbg !149
  store i32 %call4, ptr %pos, align 4, !dbg !146
  call void @llvm.dbg.declare(metadata ptr %i, metadata !150, metadata !DIExpression()), !dbg !152
  store i32 0, ptr %i, align 4, !dbg !152
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %for.inc, %entry
  %1 = load i32, ptr %i, align 4, !dbg !154
  %2 = load i32, ptr %pos, align 4, !dbg !156
  %cmp = icmp slt i32 %1, %2, !dbg !157
  br i1 %cmp, label %for.body, label %for.end, !dbg !158

for.body:                                         ; preds = %for.cond
  %3 = load i32, ptr %i, align 4, !dbg !159
  %idxprom = sext i32 %3 to i64, !dbg !159
  %arrayidx = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom, !dbg !159
  %4 = load i32, ptr %arrayidx, align 4, !dbg !159
  %5 = load i32, ptr %x, align 4, !dbg !159
  %cmp6 = icmp slt i32 %4, %5, !dbg !159
  br i1 %cmp6, label %for.inc, label %if.else, !dbg !163

if.else:                                          ; preds = %for.body
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.4, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !159
  unreachable, !dbg !159

for.inc:                                          ; preds = %for.body
  %6 = load i32, ptr %i, align 4, !dbg !164
  %inc = add nsw i32 %6, 1, !dbg !164
  store i32 %inc, ptr %i, align 4, !dbg !164
  br label %for.cond, !dbg !165, !llvm.loop !166

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata ptr %i8, metadata !168, metadata !DIExpression()), !dbg !170
  %7 = load i32, ptr %pos, align 4, !dbg !171
  store i32 %7, ptr %i8, align 4, !dbg !170
  br label %for.cond9, !dbg !172

for.cond9:                                        ; preds = %for.inc20, %for.end
  %8 = load i32, ptr %i8, align 4, !dbg !173
  %cmp10 = icmp slt i32 %8, 10, !dbg !175
  br i1 %cmp10, label %for.body12, label %for.end22, !dbg !176

for.body12:                                       ; preds = %for.cond9
  %9 = load i32, ptr %i8, align 4, !dbg !177
  %idxprom13 = sext i32 %9 to i64, !dbg !177
  %arrayidx14 = getelementptr inbounds [10 x i32], ptr %a, i64 0, i64 %idxprom13, !dbg !177
  %10 = load i32, ptr %arrayidx14, align 4, !dbg !177
  %11 = load i32, ptr %x, align 4, !dbg !177
  %cmp15 = icmp sge i32 %10, %11, !dbg !177
  br i1 %cmp15, label %for.inc20, label %if.else18, !dbg !181

if.else18:                                        ; preds = %for.body12
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.4, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !177
  unreachable, !dbg !177

for.inc20:                                        ; preds = %for.body12
  %12 = load i32, ptr %i8, align 4, !dbg !182
  %inc21 = add nsw i32 %12, 1, !dbg !182
  store i32 %inc21, ptr %i8, align 4, !dbg !182
  br label %for.cond9, !dbg !183, !llvm.loop !184

for.end22:                                        ; preds = %for.cond9
  %call23 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !186
  ret i32 0, !dbg !187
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

!llvm.dbg.cu = !{!40}
!llvm.module.flags = !{!42, !43, !44, !45, !46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 46, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "binary_search.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "6c00fc1c10a15f837dcd8e3ecc4359eb")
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
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 9)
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
!31 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 10)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !37, isLocal: true, isDefinition: true)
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
!97 = distinct !DISubprogram(name: "is_sorted", scope: !2, file: !2, line: 35, type: !98, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !40, retainedNodes: !55)
!98 = !DISubroutineType(types: !99)
!99 = !{!53, !54, !53}
!100 = !DILocalVariable(name: "arr", arg: 1, scope: !97, file: !2, line: 35, type: !54)
!101 = !DILocation(line: 35, column: 19, scope: !97)
!102 = !DILocalVariable(name: "size", arg: 2, scope: !97, file: !2, line: 35, type: !53)
!103 = !DILocation(line: 35, column: 30, scope: !97)
!104 = !DILocalVariable(name: "i", scope: !105, file: !2, line: 36, type: !53)
!105 = distinct !DILexicalBlock(scope: !97, file: !2, line: 36, column: 5)
!106 = !DILocation(line: 36, column: 13, scope: !105)
!107 = !DILocation(line: 36, column: 9, scope: !105)
!108 = !DILocation(line: 36, column: 20, scope: !109)
!109 = distinct !DILexicalBlock(scope: !105, file: !2, line: 36, column: 5)
!110 = !DILocation(line: 36, column: 24, scope: !109)
!111 = !DILocation(line: 36, column: 28, scope: !109)
!112 = !DILocation(line: 36, column: 22, scope: !109)
!113 = !DILocation(line: 36, column: 5, scope: !105)
!114 = !DILocation(line: 37, column: 13, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !2, line: 37, column: 13)
!116 = distinct !DILexicalBlock(scope: !109, file: !2, line: 36, column: 38)
!117 = !DILocation(line: 37, column: 17, scope: !115)
!118 = !DILocation(line: 37, column: 22, scope: !115)
!119 = !DILocation(line: 37, column: 26, scope: !115)
!120 = !DILocation(line: 37, column: 27, scope: !115)
!121 = !DILocation(line: 37, column: 20, scope: !115)
!122 = !DILocation(line: 37, column: 13, scope: !116)
!123 = !DILocation(line: 37, column: 32, scope: !115)
!124 = !DILocation(line: 36, column: 34, scope: !109)
!125 = !DILocation(line: 36, column: 5, scope: !109)
!126 = distinct !{!126, !113, !127, !94}
!127 = !DILocation(line: 38, column: 5, scope: !105)
!128 = !DILocation(line: 39, column: 5, scope: !97)
!129 = !DILocation(line: 40, column: 1, scope: !97)
!130 = distinct !DISubprogram(name: "main", scope: !2, file: !2, line: 43, type: !131, scopeLine: 43, spFlags: DISPFlagDefinition, unit: !40, retainedNodes: !55)
!131 = !DISubroutineType(types: !132)
!132 = !{!53}
!133 = !DILocalVariable(name: "a", scope: !130, file: !2, line: 44, type: !134)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 320, elements: !33)
!135 = !DILocation(line: 44, column: 9, scope: !130)
!136 = !DILocalVariable(name: "x", scope: !130, file: !2, line: 45, type: !53)
!137 = !DILocation(line: 45, column: 9, scope: !130)
!138 = !DILocation(line: 46, column: 24, scope: !130)
!139 = !DILocation(line: 46, column: 5, scope: !130)
!140 = !DILocation(line: 47, column: 5, scope: !130)
!141 = !DILocation(line: 48, column: 5, scope: !130)
!142 = !DILocation(line: 55, column: 27, scope: !130)
!143 = !DILocation(line: 55, column: 17, scope: !130)
!144 = !DILocation(line: 55, column: 5, scope: !130)
!145 = !DILocalVariable(name: "pos", scope: !130, file: !2, line: 56, type: !53)
!146 = !DILocation(line: 56, column: 9, scope: !130)
!147 = !DILocation(line: 56, column: 29, scope: !130)
!148 = !DILocation(line: 56, column: 36, scope: !130)
!149 = !DILocation(line: 56, column: 15, scope: !130)
!150 = !DILocalVariable(name: "i", scope: !151, file: !2, line: 62, type: !53)
!151 = distinct !DILexicalBlock(scope: !130, file: !2, line: 62, column: 5)
!152 = !DILocation(line: 62, column: 14, scope: !151)
!153 = !DILocation(line: 62, column: 10, scope: !151)
!154 = !DILocation(line: 62, column: 21, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !2, line: 62, column: 5)
!156 = !DILocation(line: 62, column: 25, scope: !155)
!157 = !DILocation(line: 62, column: 23, scope: !155)
!158 = !DILocation(line: 62, column: 5, scope: !151)
!159 = !DILocation(line: 63, column: 9, scope: !160)
!160 = distinct !DILexicalBlock(scope: !161, file: !2, line: 63, column: 9)
!161 = distinct !DILexicalBlock(scope: !162, file: !2, line: 63, column: 9)
!162 = distinct !DILexicalBlock(scope: !155, file: !2, line: 62, column: 35)
!163 = !DILocation(line: 63, column: 9, scope: !161)
!164 = !DILocation(line: 62, column: 31, scope: !155)
!165 = !DILocation(line: 62, column: 5, scope: !155)
!166 = distinct !{!166, !158, !167, !94}
!167 = !DILocation(line: 64, column: 5, scope: !151)
!168 = !DILocalVariable(name: "i", scope: !169, file: !2, line: 65, type: !53)
!169 = distinct !DILexicalBlock(scope: !130, file: !2, line: 65, column: 5)
!170 = !DILocation(line: 65, column: 14, scope: !169)
!171 = !DILocation(line: 65, column: 18, scope: !169)
!172 = !DILocation(line: 65, column: 10, scope: !169)
!173 = !DILocation(line: 65, column: 23, scope: !174)
!174 = distinct !DILexicalBlock(scope: !169, file: !2, line: 65, column: 5)
!175 = !DILocation(line: 65, column: 25, scope: !174)
!176 = !DILocation(line: 65, column: 5, scope: !169)
!177 = !DILocation(line: 66, column: 9, scope: !178)
!178 = distinct !DILexicalBlock(scope: !179, file: !2, line: 66, column: 9)
!179 = distinct !DILexicalBlock(scope: !180, file: !2, line: 66, column: 9)
!180 = distinct !DILexicalBlock(scope: !174, file: !2, line: 65, column: 36)
!181 = !DILocation(line: 66, column: 9, scope: !179)
!182 = !DILocation(line: 65, column: 32, scope: !174)
!183 = !DILocation(line: 65, column: 5, scope: !174)
!184 = distinct !{!184, !176, !185, !94}
!185 = !DILocation(line: 67, column: 5, scope: !169)
!186 = !DILocation(line: 69, column: 5, scope: !130)
!187 = !DILocation(line: 70, column: 5, scope: !130)
