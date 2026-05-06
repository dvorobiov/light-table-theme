(ns light-table.demo
  "Tiny token-bucket rate limiter."
  (:require [clojure.core.async :as a]))

(def ^:const default-rate 10.0)
(def ^:dynamic *clock* (fn [] (System/currentTimeMillis)))

(defrecord Bucket [capacity rate tokens last-ts])

(defn make-bucket
  "Create a full bucket with the given capacity and refill rate (tokens/sec)."
  [capacity rate]
  (->Bucket capacity rate capacity (*clock*)))

(defn- refill
  "Add elapsed-time worth of tokens, capped at capacity."
  [{:keys [capacity rate tokens last-ts] :as bucket}]
  (let [now      (*clock*)
        elapsed  (/ (- now last-ts) 1000.0)
        refilled (min capacity (+ tokens (* rate elapsed)))]
    (assoc bucket :tokens refilled :last-ts now)))

(defn try-take!
  "Atomically consume one token from BUCKET-ATOM. Returns [new-bucket, allowed?]."
  [bucket-atom]
  (loop []
    (let [old (refill @bucket-atom)
          ok? (>= (:tokens old) 1.0)
          new (if ok? (update old :tokens dec) old)]
      (if (compare-and-set! bucket-atom @bucket-atom new)
        [new ok?]
        (recur)))))

(comment
  ;; quick smoke test
  (let [b (atom (make-bucket 5 default-rate))]
    (dotimes [_ 7]
      (let [[_ ok?] (try-take! b)]
        (println (if ok? "allowed" "denied")))
      (Thread/sleep 50))))
