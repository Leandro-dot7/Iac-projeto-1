#!/bin/bash


echo "Criando usuários do sistema..."

useradd carlos -c "Carlos" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_ADM
passwd carlos -e

useradd maria -c "Maria" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_ADM
passwd maria -e

useradd joao -c "Joao" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_ADM
passwd joao -e


useradd debora -c "Debora" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_VEN
passwd debora -e

useradd roberto -c "Roberto" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_VEN
passwd roberto -e

useradd sebastiana -c "Sebastiana" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_VEN
passwd sebastiana -e


useradd rogerio -c "Rogerio" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_SEC
passwd rogerio -e

useradd amanda -c "Amanda" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_SEC
passwd amanda -e

useradd josefina -c "Josefina" -s /bin/bash -m -p $(openssl passwd -6 123) -G GRP_SEC
passwd josefina -e

echo "Finalizado!!"


