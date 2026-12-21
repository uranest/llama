LLAMA ?= /tmp/llama.cpp
INC    := -I$(LLAMA)/include -I$(LLAMA)/ggml/include
LIB    := $(LLAMA)/build/bin

.PHONY: native clean

native:
	mkdir -p native
	cc -shared -fPIC -O2 native/abi.c $(INC) -L$(LIB) -lllama \
	  -Wl,-soname,libllamaura.so -Wl,-rpath,$(LIB) \
	  -o native/libllamaura.so

clean:
	rm -f native/libllamaura.so check
