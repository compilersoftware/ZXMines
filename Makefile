# ZXMines: Makefile principal (flujo Docker).
#
#   make        -> artifacts/zxmines.tap (src/zxmines.bas tokenizado con bas2tap)
#   make image  -> reconstruye la imagen del contenedor (si cambió el Dockerfile)
#   make clean  -> borra build/ y los artefactos
#
# bas2tap corre dentro del contenedor; las fuentes del host se montan en /work.
# -a1: autoarranque en la línea 1; -s: nombre del programa en la cabecera de la cinta.

DOCKER     ?= docker
IMAGE      ?= zxmines-builder
IMAGE_TAG  ?= latest
IMAGE_REF  := $(IMAGE):$(IMAGE_TAG)

DOCKER_RUN = $(DOCKER) run --rm \
	--user "$$(id -u):$$(id -g)" \
	--volume "$(CURDIR):/work" \
	--workdir /work

BAS2TAP ?= bas2tap

NAME  := zxmines
SRC   := src/$(NAME).bas
BUILD := build
OUT   := artifacts

TARGET_TAP  := $(OUT)/$(NAME).tap
IMAGE_STAMP := $(BUILD)/.image

.PHONY: all tap image clean

all: tap
tap: $(TARGET_TAP)

# Reutiliza la imagen ya construida; solo reconstruye si cambió el Dockerfile.
$(IMAGE_STAMP): Dockerfile | $(BUILD)
	$(DOCKER) build -t $(IMAGE_REF) .
	touch $@

image: $(IMAGE_STAMP)

$(BUILD) $(OUT):
	mkdir -p $@

# bas2tap avisa de cada línea vacía del listado ("empty ASCII line"); se filtran esos avisos.
# Se genera en build/ (bas2tap fuerza la extensión .tap, así que no admite un temporal
# zxmines.tap.tmp) para que un fallo no deje un TAP a medias en artifacts/.
$(TARGET_TAP): $(SRC) | $(OUT) $(IMAGE_STAMP)
	@$(DOCKER_RUN) $(IMAGE_REF) $(BAS2TAP) -a1 -s$(NAME) $< $(BUILD)/$(NAME).tap > $(BUILD)/bas2tap.log 2>&1; \
	status=$$?; grep -v "empty ASCII" $(BUILD)/bas2tap.log; \
	if [ $$status -ne 0 ]; then rm -f $(BUILD)/$(NAME).tap; exit $$status; fi
	mv $(BUILD)/$(NAME).tap $@

clean:
	rm -rf $(BUILD) $(OUT)
