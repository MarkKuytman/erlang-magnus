ERLC = erlc
SRC_DIR = base
EBIN_DIR = ebin

SOURCES = $(wildcard $(SRC_DIR)/*.erl)
BEAMS = $(SOURCES:$(SRC_DIR)/%.erl=$(EBIN_DIR)/%.beam)

all: $(EBIN_DIR) $(BEAMS)

$(EBIN_DIR):
	mkdir -p $(EBIN_DIR)

$(EBIN_DIR)/%.beam: $(SRC_DIR)/%.erl
	$(ERLC) -o $(EBIN_DIR) $<

clean:
	rm -rf $(EBIN_DIR)

.PHONY: all clean