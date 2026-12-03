三者差異在於「換行字元如何處理」和「找幾次」。

用法 | . 與 [^...] 是否匹配換行	| ^、$ 位置 | 匹配次數
regexp
匹配
只代表整個字串的開頭與結尾
只找第一個

regexp -line
不匹配
代表每一行的開頭與結尾
只找第一個

regexp -all -line
不匹配	代表每一行的開頭與結尾
找全部,回傳匹配次數

-line 等同同時指定 -linestop 與 -lineanchor。


範例:
set text "apple 1\nbanana 2\ncherry 3"
# 1. 預設:^ 只對應字串開頭,只找第一個
regexp {^(\w+) (\d)$} $text m a b
# 回傳 0。$ 只在字串最後,整串不符合

regexp {^(\w+)} $text m
# m = apple

# 2. -line:每行都可作為 ^ 與 $ 的位置,但只回傳第一個匹配
regexp -line {^(\w+) (\d)$} $text m a b
# 回傳 1,m = "apple 1", a = apple, b = 1

# 3. -all -line:每一行都比對
regexp -all -line {^(\w+) (\d)$} $text m a b
# 回傳 3(匹配次數)
# m, a, b 只保存最後一次匹配:cherry 3
要取得所有匹配的內容,加上 -inline:

regexp -all -line -inline {^(\w+) (\d)$} $text
# {apple 1} apple 1 {banana 2} banana 2 {cherry 3} cherry 3
使用 -inline 時不能指定匹配變數,結果以清單形式回傳,每次匹配包含整體匹配與各個括號群組。

另外還有只指定其中一項的選項:-linestop 只改變 . 的行為,-lineanchor 只改變 ^、$ 的行為。
