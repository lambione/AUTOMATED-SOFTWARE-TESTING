; ModuleID = 'maze.bc'
source_filename = "maze.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@maze = dso_local global [10 x [12 x i8]] [[12 x i8] c"+---------+\00", [12 x i8] c"|         |\00", [12 x i8] c"| +---+ | |\00", [12 x i8] c"| |   | | |\00", [12 x i8] c"| | | | | |\00", [12 x i8] c"| | +-+ +-+\00", [12 x i8] c"| |   |   |\00", [12 x i8] c"| +-+ +-- |\00", [12 x i8] c"|  #|     |\00", [12 x i8] c"+---+-----+\00"], align 16, !dbg !0
@.str = private unnamed_addr constant [3 x i8] c"%c\00", align 1, !dbg !5
@.str.1 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1, !dbg !11
@.str.2 = private unnamed_addr constant [24 x i8] c"Maze dimensions: %dx%d\0A\00", align 1, !dbg !16
@.str.3 = private unnamed_addr constant [19 x i8] c"Player pos: %dx%d\0A\00", align 1, !dbg !21
@.str.4 = private unnamed_addr constant [18 x i8] c"Iteration no. %d\0A\00", align 1, !dbg !26
@.str.5 = private unnamed_addr constant [67 x i8] c"Program the player moves with a sequence of 'w', 's', 'a' and 'd'\0A\00", align 1, !dbg !31
@.str.6 = private unnamed_addr constant [28 x i8] c"Try to reach the price(#)!\0A\00", align 1, !dbg !36
@.str.7 = private unnamed_addr constant [8 x i8] c"program\00", align 1, !dbg !41
@.str.8 = private unnamed_addr constant [40 x i8] c"Wrong command!(only w,s,a,d accepted!)\0A\00", align 1, !dbg !46
@.str.9 = private unnamed_addr constant [12 x i8] c"You loose!\0A\00", align 1, !dbg !51
@.str.10 = private unnamed_addr constant [10 x i8] c"You win!\0A\00", align 1, !dbg !56
@.str.11 = private unnamed_addr constant [22 x i8] c"Your solution <%42s>\0A\00", align 1, !dbg !61
@.str.12 = private unnamed_addr constant [34 x i8] c"Iteration no. %d. Action: %c. %s\0A\00", align 1, !dbg !66
@.str.13 = private unnamed_addr constant [9 x i8] c"Blocked!\00", align 1, !dbg !71
@.str.14 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !76
@.str.15 = private unnamed_addr constant [11 x i8] c"You loose\0A\00", align 1, !dbg !81

; Function Attrs: noinline nounwind uwtable
define dso_local void @draw() #0 !dbg !96 {
entry:
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  call void @llvm.dbg.declare(metadata ptr %i, metadata !100, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.declare(metadata ptr %j, metadata !103, metadata !DIExpression()), !dbg !104
  store i32 0, ptr %i, align 4, !dbg !105
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.end, %entry
  %0 = load i32, ptr %i, align 4, !dbg !108
  %cmp = icmp slt i32 %0, 10, !dbg !110
  br i1 %cmp, label %for.body, label %for.end9, !dbg !111

for.body:                                         ; preds = %for.cond
  store i32 0, ptr %j, align 4, !dbg !112
  br label %for.cond1, !dbg !115

for.cond1:                                        ; preds = %for.body3, %for.body
  %1 = load i32, ptr %j, align 4, !dbg !116
  %cmp2 = icmp slt i32 %1, 12, !dbg !118
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !119

for.body3:                                        ; preds = %for.cond1
  %2 = load i32, ptr %i, align 4, !dbg !120
  %idxprom = sext i32 %2 to i64, !dbg !121
  %arrayidx = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom, !dbg !121
  %3 = load i32, ptr %j, align 4, !dbg !122
  %idxprom4 = sext i32 %3 to i64, !dbg !121
  %arrayidx5 = getelementptr inbounds [12 x i8], ptr %arrayidx, i64 0, i64 %idxprom4, !dbg !121
  %4 = load i8, ptr %arrayidx5, align 1, !dbg !121
  %conv = sext i8 %4 to i32, !dbg !121
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %conv), !dbg !123
  %5 = load i32, ptr %j, align 4, !dbg !124
  %inc = add nsw i32 %5, 1, !dbg !124
  store i32 %inc, ptr %j, align 4, !dbg !124
  br label %for.cond1, !dbg !125, !llvm.loop !126

for.end:                                          ; preds = %for.cond1
  %call6 = call i32 (ptr, ...) @printf(ptr noundef @.str.1), !dbg !129
  %6 = load i32, ptr %i, align 4, !dbg !130
  %inc8 = add nsw i32 %6, 1, !dbg !130
  store i32 %inc8, ptr %i, align 4, !dbg !130
  br label %for.cond, !dbg !131, !llvm.loop !132

for.end9:                                         ; preds = %for.cond
  %call10 = call i32 (ptr, ...) @printf(ptr noundef @.str.1), !dbg !134
  ret void, !dbg !135
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 noundef %argc, ptr noundef %argv) #0 !dbg !136 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca ptr, align 8
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  %ox = alloca i32, align 4
  %oy = alloca i32, align 4
  %i = alloca i32, align 4
  %program = alloca [38 x i8], align 16
  store i32 0, ptr %retval, align 4
  store i32 %argc, ptr %argc.addr, align 4
  call void @llvm.dbg.declare(metadata ptr %argc.addr, metadata !141, metadata !DIExpression()), !dbg !142
  store ptr %argv, ptr %argv.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.addr, metadata !143, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.declare(metadata ptr %x, metadata !145, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.declare(metadata ptr %y, metadata !147, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.declare(metadata ptr %ox, metadata !149, metadata !DIExpression()), !dbg !150
  call void @llvm.dbg.declare(metadata ptr %oy, metadata !151, metadata !DIExpression()), !dbg !152
  call void @llvm.dbg.declare(metadata ptr %i, metadata !153, metadata !DIExpression()), !dbg !154
  store i32 0, ptr %i, align 4, !dbg !154
  call void @llvm.dbg.declare(metadata ptr %program, metadata !155, metadata !DIExpression()), !dbg !159
  store i32 5, ptr %x, align 4, !dbg !160
  store i32 4, ptr %y, align 4, !dbg !161
  %0 = load i32, ptr %y, align 4, !dbg !162
  %idxprom = sext i32 %0 to i64, !dbg !163
  %arrayidx = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom, !dbg !163
  %1 = load i32, ptr %x, align 4, !dbg !164
  %idxprom1 = sext i32 %1 to i64, !dbg !163
  %arrayidx2 = getelementptr inbounds [12 x i8], ptr %arrayidx, i64 0, i64 %idxprom1, !dbg !163
  store i8 88, ptr %arrayidx2, align 1, !dbg !165
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef 12, i32 noundef 10), !dbg !166
  %2 = load i32, ptr %x, align 4, !dbg !167
  %3 = load i32, ptr %y, align 4, !dbg !168
  %call3 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %2, i32 noundef %3), !dbg !169
  %4 = load i32, ptr %i, align 4, !dbg !170
  %call4 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i32 noundef %4), !dbg !171
  %call5 = call i32 (ptr, ...) @printf(ptr noundef @.str.5), !dbg !172
  %call6 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !173
  call void @draw(), !dbg !174
  %arraydecay = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 0, !dbg !175
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 38, ptr noundef @.str.7), !dbg !176
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %if.end67, %entry
  %5 = load i32, ptr %i, align 4, !dbg !178
  %cmp = icmp slt i32 %5, 38, !dbg !179
  br i1 %cmp, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %6 = load i32, ptr %x, align 4, !dbg !180
  store i32 %6, ptr %ox, align 4, !dbg !182
  %7 = load i32, ptr %y, align 4, !dbg !183
  store i32 %7, ptr %oy, align 4, !dbg !184
  %8 = load i32, ptr %i, align 4, !dbg !185
  %idxprom7 = sext i32 %8 to i64, !dbg !186
  %arrayidx8 = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 %idxprom7, !dbg !186
  %9 = load i8, ptr %arrayidx8, align 1, !dbg !186
  %conv = sext i8 %9 to i32, !dbg !186
  switch i32 %conv, label %sw.default [
    i32 119, label %sw.bb
    i32 115, label %sw.bb9
    i32 97, label %sw.bb10
    i32 100, label %sw.bb12
  ], !dbg !187

sw.bb:                                            ; preds = %while.body
  %10 = load i32, ptr %y, align 4, !dbg !188
  %dec = add nsw i32 %10, -1, !dbg !188
  store i32 %dec, ptr %y, align 4, !dbg !188
  br label %sw.epilog, !dbg !190

sw.bb9:                                           ; preds = %while.body
  %11 = load i32, ptr %y, align 4, !dbg !191
  %inc = add nsw i32 %11, 1, !dbg !191
  store i32 %inc, ptr %y, align 4, !dbg !191
  br label %sw.epilog, !dbg !192

sw.bb10:                                          ; preds = %while.body
  %12 = load i32, ptr %x, align 4, !dbg !193
  %dec11 = add nsw i32 %12, -1, !dbg !193
  store i32 %dec11, ptr %x, align 4, !dbg !193
  br label %sw.epilog, !dbg !194

sw.bb12:                                          ; preds = %while.body
  %13 = load i32, ptr %x, align 4, !dbg !195
  %inc13 = add nsw i32 %13, 1, !dbg !195
  store i32 %inc13, ptr %x, align 4, !dbg !195
  br label %sw.epilog, !dbg !196

sw.default:                                       ; preds = %while.body
  %call14 = call i32 (ptr, ...) @printf(ptr noundef @.str.8), !dbg !197
  %call15 = call i32 (ptr, ...) @printf(ptr noundef @.str.9), !dbg !198
  call void @exit(i32 noundef -1) #4, !dbg !199
  unreachable, !dbg !199

sw.epilog:                                        ; preds = %sw.bb12, %sw.bb10, %sw.bb9, %sw.bb
  %14 = load i32, ptr %y, align 4, !dbg !200
  %idxprom16 = sext i32 %14 to i64, !dbg !202
  %arrayidx17 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom16, !dbg !202
  %15 = load i32, ptr %x, align 4, !dbg !203
  %idxprom18 = sext i32 %15 to i64, !dbg !202
  %arrayidx19 = getelementptr inbounds [12 x i8], ptr %arrayidx17, i64 0, i64 %idxprom18, !dbg !202
  %16 = load i8, ptr %arrayidx19, align 1, !dbg !202
  %conv20 = sext i8 %16 to i32, !dbg !202
  %cmp21 = icmp eq i32 %conv20, 35, !dbg !204
  br i1 %cmp21, label %if.then, label %if.end, !dbg !205

if.then:                                          ; preds = %sw.epilog
  %call23 = call i32 (ptr, ...) @printf(ptr noundef @.str.10), !dbg !206
  %arraydecay24 = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 0, !dbg !208
  %call25 = call i32 (ptr, ...) @printf(ptr noundef @.str.11, ptr noundef %arraydecay24), !dbg !209
  call void @exit(i32 noundef 1) #4, !dbg !210
  unreachable, !dbg !210

if.end:                                           ; preds = %sw.epilog
  %17 = load i32, ptr %y, align 4, !dbg !211
  %idxprom26 = sext i32 %17 to i64, !dbg !213
  %arrayidx27 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom26, !dbg !213
  %18 = load i32, ptr %x, align 4, !dbg !214
  %idxprom28 = sext i32 %18 to i64, !dbg !213
  %arrayidx29 = getelementptr inbounds [12 x i8], ptr %arrayidx27, i64 0, i64 %idxprom28, !dbg !213
  %19 = load i8, ptr %arrayidx29, align 1, !dbg !213
  %conv30 = sext i8 %19 to i32, !dbg !213
  %cmp31 = icmp ne i32 %conv30, 32, !dbg !215
  br i1 %cmp31, label %land.lhs.true, label %if.end50, !dbg !216

land.lhs.true:                                    ; preds = %if.end
  %20 = load i32, ptr %y, align 4, !dbg !217
  %cmp33 = icmp eq i32 %20, 3, !dbg !218
  br i1 %cmp33, label %land.lhs.true35, label %if.then49, !dbg !219

land.lhs.true35:                                  ; preds = %land.lhs.true
  %21 = load i32, ptr %y, align 4, !dbg !220
  %idxprom36 = sext i32 %21 to i64, !dbg !221
  %arrayidx37 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom36, !dbg !221
  %22 = load i32, ptr %x, align 4, !dbg !222
  %idxprom38 = sext i32 %22 to i64, !dbg !221
  %arrayidx39 = getelementptr inbounds [12 x i8], ptr %arrayidx37, i64 0, i64 %idxprom38, !dbg !221
  %23 = load i8, ptr %arrayidx39, align 1, !dbg !221
  %conv40 = sext i8 %23 to i32, !dbg !221
  %cmp41 = icmp eq i32 %conv40, 124, !dbg !223
  %24 = load i32, ptr %x, align 4
  %cmp44 = icmp sgt i32 %24, 0
  %or.cond = select i1 %cmp41, i1 %cmp44, i1 false, !dbg !224
  %25 = load i32, ptr %x, align 4
  %cmp47 = icmp slt i32 %25, 12
  %or.cond1 = select i1 %or.cond, i1 %cmp47, i1 false, !dbg !224
  br i1 %or.cond1, label %if.end50, label %if.then49, !dbg !224

if.then49:                                        ; preds = %land.lhs.true35, %land.lhs.true
  %26 = load i32, ptr %ox, align 4, !dbg !225
  store i32 %26, ptr %x, align 4, !dbg !227
  %27 = load i32, ptr %oy, align 4, !dbg !228
  store i32 %27, ptr %y, align 4, !dbg !229
  br label %if.end50, !dbg !230

if.end50:                                         ; preds = %land.lhs.true35, %if.then49, %if.end
  %28 = load i32, ptr %x, align 4, !dbg !231
  %29 = load i32, ptr %y, align 4, !dbg !232
  %call51 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %28, i32 noundef %29), !dbg !233
  %30 = load i32, ptr %i, align 4, !dbg !234
  %31 = load i32, ptr %i, align 4, !dbg !235
  %idxprom52 = sext i32 %31 to i64, !dbg !236
  %arrayidx53 = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 %idxprom52, !dbg !236
  %32 = load i8, ptr %arrayidx53, align 1, !dbg !236
  %conv54 = sext i8 %32 to i32, !dbg !236
  %33 = load i32, ptr %ox, align 4, !dbg !237
  %34 = load i32, ptr %x, align 4, !dbg !238
  %cmp55 = icmp eq i32 %33, %34, !dbg !239
  %35 = load i32, ptr %oy, align 4, !dbg !240
  %36 = load i32, ptr %y, align 4, !dbg !240
  %cmp57 = icmp eq i32 %35, %36, !dbg !240
  %37 = select i1 %cmp55, i1 %cmp57, i1 false, !dbg !240
  %38 = zext i1 %37 to i64, !dbg !241
  %cond = select i1 %37, ptr @.str.13, ptr @.str.14, !dbg !241
  %call59 = call i32 (ptr, ...) @printf(ptr noundef @.str.12, i32 noundef %30, i32 noundef %conv54, ptr noundef %cond), !dbg !242
  %39 = load i32, ptr %ox, align 4, !dbg !243
  %40 = load i32, ptr %x, align 4, !dbg !245
  %cmp60 = icmp eq i32 %39, %40, !dbg !246
  br i1 %cmp60, label %land.lhs.true62, label %if.end67, !dbg !247

land.lhs.true62:                                  ; preds = %if.end50
  %41 = load i32, ptr %oy, align 4, !dbg !248
  %42 = load i32, ptr %y, align 4, !dbg !249
  %cmp63 = icmp eq i32 %41, %42, !dbg !250
  br i1 %cmp63, label %if.then65, label %if.end67, !dbg !251

if.then65:                                        ; preds = %land.lhs.true62
  %call66 = call i32 (ptr, ...) @printf(ptr noundef @.str.15), !dbg !252
  call void @exit(i32 noundef -2) #4, !dbg !254
  unreachable, !dbg !254

if.end67:                                         ; preds = %land.lhs.true62, %if.end50
  %43 = load i32, ptr %y, align 4, !dbg !255
  %idxprom68 = sext i32 %43 to i64, !dbg !256
  %arrayidx69 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom68, !dbg !256
  %44 = load i32, ptr %x, align 4, !dbg !257
  %idxprom70 = sext i32 %44 to i64, !dbg !256
  %arrayidx71 = getelementptr inbounds [12 x i8], ptr %arrayidx69, i64 0, i64 %idxprom70, !dbg !256
  store i8 88, ptr %arrayidx71, align 1, !dbg !258
  call void @draw(), !dbg !259
  %45 = load i32, ptr %i, align 4, !dbg !260
  %inc72 = add nsw i32 %45, 1, !dbg !260
  store i32 %inc72, ptr %i, align 4, !dbg !260
  %call73 = call i32 @sleep(i32 noundef 1), !dbg !261
  br label %while.cond, !dbg !177, !llvm.loop !262

while.end:                                        ; preds = %while.cond
  %call74 = call i32 (ptr, ...) @printf(ptr noundef @.str.15), !dbg !264
  %46 = load i32, ptr %retval, align 4, !dbg !265
  ret i32 %46, !dbg !265
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @sleep(i32 noundef) #2

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!88, !89, !90, !91, !92, !93, !94}
!llvm.ident = !{!95}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "maze", scope: !2, file: !3, line: 20, type: !86, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "maze.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "093bad56a7b7cadbe196d1ef9d9878fc")
!4 = !{!0, !5, !11, !16, !21, !26, !31, !36, !41, !46, !51, !56, !61, !66, !71, !76, !81}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !3, line: 41, type: !7, isLocal: true, isDefinition: true)
!7 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 24, elements: !9)
!8 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!9 = !{!10}
!10 = !DISubrange(count: 3)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(scope: null, file: !3, line: 42, type: !13, isLocal: true, isDefinition: true)
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 16, elements: !14)
!14 = !{!15}
!15 = !DISubrange(count: 2)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !3, line: 64, type: !18, isLocal: true, isDefinition: true)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 192, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 24)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !3, line: 65, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 152, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 19)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 66, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 144, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 18)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !3, line: 67, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 536, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 67)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 68, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 224, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 28)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 74, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 8)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !3, line: 98, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 40)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !3, line: 99, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 12)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !3, line: 106, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 80, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 10)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !3, line: 107, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 176, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 22)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !3, line: 121, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 272, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 34)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !3, line: 121, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 72, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 9)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !3, line: 121, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 8, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 1)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !3, line: 126, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 88, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 11)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 960, elements: !87)
!87 = !{!60, !55}
!88 = !{i32 7, !"Dwarf Version", i32 5}
!89 = !{i32 2, !"Debug Info Version", i32 3}
!90 = !{i32 1, !"wchar_size", i32 4}
!91 = !{i32 8, !"PIC Level", i32 2}
!92 = !{i32 7, !"PIE Level", i32 2}
!93 = !{i32 7, !"uwtable", i32 2}
!94 = !{i32 7, !"frame-pointer", i32 2}
!95 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!96 = distinct !DISubprogram(name: "draw", scope: !3, file: !3, line: 35, type: !97, scopeLine: 36, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !99)
!97 = !DISubroutineType(types: !98)
!98 = !{null}
!99 = !{}
!100 = !DILocalVariable(name: "i", scope: !96, file: !3, line: 37, type: !101)
!101 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!102 = !DILocation(line: 37, column: 6, scope: !96)
!103 = !DILocalVariable(name: "j", scope: !96, file: !3, line: 37, type: !101)
!104 = !DILocation(line: 37, column: 9, scope: !96)
!105 = !DILocation(line: 38, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !96, file: !3, line: 38, column: 2)
!107 = !DILocation(line: 38, column: 7, scope: !106)
!108 = !DILocation(line: 38, column: 14, scope: !109)
!109 = distinct !DILexicalBlock(scope: !106, file: !3, line: 38, column: 2)
!110 = !DILocation(line: 38, column: 16, scope: !109)
!111 = !DILocation(line: 38, column: 2, scope: !106)
!112 = !DILocation(line: 40, column: 10, scope: !113)
!113 = distinct !DILexicalBlock(scope: !114, file: !3, line: 40, column: 3)
!114 = distinct !DILexicalBlock(scope: !109, file: !3, line: 39, column: 2)
!115 = !DILocation(line: 40, column: 8, scope: !113)
!116 = !DILocation(line: 40, column: 15, scope: !117)
!117 = distinct !DILexicalBlock(scope: !113, file: !3, line: 40, column: 3)
!118 = !DILocation(line: 40, column: 17, scope: !117)
!119 = !DILocation(line: 40, column: 3, scope: !113)
!120 = !DILocation(line: 41, column: 22, scope: !117)
!121 = !DILocation(line: 41, column: 17, scope: !117)
!122 = !DILocation(line: 41, column: 25, scope: !117)
!123 = !DILocation(line: 41, column: 4, scope: !117)
!124 = !DILocation(line: 40, column: 23, scope: !117)
!125 = !DILocation(line: 40, column: 3, scope: !117)
!126 = distinct !{!126, !119, !127, !128}
!127 = !DILocation(line: 41, column: 27, scope: !113)
!128 = !{!"llvm.loop.mustprogress"}
!129 = !DILocation(line: 42, column: 3, scope: !114)
!130 = !DILocation(line: 38, column: 22, scope: !109)
!131 = !DILocation(line: 38, column: 2, scope: !109)
!132 = distinct !{!132, !111, !133, !128}
!133 = !DILocation(line: 43, column: 2, scope: !106)
!134 = !DILocation(line: 44, column: 2, scope: !96)
!135 = !DILocation(line: 45, column: 1, scope: !96)
!136 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 50, type: !137, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !99)
!137 = !DISubroutineType(types: !138)
!138 = !{!101, !101, !139}
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!141 = !DILocalVariable(name: "argc", arg: 1, scope: !136, file: !3, line: 50, type: !101)
!142 = !DILocation(line: 50, column: 14, scope: !136)
!143 = !DILocalVariable(name: "argv", arg: 2, scope: !136, file: !3, line: 50, type: !139)
!144 = !DILocation(line: 50, column: 26, scope: !136)
!145 = !DILocalVariable(name: "x", scope: !136, file: !3, line: 52, type: !101)
!146 = !DILocation(line: 52, column: 6, scope: !136)
!147 = !DILocalVariable(name: "y", scope: !136, file: !3, line: 52, type: !101)
!148 = !DILocation(line: 52, column: 9, scope: !136)
!149 = !DILocalVariable(name: "ox", scope: !136, file: !3, line: 53, type: !101)
!150 = !DILocation(line: 53, column: 6, scope: !136)
!151 = !DILocalVariable(name: "oy", scope: !136, file: !3, line: 53, type: !101)
!152 = !DILocation(line: 53, column: 10, scope: !136)
!153 = !DILocalVariable(name: "i", scope: !136, file: !3, line: 54, type: !101)
!154 = !DILocation(line: 54, column: 6, scope: !136)
!155 = !DILocalVariable(name: "program", scope: !136, file: !3, line: 56, type: !156)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 304, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 38)
!159 = !DILocation(line: 56, column: 7, scope: !136)
!160 = !DILocation(line: 59, column: 4, scope: !136)
!161 = !DILocation(line: 60, column: 4, scope: !136)
!162 = !DILocation(line: 61, column: 7, scope: !136)
!163 = !DILocation(line: 61, column: 2, scope: !136)
!164 = !DILocation(line: 61, column: 10, scope: !136)
!165 = !DILocation(line: 61, column: 13, scope: !136)
!166 = !DILocation(line: 64, column: 2, scope: !136)
!167 = !DILocation(line: 65, column: 32, scope: !136)
!168 = !DILocation(line: 65, column: 35, scope: !136)
!169 = !DILocation(line: 65, column: 2, scope: !136)
!170 = !DILocation(line: 66, column: 31, scope: !136)
!171 = !DILocation(line: 66, column: 2, scope: !136)
!172 = !DILocation(line: 67, column: 2, scope: !136)
!173 = !DILocation(line: 68, column: 2, scope: !136)
!174 = !DILocation(line: 71, column: 2, scope: !136)
!175 = !DILocation(line: 74, column: 21, scope: !136)
!176 = !DILocation(line: 74, column: 2, scope: !136)
!177 = !DILocation(line: 77, column: 2, scope: !136)
!178 = !DILocation(line: 77, column: 9, scope: !136)
!179 = !DILocation(line: 77, column: 11, scope: !136)
!180 = !DILocation(line: 80, column: 8, scope: !181)
!181 = distinct !DILexicalBlock(scope: !136, file: !3, line: 78, column: 2)
!182 = !DILocation(line: 80, column: 6, scope: !181)
!183 = !DILocation(line: 81, column: 8, scope: !181)
!184 = !DILocation(line: 81, column: 6, scope: !181)
!185 = !DILocation(line: 83, column: 19, scope: !181)
!186 = !DILocation(line: 83, column: 11, scope: !181)
!187 = !DILocation(line: 83, column: 3, scope: !181)
!188 = !DILocation(line: 86, column: 5, scope: !189)
!189 = distinct !DILexicalBlock(scope: !181, file: !3, line: 84, column: 3)
!190 = !DILocation(line: 87, column: 4, scope: !189)
!191 = !DILocation(line: 89, column: 5, scope: !189)
!192 = !DILocation(line: 90, column: 4, scope: !189)
!193 = !DILocation(line: 92, column: 5, scope: !189)
!194 = !DILocation(line: 93, column: 4, scope: !189)
!195 = !DILocation(line: 95, column: 5, scope: !189)
!196 = !DILocation(line: 96, column: 4, scope: !189)
!197 = !DILocation(line: 98, column: 4, scope: !189)
!198 = !DILocation(line: 99, column: 4, scope: !189)
!199 = !DILocation(line: 100, column: 4, scope: !189)
!200 = !DILocation(line: 104, column: 12, scope: !201)
!201 = distinct !DILexicalBlock(scope: !181, file: !3, line: 104, column: 7)
!202 = !DILocation(line: 104, column: 7, scope: !201)
!203 = !DILocation(line: 104, column: 15, scope: !201)
!204 = !DILocation(line: 104, column: 18, scope: !201)
!205 = !DILocation(line: 104, column: 7, scope: !181)
!206 = !DILocation(line: 106, column: 4, scope: !207)
!207 = distinct !DILexicalBlock(scope: !201, file: !3, line: 105, column: 3)
!208 = !DILocation(line: 107, column: 37, scope: !207)
!209 = !DILocation(line: 107, column: 4, scope: !207)
!210 = !DILocation(line: 109, column: 4, scope: !207)
!211 = !DILocation(line: 112, column: 12, scope: !212)
!212 = distinct !DILexicalBlock(scope: !181, file: !3, line: 112, column: 7)
!213 = !DILocation(line: 112, column: 7, scope: !212)
!214 = !DILocation(line: 112, column: 15, scope: !212)
!215 = !DILocation(line: 112, column: 18, scope: !212)
!216 = !DILocation(line: 112, column: 25, scope: !212)
!217 = !DILocation(line: 113, column: 7, scope: !212)
!218 = !DILocation(line: 113, column: 9, scope: !212)
!219 = !DILocation(line: 113, column: 14, scope: !212)
!220 = !DILocation(line: 113, column: 22, scope: !212)
!221 = !DILocation(line: 113, column: 17, scope: !212)
!222 = !DILocation(line: 113, column: 25, scope: !212)
!223 = !DILocation(line: 113, column: 28, scope: !212)
!224 = !DILocation(line: 113, column: 35, scope: !212)
!225 = !DILocation(line: 115, column: 8, scope: !226)
!226 = distinct !DILexicalBlock(scope: !212, file: !3, line: 114, column: 3)
!227 = !DILocation(line: 115, column: 6, scope: !226)
!228 = !DILocation(line: 116, column: 8, scope: !226)
!229 = !DILocation(line: 116, column: 6, scope: !226)
!230 = !DILocation(line: 117, column: 3, scope: !226)
!231 = !DILocation(line: 120, column: 33, scope: !181)
!232 = !DILocation(line: 120, column: 36, scope: !181)
!233 = !DILocation(line: 120, column: 3, scope: !181)
!234 = !DILocation(line: 121, column: 48, scope: !181)
!235 = !DILocation(line: 121, column: 59, scope: !181)
!236 = !DILocation(line: 121, column: 51, scope: !181)
!237 = !DILocation(line: 121, column: 65, scope: !181)
!238 = !DILocation(line: 121, column: 71, scope: !181)
!239 = !DILocation(line: 121, column: 68, scope: !181)
!240 = !DILocation(line: 121, column: 73, scope: !181)
!241 = !DILocation(line: 121, column: 64, scope: !181)
!242 = !DILocation(line: 121, column: 3, scope: !181)
!243 = !DILocation(line: 124, column: 7, scope: !244)
!244 = distinct !DILexicalBlock(scope: !181, file: !3, line: 124, column: 7)
!245 = !DILocation(line: 124, column: 13, scope: !244)
!246 = !DILocation(line: 124, column: 10, scope: !244)
!247 = !DILocation(line: 124, column: 15, scope: !244)
!248 = !DILocation(line: 124, column: 18, scope: !244)
!249 = !DILocation(line: 124, column: 24, scope: !244)
!250 = !DILocation(line: 124, column: 21, scope: !244)
!251 = !DILocation(line: 124, column: 7, scope: !181)
!252 = !DILocation(line: 126, column: 4, scope: !253)
!253 = distinct !DILexicalBlock(scope: !244, file: !3, line: 125, column: 3)
!254 = !DILocation(line: 127, column: 4, scope: !253)
!255 = !DILocation(line: 130, column: 8, scope: !181)
!256 = !DILocation(line: 130, column: 3, scope: !181)
!257 = !DILocation(line: 130, column: 11, scope: !181)
!258 = !DILocation(line: 130, column: 14, scope: !181)
!259 = !DILocation(line: 132, column: 3, scope: !181)
!260 = !DILocation(line: 134, column: 4, scope: !181)
!261 = !DILocation(line: 136, column: 3, scope: !181)
!262 = distinct !{!262, !177, !263, !128}
!263 = !DILocation(line: 137, column: 2, scope: !136)
!264 = !DILocation(line: 139, column: 2, scope: !136)
!265 = !DILocation(line: 140, column: 1, scope: !136)
