NVCC ?= nvcc
NVCCFLAGS ?= -O3
CPPFLAGS ?=
LDFLAGS ?=

all:
	$(NVCC) $(NVCCFLAGS) $(CPPFLAGS) ${CUFILES} -I${PATH_TO_UTILS} -o ${EXECUTABLE} $(LDFLAGS)
clean:
	rm -f *~ *.exe
