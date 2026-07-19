(local {: class?} (require "utils"))

{:number? (fn [value]
            (= (type value) :number))
:string? (fn [value]
           (= (type value) :string))
:boolean? (fn [value]
           (= (type value) :boolean))
:fn? (fn [value]
           (= (type value) :function))
:table? (fn [value]
           (= (type value) :function))
:nil? (fn [value]
        (= value nil))
:pprint (require "pprint")
:true true
:false false
:symbol? (fn [value]
           (class? value :symbol)) }
