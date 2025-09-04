.PHONY: all clean dir run

OUTPUT 	:= build
EXE	:= $(OUTPUT)/render.exe	
FLAGS	:= -Werror -lopengl32 -lgdi32 -I.\dependencies\

TIGR	:= dependencies/tigr/tigr.c
TIGROBJ	:= $(OUTPUT)/obj/tigr.o

SRCDIR 	:= src
OBJDIR 	:= $(OUTPUT)/obj

SRCFILES := $(wildcard $(SRCDIR)/*.c)
OBJFILES := $(patsubst $(SRCDIR)/%.c, $(OBJDIR)/%.o, $(SRCFILES))

all: $(EXE)

clean:
	@rmdir /s /q $(OUTPUT)

dir:
	@mkdir build
	@mkdir build\obj

run: $(EXE)
	@$(EXE)

# Link object files into executable
$(EXE): $(OBJFILES) $(TIGROBJ)
	@echo Linking: $(EXE)
	@gcc $^ $(FLAGS) -o $@ 

# Compile source files
$(OBJDIR)/%.o: $(SRCDIR)/%.c $(TIGR)
	@echo Compiling: $<
	@gcc -c $< $(FLAGS) -o $@ 
