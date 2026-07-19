(local {: format} string)

{
	:str-repeat string.rep
	:str-reverse string.reverse
	:byte string.byte
	:char string.char
	:str-find string.find
	:format format
	:printf (fn [fmt ...]
              (print (format fmt ...)))
	:lower string.lower
	:upper string.upper
	:sub string.sub
}
