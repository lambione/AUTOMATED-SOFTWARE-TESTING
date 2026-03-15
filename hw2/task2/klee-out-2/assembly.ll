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
@.str.11 = private unnamed_addr constant [2 x i8] c"0\00", align 1, !dbg !61
@.str.12 = private unnamed_addr constant [7 x i8] c"maze.c\00", align 1, !dbg !63
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [23 x i8] c"int main(int, char **)\00", align 1, !dbg !68
@.str.13 = private unnamed_addr constant [34 x i8] c"Iteration no. %d. Action: %c. %s\0A\00", align 1, !dbg !74
@.str.14 = private unnamed_addr constant [9 x i8] c"Blocked!\00", align 1, !dbg !79
@.str.15 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !84
@.str.16 = private unnamed_addr constant [11 x i8] c"You loose\0A\00", align 1, !dbg !89

; Function Attrs: noinline nounwind uwtable
define dso_local void @draw() #0 !dbg !104 {
entry:
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  call void @llvm.dbg.declare(metadata ptr %i, metadata !108, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.declare(metadata ptr %j, metadata !111, metadata !DIExpression()), !dbg !112
  store i32 0, ptr %i, align 4, !dbg !113
  br label %for.cond, !dbg !115

for.cond:                                         ; preds = %for.end, %entry
  %0 = load i32, ptr %i, align 4, !dbg !116
  %cmp = icmp slt i32 %0, 10, !dbg !118
  br i1 %cmp, label %for.body, label %for.end9, !dbg !119

for.body:                                         ; preds = %for.cond
  store i32 0, ptr %j, align 4, !dbg !120
  br label %for.cond1, !dbg !123

for.cond1:                                        ; preds = %for.body3, %for.body
  %1 = load i32, ptr %j, align 4, !dbg !124
  %cmp2 = icmp slt i32 %1, 12, !dbg !126
  br i1 %cmp2, label %for.body3, label %for.end, !dbg !127

for.body3:                                        ; preds = %for.cond1
  %2 = load i32, ptr %i, align 4, !dbg !128
  %idxprom = sext i32 %2 to i64, !dbg !129
  %arrayidx = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom, !dbg !129
  %3 = load i32, ptr %j, align 4, !dbg !130
  %idxprom4 = sext i32 %3 to i64, !dbg !129
  %arrayidx5 = getelementptr inbounds [12 x i8], ptr %arrayidx, i64 0, i64 %idxprom4, !dbg !129
  %4 = load i8, ptr %arrayidx5, align 1, !dbg !129
  %conv = sext i8 %4 to i32, !dbg !129
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %conv), !dbg !131
  %5 = load i32, ptr %j, align 4, !dbg !132
  %inc = add nsw i32 %5, 1, !dbg !132
  store i32 %inc, ptr %j, align 4, !dbg !132
  br label %for.cond1, !dbg !133, !llvm.loop !134

for.end:                                          ; preds = %for.cond1
  %call6 = call i32 (ptr, ...) @printf(ptr noundef @.str.1), !dbg !137
  %6 = load i32, ptr %i, align 4, !dbg !138
  %inc8 = add nsw i32 %6, 1, !dbg !138
  store i32 %inc8, ptr %i, align 4, !dbg !138
  br label %for.cond, !dbg !139, !llvm.loop !140

for.end9:                                         ; preds = %for.cond
  %call10 = call i32 (ptr, ...) @printf(ptr noundef @.str.1), !dbg !142
  ret void, !dbg !143
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 noundef %argc, ptr noundef %argv) #0 !dbg !144 {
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
  call void @llvm.dbg.declare(metadata ptr %argc.addr, metadata !149, metadata !DIExpression()), !dbg !150
  store ptr %argv, ptr %argv.addr, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.addr, metadata !151, metadata !DIExpression()), !dbg !152
  call void @llvm.dbg.declare(metadata ptr %x, metadata !153, metadata !DIExpression()), !dbg !154
  call void @llvm.dbg.declare(metadata ptr %y, metadata !155, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.declare(metadata ptr %ox, metadata !157, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.declare(metadata ptr %oy, metadata !159, metadata !DIExpression()), !dbg !160
  call void @llvm.dbg.declare(metadata ptr %i, metadata !161, metadata !DIExpression()), !dbg !162
  store i32 0, ptr %i, align 4, !dbg !162
  call void @llvm.dbg.declare(metadata ptr %program, metadata !163, metadata !DIExpression()), !dbg !167
  store i32 5, ptr %x, align 4, !dbg !168
  store i32 4, ptr %y, align 4, !dbg !169
  %0 = load i32, ptr %y, align 4, !dbg !170
  %idxprom = sext i32 %0 to i64, !dbg !171
  %arrayidx = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom, !dbg !171
  %1 = load i32, ptr %x, align 4, !dbg !172
  %idxprom1 = sext i32 %1 to i64, !dbg !171
  %arrayidx2 = getelementptr inbounds [12 x i8], ptr %arrayidx, i64 0, i64 %idxprom1, !dbg !171
  store i8 88, ptr %arrayidx2, align 1, !dbg !173
  %call = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef 12, i32 noundef 10), !dbg !174
  %2 = load i32, ptr %x, align 4, !dbg !175
  %3 = load i32, ptr %y, align 4, !dbg !176
  %call3 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %2, i32 noundef %3), !dbg !177
  %4 = load i32, ptr %i, align 4, !dbg !178
  %call4 = call i32 (ptr, ...) @printf(ptr noundef @.str.4, i32 noundef %4), !dbg !179
  %call5 = call i32 (ptr, ...) @printf(ptr noundef @.str.5), !dbg !180
  %call6 = call i32 (ptr, ...) @printf(ptr noundef @.str.6), !dbg !181
  call void @draw(), !dbg !182
  %arraydecay = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 0, !dbg !183
  call void @klee_make_symbolic(ptr noundef %arraydecay, i64 noundef 38, ptr noundef @.str.7), !dbg !184
  br label %while.cond, !dbg !185

while.cond:                                       ; preds = %if.end65, %entry
  %5 = load i32, ptr %i, align 4, !dbg !186
  %cmp = icmp slt i32 %5, 38, !dbg !187
  br i1 %cmp, label %while.body, label %while.end, !dbg !185

while.body:                                       ; preds = %while.cond
  %6 = load i32, ptr %x, align 4, !dbg !188
  store i32 %6, ptr %ox, align 4, !dbg !190
  %7 = load i32, ptr %y, align 4, !dbg !191
  store i32 %7, ptr %oy, align 4, !dbg !192
  %8 = load i32, ptr %i, align 4, !dbg !193
  %idxprom7 = sext i32 %8 to i64, !dbg !194
  %arrayidx8 = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 %idxprom7, !dbg !194
  %9 = load i8, ptr %arrayidx8, align 1, !dbg !194
  %conv = sext i8 %9 to i32, !dbg !194
  switch i32 %conv, label %sw.default [
    i32 119, label %sw.bb
    i32 115, label %sw.bb9
    i32 97, label %sw.bb10
    i32 100, label %sw.bb12
  ], !dbg !195

sw.bb:                                            ; preds = %while.body
  %10 = load i32, ptr %y, align 4, !dbg !196
  %dec = add nsw i32 %10, -1, !dbg !196
  store i32 %dec, ptr %y, align 4, !dbg !196
  br label %sw.epilog, !dbg !198

sw.bb9:                                           ; preds = %while.body
  %11 = load i32, ptr %y, align 4, !dbg !199
  %inc = add nsw i32 %11, 1, !dbg !199
  store i32 %inc, ptr %y, align 4, !dbg !199
  br label %sw.epilog, !dbg !200

sw.bb10:                                          ; preds = %while.body
  %12 = load i32, ptr %x, align 4, !dbg !201
  %dec11 = add nsw i32 %12, -1, !dbg !201
  store i32 %dec11, ptr %x, align 4, !dbg !201
  br label %sw.epilog, !dbg !202

sw.bb12:                                          ; preds = %while.body
  %13 = load i32, ptr %x, align 4, !dbg !203
  %inc13 = add nsw i32 %13, 1, !dbg !203
  store i32 %inc13, ptr %x, align 4, !dbg !203
  br label %sw.epilog, !dbg !204

sw.default:                                       ; preds = %while.body
  %call14 = call i32 (ptr, ...) @printf(ptr noundef @.str.8), !dbg !205
  %call15 = call i32 (ptr, ...) @printf(ptr noundef @.str.9), !dbg !206
  call void @exit(i32 noundef -1) #4, !dbg !207
  unreachable, !dbg !207

sw.epilog:                                        ; preds = %sw.bb12, %sw.bb10, %sw.bb9, %sw.bb
  %14 = load i32, ptr %y, align 4, !dbg !208
  %idxprom16 = sext i32 %14 to i64, !dbg !210
  %arrayidx17 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom16, !dbg !210
  %15 = load i32, ptr %x, align 4, !dbg !211
  %idxprom18 = sext i32 %15 to i64, !dbg !210
  %arrayidx19 = getelementptr inbounds [12 x i8], ptr %arrayidx17, i64 0, i64 %idxprom18, !dbg !210
  %16 = load i8, ptr %arrayidx19, align 1, !dbg !210
  %conv20 = sext i8 %16 to i32, !dbg !210
  %cmp21 = icmp eq i32 %conv20, 35, !dbg !212
  br i1 %cmp21, label %if.then, label %if.end, !dbg !213

if.then:                                          ; preds = %sw.epilog
  %call23 = call i32 (ptr, ...) @printf(ptr noundef @.str.10), !dbg !214
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.12, i32 noundef 108, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !216
  unreachable, !dbg !216

if.end:                                           ; preds = %sw.epilog
  %17 = load i32, ptr %y, align 4, !dbg !217
  %idxprom24 = sext i32 %17 to i64, !dbg !219
  %arrayidx25 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom24, !dbg !219
  %18 = load i32, ptr %x, align 4, !dbg !220
  %idxprom26 = sext i32 %18 to i64, !dbg !219
  %arrayidx27 = getelementptr inbounds [12 x i8], ptr %arrayidx25, i64 0, i64 %idxprom26, !dbg !219
  %19 = load i8, ptr %arrayidx27, align 1, !dbg !219
  %conv28 = sext i8 %19 to i32, !dbg !219
  %cmp29 = icmp ne i32 %conv28, 32, !dbg !221
  br i1 %cmp29, label %land.lhs.true, label %if.end48, !dbg !222

land.lhs.true:                                    ; preds = %if.end
  %20 = load i32, ptr %y, align 4, !dbg !223
  %cmp31 = icmp eq i32 %20, 3, !dbg !224
  br i1 %cmp31, label %land.lhs.true33, label %if.then47, !dbg !225

land.lhs.true33:                                  ; preds = %land.lhs.true
  %21 = load i32, ptr %y, align 4, !dbg !226
  %idxprom34 = sext i32 %21 to i64, !dbg !227
  %arrayidx35 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom34, !dbg !227
  %22 = load i32, ptr %x, align 4, !dbg !228
  %idxprom36 = sext i32 %22 to i64, !dbg !227
  %arrayidx37 = getelementptr inbounds [12 x i8], ptr %arrayidx35, i64 0, i64 %idxprom36, !dbg !227
  %23 = load i8, ptr %arrayidx37, align 1, !dbg !227
  %conv38 = sext i8 %23 to i32, !dbg !227
  %cmp39 = icmp eq i32 %conv38, 124, !dbg !229
  %24 = load i32, ptr %x, align 4
  %cmp42 = icmp sgt i32 %24, 0
  %or.cond = select i1 %cmp39, i1 %cmp42, i1 false, !dbg !230
  %25 = load i32, ptr %x, align 4
  %cmp45 = icmp slt i32 %25, 12
  %or.cond1 = select i1 %or.cond, i1 %cmp45, i1 false, !dbg !230
  br i1 %or.cond1, label %if.end48, label %if.then47, !dbg !230

if.then47:                                        ; preds = %land.lhs.true33, %land.lhs.true
  %26 = load i32, ptr %ox, align 4, !dbg !231
  store i32 %26, ptr %x, align 4, !dbg !233
  %27 = load i32, ptr %oy, align 4, !dbg !234
  store i32 %27, ptr %y, align 4, !dbg !235
  br label %if.end48, !dbg !236

if.end48:                                         ; preds = %land.lhs.true33, %if.then47, %if.end
  %28 = load i32, ptr %x, align 4, !dbg !237
  %29 = load i32, ptr %y, align 4, !dbg !238
  %call49 = call i32 (ptr, ...) @printf(ptr noundef @.str.3, i32 noundef %28, i32 noundef %29), !dbg !239
  %30 = load i32, ptr %i, align 4, !dbg !240
  %31 = load i32, ptr %i, align 4, !dbg !241
  %idxprom50 = sext i32 %31 to i64, !dbg !242
  %arrayidx51 = getelementptr inbounds [38 x i8], ptr %program, i64 0, i64 %idxprom50, !dbg !242
  %32 = load i8, ptr %arrayidx51, align 1, !dbg !242
  %conv52 = sext i8 %32 to i32, !dbg !242
  %33 = load i32, ptr %ox, align 4, !dbg !243
  %34 = load i32, ptr %x, align 4, !dbg !244
  %cmp53 = icmp eq i32 %33, %34, !dbg !245
  %35 = load i32, ptr %oy, align 4, !dbg !246
  %36 = load i32, ptr %y, align 4, !dbg !246
  %cmp55 = icmp eq i32 %35, %36, !dbg !246
  %37 = select i1 %cmp53, i1 %cmp55, i1 false, !dbg !246
  %38 = zext i1 %37 to i64, !dbg !247
  %cond = select i1 %37, ptr @.str.14, ptr @.str.15, !dbg !247
  %call57 = call i32 (ptr, ...) @printf(ptr noundef @.str.13, i32 noundef %30, i32 noundef %conv52, ptr noundef %cond), !dbg !248
  %39 = load i32, ptr %ox, align 4, !dbg !249
  %40 = load i32, ptr %x, align 4, !dbg !251
  %cmp58 = icmp eq i32 %39, %40, !dbg !252
  br i1 %cmp58, label %land.lhs.true60, label %if.end65, !dbg !253

land.lhs.true60:                                  ; preds = %if.end48
  %41 = load i32, ptr %oy, align 4, !dbg !254
  %42 = load i32, ptr %y, align 4, !dbg !255
  %cmp61 = icmp eq i32 %41, %42, !dbg !256
  br i1 %cmp61, label %if.then63, label %if.end65, !dbg !257

if.then63:                                        ; preds = %land.lhs.true60
  %call64 = call i32 (ptr, ...) @printf(ptr noundef @.str.16), !dbg !258
  call void @exit(i32 noundef -2) #4, !dbg !260
  unreachable, !dbg !260

if.end65:                                         ; preds = %land.lhs.true60, %if.end48
  %43 = load i32, ptr %y, align 4, !dbg !261
  %idxprom66 = sext i32 %43 to i64, !dbg !262
  %arrayidx67 = getelementptr inbounds [10 x [12 x i8]], ptr @maze, i64 0, i64 %idxprom66, !dbg !262
  %44 = load i32, ptr %x, align 4, !dbg !263
  %idxprom68 = sext i32 %44 to i64, !dbg !262
  %arrayidx69 = getelementptr inbounds [12 x i8], ptr %arrayidx67, i64 0, i64 %idxprom68, !dbg !262
  store i8 88, ptr %arrayidx69, align 1, !dbg !264
  call void @draw(), !dbg !265
  %45 = load i32, ptr %i, align 4, !dbg !266
  %inc70 = add nsw i32 %45, 1, !dbg !266
  store i32 %inc70, ptr %i, align 4, !dbg !266
  %call71 = call i32 @sleep(i32 noundef 1), !dbg !267
  br label %while.cond, !dbg !185, !llvm.loop !268

while.end:                                        ; preds = %while.cond
  %call72 = call i32 (ptr, ...) @printf(ptr noundef @.str.16), !dbg !270
  %46 = load i32, ptr %retval, align 4, !dbg !271
  ret i32 %46, !dbg !271
}

declare void @klee_make_symbolic(ptr noundef, i64 noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

declare i32 @sleep(i32 noundef) #2

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!96, !97, !98, !99, !100, !101, !102}
!llvm.ident = !{!103}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "maze", scope: !2, file: !3, line: 21, type: !94, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "maze.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "eafe611fd4df7bc267e0b5f0415f4a66")
!4 = !{!0, !5, !11, !16, !21, !26, !31, !36, !41, !46, !51, !56, !61, !63, !68, !74, !79, !84, !89}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !3, line: 42, type: !7, isLocal: true, isDefinition: true)
!7 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 24, elements: !9)
!8 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!9 = !{!10}
!10 = !DISubrange(count: 3)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !13, isLocal: true, isDefinition: true)
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 16, elements: !14)
!14 = !{!15}
!15 = !DISubrange(count: 2)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !3, line: 65, type: !18, isLocal: true, isDefinition: true)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 192, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 24)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !3, line: 66, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 152, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 19)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 67, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 144, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 18)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !3, line: 68, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 536, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 67)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 69, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 224, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 28)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 75, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 8)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !3, line: 99, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 40)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !3, line: 100, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 12)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !3, line: 107, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 80, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 10)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !3, line: 108, type: !13, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !3, line: 108, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 56, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 7)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !3, line: 108, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !71, size: 184, elements: !72)
!71 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!72 = !{!73}
!73 = !DISubrange(count: 23)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !3, line: 122, type: !76, isLocal: true, isDefinition: true)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 272, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 34)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !3, line: 122, type: !81, isLocal: true, isDefinition: true)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 72, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 9)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !3, line: 122, type: !86, isLocal: true, isDefinition: true)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 8, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 1)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !3, line: 127, type: !91, isLocal: true, isDefinition: true)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 88, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 11)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 960, elements: !95)
!95 = !{!60, !55}
!96 = !{i32 7, !"Dwarf Version", i32 5}
!97 = !{i32 2, !"Debug Info Version", i32 3}
!98 = !{i32 1, !"wchar_size", i32 4}
!99 = !{i32 8, !"PIC Level", i32 2}
!100 = !{i32 7, !"PIE Level", i32 2}
!101 = !{i32 7, !"uwtable", i32 2}
!102 = !{i32 7, !"frame-pointer", i32 2}
!103 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!104 = distinct !DISubprogram(name: "draw", scope: !3, file: !3, line: 36, type: !105, scopeLine: 37, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !107)
!105 = !DISubroutineType(types: !106)
!106 = !{null}
!107 = !{}
!108 = !DILocalVariable(name: "i", scope: !104, file: !3, line: 38, type: !109)
!109 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!110 = !DILocation(line: 38, column: 6, scope: !104)
!111 = !DILocalVariable(name: "j", scope: !104, file: !3, line: 38, type: !109)
!112 = !DILocation(line: 38, column: 9, scope: !104)
!113 = !DILocation(line: 39, column: 9, scope: !114)
!114 = distinct !DILexicalBlock(scope: !104, file: !3, line: 39, column: 2)
!115 = !DILocation(line: 39, column: 7, scope: !114)
!116 = !DILocation(line: 39, column: 14, scope: !117)
!117 = distinct !DILexicalBlock(scope: !114, file: !3, line: 39, column: 2)
!118 = !DILocation(line: 39, column: 16, scope: !117)
!119 = !DILocation(line: 39, column: 2, scope: !114)
!120 = !DILocation(line: 41, column: 10, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !3, line: 41, column: 3)
!122 = distinct !DILexicalBlock(scope: !117, file: !3, line: 40, column: 2)
!123 = !DILocation(line: 41, column: 8, scope: !121)
!124 = !DILocation(line: 41, column: 15, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !3, line: 41, column: 3)
!126 = !DILocation(line: 41, column: 17, scope: !125)
!127 = !DILocation(line: 41, column: 3, scope: !121)
!128 = !DILocation(line: 42, column: 22, scope: !125)
!129 = !DILocation(line: 42, column: 17, scope: !125)
!130 = !DILocation(line: 42, column: 25, scope: !125)
!131 = !DILocation(line: 42, column: 4, scope: !125)
!132 = !DILocation(line: 41, column: 23, scope: !125)
!133 = !DILocation(line: 41, column: 3, scope: !125)
!134 = distinct !{!134, !127, !135, !136}
!135 = !DILocation(line: 42, column: 27, scope: !121)
!136 = !{!"llvm.loop.mustprogress"}
!137 = !DILocation(line: 43, column: 3, scope: !122)
!138 = !DILocation(line: 39, column: 22, scope: !117)
!139 = !DILocation(line: 39, column: 2, scope: !117)
!140 = distinct !{!140, !119, !141, !136}
!141 = !DILocation(line: 44, column: 2, scope: !114)
!142 = !DILocation(line: 45, column: 2, scope: !104)
!143 = !DILocation(line: 46, column: 1, scope: !104)
!144 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 51, type: !145, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !107)
!145 = !DISubroutineType(types: !146)
!146 = !{!109, !109, !147}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 64)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!149 = !DILocalVariable(name: "argc", arg: 1, scope: !144, file: !3, line: 51, type: !109)
!150 = !DILocation(line: 51, column: 14, scope: !144)
!151 = !DILocalVariable(name: "argv", arg: 2, scope: !144, file: !3, line: 51, type: !147)
!152 = !DILocation(line: 51, column: 26, scope: !144)
!153 = !DILocalVariable(name: "x", scope: !144, file: !3, line: 53, type: !109)
!154 = !DILocation(line: 53, column: 6, scope: !144)
!155 = !DILocalVariable(name: "y", scope: !144, file: !3, line: 53, type: !109)
!156 = !DILocation(line: 53, column: 9, scope: !144)
!157 = !DILocalVariable(name: "ox", scope: !144, file: !3, line: 54, type: !109)
!158 = !DILocation(line: 54, column: 6, scope: !144)
!159 = !DILocalVariable(name: "oy", scope: !144, file: !3, line: 54, type: !109)
!160 = !DILocation(line: 54, column: 10, scope: !144)
!161 = !DILocalVariable(name: "i", scope: !144, file: !3, line: 55, type: !109)
!162 = !DILocation(line: 55, column: 6, scope: !144)
!163 = !DILocalVariable(name: "program", scope: !144, file: !3, line: 57, type: !164)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 304, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 38)
!167 = !DILocation(line: 57, column: 7, scope: !144)
!168 = !DILocation(line: 60, column: 4, scope: !144)
!169 = !DILocation(line: 61, column: 4, scope: !144)
!170 = !DILocation(line: 62, column: 7, scope: !144)
!171 = !DILocation(line: 62, column: 2, scope: !144)
!172 = !DILocation(line: 62, column: 10, scope: !144)
!173 = !DILocation(line: 62, column: 13, scope: !144)
!174 = !DILocation(line: 65, column: 2, scope: !144)
!175 = !DILocation(line: 66, column: 32, scope: !144)
!176 = !DILocation(line: 66, column: 35, scope: !144)
!177 = !DILocation(line: 66, column: 2, scope: !144)
!178 = !DILocation(line: 67, column: 31, scope: !144)
!179 = !DILocation(line: 67, column: 2, scope: !144)
!180 = !DILocation(line: 68, column: 2, scope: !144)
!181 = !DILocation(line: 69, column: 2, scope: !144)
!182 = !DILocation(line: 72, column: 2, scope: !144)
!183 = !DILocation(line: 75, column: 21, scope: !144)
!184 = !DILocation(line: 75, column: 2, scope: !144)
!185 = !DILocation(line: 78, column: 2, scope: !144)
!186 = !DILocation(line: 78, column: 9, scope: !144)
!187 = !DILocation(line: 78, column: 11, scope: !144)
!188 = !DILocation(line: 81, column: 8, scope: !189)
!189 = distinct !DILexicalBlock(scope: !144, file: !3, line: 79, column: 2)
!190 = !DILocation(line: 81, column: 6, scope: !189)
!191 = !DILocation(line: 82, column: 8, scope: !189)
!192 = !DILocation(line: 82, column: 6, scope: !189)
!193 = !DILocation(line: 84, column: 19, scope: !189)
!194 = !DILocation(line: 84, column: 11, scope: !189)
!195 = !DILocation(line: 84, column: 3, scope: !189)
!196 = !DILocation(line: 87, column: 5, scope: !197)
!197 = distinct !DILexicalBlock(scope: !189, file: !3, line: 85, column: 3)
!198 = !DILocation(line: 88, column: 4, scope: !197)
!199 = !DILocation(line: 90, column: 5, scope: !197)
!200 = !DILocation(line: 91, column: 4, scope: !197)
!201 = !DILocation(line: 93, column: 5, scope: !197)
!202 = !DILocation(line: 94, column: 4, scope: !197)
!203 = !DILocation(line: 96, column: 5, scope: !197)
!204 = !DILocation(line: 97, column: 4, scope: !197)
!205 = !DILocation(line: 99, column: 4, scope: !197)
!206 = !DILocation(line: 100, column: 4, scope: !197)
!207 = !DILocation(line: 101, column: 4, scope: !197)
!208 = !DILocation(line: 105, column: 12, scope: !209)
!209 = distinct !DILexicalBlock(scope: !189, file: !3, line: 105, column: 7)
!210 = !DILocation(line: 105, column: 7, scope: !209)
!211 = !DILocation(line: 105, column: 15, scope: !209)
!212 = !DILocation(line: 105, column: 18, scope: !209)
!213 = !DILocation(line: 105, column: 7, scope: !189)
!214 = !DILocation(line: 107, column: 4, scope: !215)
!215 = distinct !DILexicalBlock(scope: !209, file: !3, line: 106, column: 3)
!216 = !DILocation(line: 108, column: 4, scope: !215)
!217 = !DILocation(line: 113, column: 12, scope: !218)
!218 = distinct !DILexicalBlock(scope: !189, file: !3, line: 113, column: 7)
!219 = !DILocation(line: 113, column: 7, scope: !218)
!220 = !DILocation(line: 113, column: 15, scope: !218)
!221 = !DILocation(line: 113, column: 18, scope: !218)
!222 = !DILocation(line: 113, column: 25, scope: !218)
!223 = !DILocation(line: 114, column: 7, scope: !218)
!224 = !DILocation(line: 114, column: 9, scope: !218)
!225 = !DILocation(line: 114, column: 14, scope: !218)
!226 = !DILocation(line: 114, column: 22, scope: !218)
!227 = !DILocation(line: 114, column: 17, scope: !218)
!228 = !DILocation(line: 114, column: 25, scope: !218)
!229 = !DILocation(line: 114, column: 28, scope: !218)
!230 = !DILocation(line: 114, column: 35, scope: !218)
!231 = !DILocation(line: 116, column: 8, scope: !232)
!232 = distinct !DILexicalBlock(scope: !218, file: !3, line: 115, column: 3)
!233 = !DILocation(line: 116, column: 6, scope: !232)
!234 = !DILocation(line: 117, column: 8, scope: !232)
!235 = !DILocation(line: 117, column: 6, scope: !232)
!236 = !DILocation(line: 118, column: 3, scope: !232)
!237 = !DILocation(line: 121, column: 33, scope: !189)
!238 = !DILocation(line: 121, column: 36, scope: !189)
!239 = !DILocation(line: 121, column: 3, scope: !189)
!240 = !DILocation(line: 122, column: 48, scope: !189)
!241 = !DILocation(line: 122, column: 59, scope: !189)
!242 = !DILocation(line: 122, column: 51, scope: !189)
!243 = !DILocation(line: 122, column: 65, scope: !189)
!244 = !DILocation(line: 122, column: 71, scope: !189)
!245 = !DILocation(line: 122, column: 68, scope: !189)
!246 = !DILocation(line: 122, column: 73, scope: !189)
!247 = !DILocation(line: 122, column: 64, scope: !189)
!248 = !DILocation(line: 122, column: 3, scope: !189)
!249 = !DILocation(line: 125, column: 7, scope: !250)
!250 = distinct !DILexicalBlock(scope: !189, file: !3, line: 125, column: 7)
!251 = !DILocation(line: 125, column: 13, scope: !250)
!252 = !DILocation(line: 125, column: 10, scope: !250)
!253 = !DILocation(line: 125, column: 15, scope: !250)
!254 = !DILocation(line: 125, column: 18, scope: !250)
!255 = !DILocation(line: 125, column: 24, scope: !250)
!256 = !DILocation(line: 125, column: 21, scope: !250)
!257 = !DILocation(line: 125, column: 7, scope: !189)
!258 = !DILocation(line: 127, column: 4, scope: !259)
!259 = distinct !DILexicalBlock(scope: !250, file: !3, line: 126, column: 3)
!260 = !DILocation(line: 128, column: 4, scope: !259)
!261 = !DILocation(line: 131, column: 8, scope: !189)
!262 = !DILocation(line: 131, column: 3, scope: !189)
!263 = !DILocation(line: 131, column: 11, scope: !189)
!264 = !DILocation(line: 131, column: 14, scope: !189)
!265 = !DILocation(line: 133, column: 3, scope: !189)
!266 = !DILocation(line: 135, column: 4, scope: !189)
!267 = !DILocation(line: 137, column: 3, scope: !189)
!268 = distinct !{!268, !185, !269, !136}
!269 = !DILocation(line: 138, column: 2, scope: !144)
!270 = !DILocation(line: 140, column: 2, scope: !144)
!271 = !DILocation(line: 141, column: 1, scope: !144)
