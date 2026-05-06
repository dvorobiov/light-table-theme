//! Tiny ring buffer with bounded capacity.
//!
//! Pushes evict the oldest element when full and return it to the caller.

use std::collections::VecDeque;

#[derive(Debug)]
pub struct RingBuffer<T> {
    inner: VecDeque<T>,
    capacity: usize,
}

impl<T> RingBuffer<T> {
    pub fn new(capacity: usize) -> Self {
        assert!(capacity > 0, "capacity must be positive");
        Self {
            inner: VecDeque::with_capacity(capacity),
            capacity,
        }
    }

    pub fn push(&mut self, value: T) -> Option<T> {
        let evicted = if self.inner.len() == self.capacity {
            self.inner.pop_front()
        } else {
            None
        };
        self.inner.push_back(value);
        evicted
    }

    pub fn iter(&self) -> impl Iterator<Item = &T> {
        self.inner.iter()
    }

    pub fn len(&self) -> usize {
        self.inner.len()
    }

    pub fn is_full(&self) -> bool {
        self.inner.len() == self.capacity
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn evicts_oldest_when_full() {
        let mut rb = RingBuffer::new(3);
        for n in 1..=4 {
            let _ = rb.push(n);
        }
        let collected: Vec<_> = rb.iter().copied().collect();
        assert_eq!(collected, vec![2, 3, 4]);
    }

    #[test]
    fn returns_evicted_value() {
        let mut rb = RingBuffer::new(2);
        assert_eq!(rb.push("a"), None);
        assert_eq!(rb.push("b"), None);
        assert_eq!(rb.push("c"), Some("a"));
    }
}
