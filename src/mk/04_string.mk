#
# String
#

# $(call slugify,string)
# --------------------------------
# Example:
#   $(call slugify,Hello World! 123) -> hello-world-123
slugify = $(shell printf '%s\n' $(call _string-quote,$(1)) | tr '[:upper:]' '[:lower:]' | tr -cs '[:alnum:]' '-' | sed 's/^-//;s/-$$//')

# $(call truncate,string,length)
# --------------------------------
# Example:
#   $(call truncate,Hello World,5) -> Hello
truncate = $(shell printf '%s\n' $(call _string-quote,$(1)) | cut -c1-$(call _string-quote,$(2)))

_string-padding = $(shell value=$(call _string-quote,$(1)); \
	printf -v padded '%*s' $(call _string-quote,$(2)) "$$value"; \
	printf '%s' "$${padded%"$$value"}" | tr ' ' $(call _string-quote,$(3)))

# $(call pad-left,string,length,char)
# --------------------------------
# Example:
#   $(call pad-left,42,5,0) -> 00042
pad-left = $(call _string-padding,$(1),$(2),$(3))$(1)

# $(call pad-right,string,length,char)
# --------------------------------
# Example:
#   $(call pad-right,42,5,0) -> 42000
pad-right = $(1)$(call _string-padding,$(1),$(2),$(3))
