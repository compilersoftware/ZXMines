# ZXMines: Makefile principal (flujo Docker).
#
#   make        -> TAP, TZX y DSK
#   make tap    -> artifacts/zxmines.tap (src/zxmines.bas tokenizado con bas2tap)
#   make tzx    -> artifacts/zxmines.tzx (los mismos bloques que el TAP, con pausas)
#   make dsk    -> artifacts/zxmines.dsk (disco +3 con el programa como DISK, que carga
#                  la opción "Loader" del menú)
#   make image  -> reconstruye la imagen del contenedor (si cambió el Dockerfile)
#   make clean  -> borra build/ y los artefactos
#
# Todo el trabajo (bas2tap, iDSK y los scripts de tools/) corre dentro del contenedor; las fuentes del host se montan en /work.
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
PY      ?= python3
TAP2TZX := tools/tap2tzx.py
TAP2DSK := tools/tap2dsk.py

NAME  := zxmines
SRC   := src/$(NAME).bas
BUILD := build
OUT   := artifacts

TARGET_TAP  := $(OUT)/$(NAME).tap
TARGET_TZX  := $(OUT)/$(NAME).tzx
TARGET_DSK  := $(OUT)/$(NAME).dsk
IMAGE_STAMP := $(BUILD)/.image

.PHONY: all tap tzx dsk image clean

all: tap tzx dsk
tap: $(TARGET_TAP)
tzx: $(TARGET_TZX)
dsk: $(TARGET_DSK)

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

# El TZX y el DSK salen del TAP: el DSK lleva el programa ya tokenizado por bas2tap,
# con el mismo autoarranque.
$(TARGET_TZX): $(TARGET_TAP) $(TAP2TZX) | $(IMAGE_STAMP)
	$(DOCKER_RUN) $(IMAGE_REF) $(PY) $(TAP2TZX) $< $@

$(TARGET_DSK): $(TARGET_TAP) $(TAP2DSK) | $(IMAGE_STAMP)
	$(DOCKER_RUN) $(IMAGE_REF) $(PY) $(TAP2DSK) $< $@

clean:
	rm -rf $(BUILD) $(OUT)
