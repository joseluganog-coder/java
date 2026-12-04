# DeepJava 2.0 — GA36
Envie os arquivos deste ZIP (inclusive .github) a um repositório GitHub e execute Actions > DeepJava 2.0 ARM32. Baixe DeepJava-2.0-GA36.

Copie ROOTFS/opt/deepjava2 para /opt/deepjava2 no cartão. Preserve /opt/deepos-java/runtime.tar.gz da versão anterior: o Java ARM32 existente é reutilizado. No es_systems.cfg, altere somente o comando Java de /opt/deepos-java/launch.sh para /opt/deepjava2/launch.sh (preserve os argumentos). Se necessário use /bin/sh antes do caminho do script para contornar permissões. Não substitua todo o XML. Reinicie e teste. Log: ROMS/java/deepjava2-log.txt. Para voltar, restaure o comando anterior.

O JAR AWT também é compilado, mas não integrado: requer ambiente gráfico compatível. Não é um fallback funcional garantido no KMS. O build usa o ramo devel do FreeJ2ME-Plus e registra o commit; não foi executado localmente. Não há ROMs. O código upstream GPL é incluído no artifact. Controles e compatibilidade de jogos precisam ser testados.
