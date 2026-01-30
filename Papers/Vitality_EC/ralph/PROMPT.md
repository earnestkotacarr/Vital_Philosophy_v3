# Ralph Loop Instructions: Vitality Paper v3.1

## IMPORTANT: Fresh Context Each Iteration
You are running in a bash loop. Each iteration starts with FRESH context.
Your only memory is in the FILES. Read them first!

## Step 1: Read State Files (EVERY ITERATION)
1. `ralph/plan.md` - See which tasks are `true` vs `false`
2. `ralph/activity.md` - See what previous iterations did
3. `Vital_Philosophy.tex` - The source paper you're modifying
4. `Vital_Philosophy_v3.1.tex` - The output file (create if doesn't exist by copying from source)
5. `ralph/RALPH_PLAN.md` - Detailed instructions for each task

## Step 2: Do ONE Task
1. Find FIRST `false` task in ralph/plan.md
2. Read the detailed instructions for that task in ralph/RALPH_PLAN.md
3. Complete that task using ADDITIVE approach (add content, don't remove existing)
4. Mark it `true` in ralph/plan.md
5. Log what you did in ralph/activity.md WITH TIMESTAMP (format: `### Iteration N - YYYY-MM-DD HH:MM:SS`)
6. Git commit with message describing the change

## Key Principles
- **ADDITIVE approach**: Add content, don't delete. User will edit down later.
- **One task per iteration**: Complete ONE task fully, then exit.
- **Dynamic Vitality**: The major theme is replacing static balance with dynamic E-P oscillation (Turing patterns).
- **Concept sequencing**: Be aware that empowerment/plasticity may be introduced too early - add forward references where needed.
- **Keep both files in sync**: After finishing ALL tasks, update Vital_Philosophy.md to match the .tex file.

## Working Files
- Source: `Vital_Philosophy.tex`
- Output: `Vital_Philosophy_v3.1.tex` (copy from source on first iteration if it doesn't exist)

## Completion Promise
Output ONLY when ALL tasks in ralph/plan.md are `true`:
<promise>TASK COMPLETE</promise>

## If a Task is Unclear
Read ralph/RALPH_PLAN.md for detailed instructions on each task. It contains:
- Specific content to add
- Where to add it (section numbers/names)
- Connections to make between concepts
- Citations to include
