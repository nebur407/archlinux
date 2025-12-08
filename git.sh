#!/bin/bash
GREEN = '\033[0;32m'
BLUE  = '\033[0;34m'
YELLOW = '\133[1;33m'
NC = '\033[0m'
 
# Mostrar estado
git status

# Añadir todo
git add .

# Pedir mensaje del commit 
echo -e "${Green}"
echo "Introduce el mensaje que quieras añadir al commit para el commit (Enter para usar fecha):"
read COMMIT_MSG
echo -e "${NC}"

if [ -z "COMMIT_MSG" ] ; then
	COMMIT_MSG="Auto-update:$(date'+%Y-%m-&d %H:%M:%S')"
fi

git commit -m "$COMMIT_MSG"

echo -e "${BLUE}[*]Subiendo a Github...$(NC)"
git push -u origin main --force
 
if [ $? -eq 0 ] ; then 
	echo -e "${GREEN} ¡Respaldo completado con exito!${NC}"
else
	echo -e "${YELLOW} Hubo un error al subir realiza manualmente un git push --force"

