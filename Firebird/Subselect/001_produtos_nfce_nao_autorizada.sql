/*
  Data: 17/12/2026
  Banco: Firebird
  Assunto: Subselect correlacionado com INNER JOIN

  Objetivo:
  Localizar produtos com determinada tributação
  presentes em NFC-e não autorizadas.

  Aprendizado:
  Utilizar uma subconsulta correlacionada,
  relacionando produto e empresa.
*/

SELECT *
FROM produtos
WHERE produtos.tributacao = '004'
  AND produtos.produto IN (
      SELECT itens_nfce.produto
      FROM itens_nfce
      INNER JOIN nfce
          ON nfce.numero = itens_nfce.numero
         AND nfce.empresa = itens_nfce.empresa
      WHERE itens_nfce.produto = produtos.produto
        AND itens_nfce.empresa = produtos.empresa
        AND nfce.situacao = 'N'
  );