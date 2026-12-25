(ns receipt-summary
  (:require [clojure.java.io :as io]
            [jsonista.core :as json]
            [malli.core :as m]
            [malli.transform :as mt])
  (:import [com.fasterxml.jackson.databind DeserializationFeature ObjectMapper]
           [java.io BufferedWriter PrintWriter]
           [java.util HashMap Map$Entry]))

(set! *warn-on-reflection* true)

(def ^ObjectMapper json-mapper
  (doto (json/object-mapper)
    (.enable DeserializationFeature/FAIL_ON_TRAILING_TOKENS)))

(def nonnegative-long [:int {:min 0 :max Long/MAX_VALUE}])

(def product-schema
  [:map
   ["id" nonnegative-long]
   ["name" :string]])

(def item-schema
  [:map
   ["product_id" nonnegative-long]
   ["quantity" nonnegative-long]
   ["line_total_cents" nonnegative-long]])

(def receipt-schema
  [:map
   ["currency" :string]
   ["items" [:vector item-schema]]])

(def json-transformer
  (mt/transformer (mt/strip-extra-keys-transformer) (mt/json-transformer)))

(def decode-product (m/coercer product-schema json-transformer))
(def decode-receipt (m/coercer receipt-schema json-transformer))

(deftype Totals [^String name ^longs counts])

(defn- read-jsonl! [file decode visit]
  (with-open [reader (io/reader file :encoding "UTF-8" :buffer-size (* 128 1024))]
    (run! (fn [^String line] (visit (decode (json/read-value line json-mapper))))
          (line-seq reader))))

(defn- load-catalog ^HashMap [file]
  (let [products (HashMap.)]
    (read-jsonl! file decode-product
      (fn [{:strs [id name]}]
        (.put products (long id) name)))
    products))

(defn- product-name ^String [^HashMap products id]
  (or (.get products id)
      (throw (ex-info "Unknown product_id" {:product-id id}))))

(defn- totals-for-currency ^HashMap [^HashMap sales currency]
  (or (.get sales currency)
      (let [totals (HashMap.)]
        (.put sales currency totals)
        totals)))

(defn- add-item! [^HashMap products ^HashMap totals join-at-end?
                  {:strs [product_id quantity line_total_cents]}]
  (let [id (long product_id)
        name (when-not join-at-end? (product-name products id))
        ^Totals total (or (.get totals id)
                          (let [total (Totals. name (long-array 2))]
                            (.put totals id total)
                            total))
        ^longs counts (.-counts total)]
    (aset-long counts 0 (+ (aget counts 0) (long quantity)))
    (aset-long counts 1 (+ (aget counts 1) (long line_total_cents)))))

(defn- summarize ^HashMap [file ^HashMap products join-at-end?]
  (let [sales (HashMap.)]
    (read-jsonl! file decode-receipt
      (fn [{:strs [items currency]}]
        (when (seq items)
          (let [totals (totals-for-currency sales currency)]
            (doseq [item items]
              (add-item! products totals join-at-end? item))))))
    sales))

(defn- summary-rows [^HashMap products ^HashMap sales]
  (sort-by (juxt first second)
    (for [^Map$Entry group (.entrySet sales)
          ^Map$Entry product (.entrySet ^HashMap (.getValue group))
          :let [id (.getKey product)
                ^Totals total (.getValue product)]]
      [id (.getKey group) (or (.-name total) (product-name products id)) (.-counts total)])))

(defn- write-summary! [rows]
  (let [writer (BufferedWriter. *out* (* 128 1024))]
    (.write writer "\nProduct totals:\n")
    (doseq [[_ currency name ^longs counts] rows]
      (.write writer (str "  " name " | " (aget counts 0) " units | "
                          (aget counts 1) " " currency " cents\n")))
    (.flush writer)
    (when (and (instance? PrintWriter *out*) (.checkError ^PrintWriter *out*))
      (throw (ex-info "Could not write summary" {})))))

(defn -main [& [directory mode]]
  (when-not (contains? #{nil "--join-at-end"} mode)
    (throw (ex-info "Usage: receipt-summary [data-directory] [--join-at-end]" {:mode mode})))
  (let [directory (or directory "data")
        products (load-catalog (io/file directory "products.jsonl"))
        sales (summarize (io/file directory "receipts.jsonl") products (= mode "--join-at-end"))]
    (write-summary! (summary-rows products sales))))
