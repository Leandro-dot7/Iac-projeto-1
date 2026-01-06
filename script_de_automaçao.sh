#!/bin/bash


echo "Criado diretórios"

mkdir /publico 
mkdir /adm
mkdir /sec
mkdir /ven

echo "Criando os grupos de usuários"

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC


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

echo "Especificando as permissões..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Script finalizado!!"

