#!/bin/bash

MAX_ITERATIONS=${1:-20}
ITERATION=0
PROMISE="TASK COMPLETE"
PROMPT_FILE="ralph/PROMPT.md"
PLAN_FILE="ralph/plan.md"

echo "🔄 Starting Ralph Loop"
echo "   Max iterations: $MAX_ITERATIONS"
echo "   Promise: $PROMISE"

# Check if all tasks already complete
if [ -f "$PLAN_FILE" ]; then
    if grep -q "| false" "$PLAN_FILE" 2>/dev/null; then
        INCOMPLETE=$(grep -c "| false" "$PLAN_FILE" 2>/dev/null || echo "0")
        echo "📋 Found $INCOMPLETE incomplete tasks - proceeding..."
    else
        echo "⚠️  WARNING: All tasks appear complete already!"
        read -p "Continue anyway? (y/N) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 0
        fi
    fi
fi

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
    ITERATION=$((ITERATION + 1))
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🔁 Iteration $ITERATION of $MAX_ITERATIONS - $(date '+%Y-%m-%d %H:%M:%S')"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Use script for real-time output
    OUTPUT_FILE=$(mktemp)
    script -q "$OUTPUT_FILE" bash -c "cat '$PROMPT_FILE' | claude --print --dangerously-skip-permissions 2>&1"
    OUTPUT=$(cat "$OUTPUT_FILE")
    rm -f "$OUTPUT_FILE"

    # Check for promise
    if echo "$OUTPUT" | grep -q "<promise>$PROMISE</promise>"; then
        echo ""
        echo "✅ Promise fulfilled!"
        echo "🎉 Completed after $ITERATION iterations at $(date '+%Y-%m-%d %H:%M:%S')"
        exit 0
    fi

    echo ""
    echo "⏳ Promise not yet fulfilled, continuing..."

    # Show progress
    if [ -f "$PLAN_FILE" ]; then
        DONE=$(grep -c "| true" "$PLAN_FILE" 2>/dev/null || echo "0")
        TODO=$(grep -c "| false" "$PLAN_FILE" 2>/dev/null || echo "0")
        echo "📊 Progress: $DONE done, $TODO remaining"
    fi

    sleep 2
done

echo "⚠️  Max iterations reached without completion at $(date '+%Y-%m-%d %H:%M:%S')"
exit 1
