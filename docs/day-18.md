# Day 18: Ring Buffer Overflow Verification

## Objective
Verify ring-buffer overflow handling and ensure unread keyboard events are never overwritten.

## Concepts Learned
- Circular buffer capacity.
- Head and tail pointer management.
- Buffer-full detection.
- Dropped-event counting.
- Safe event insertion and removal.
- Preserving unread data during overflow.

## Implementation
Created `boot/day18_ring_buffer_overflow.asm`.

Features:
- Implements a 16-byte circular buffer with 15 usable entries.
- Inserts 15 test events successfully.
- Rejects an additional event when the buffer is full.
- Increments the dropped-event counter.
- Preserves previously stored events.
- Reads and verifies all original events.
- Confirms the buffer becomes empty after consumption.

## Testing

All controlled QEMU tests passed:

- [x] Inserted 15 events successfully.
- [x] Rejected the 16th event.
- [x] Verified dropped-event counter equals 1.
- [x] Verified original events A–O remain unchanged.
- [x] Successfully consumed all 15 events.
- [x] Verified the buffer is empty afterward.
- [x] Boot sector assembled successfully to 512 bytes.

Note: This is a controlled software test. Hardware IRQ1 overflow and circular wraparound testing have not yet been independently verified.

## Result
All controlled ring-buffer overflow tests passed in QEMU.

Boot sector size: 512 bytes.

## Key Takeaway
A reliable circular buffer must reject new events when full rather than overwrite unread data. Its overflow behavior should be explicitly tested.
