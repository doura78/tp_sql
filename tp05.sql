a) SELECT * FROM article ORDER BY DESIGNATION ASC;

b) SELECT * FROM article ORDER BY prix DESC;

c) SELECT * FROM article 
WHERE DESIGNATION like '%boulon%'
ORDER BY prix ASC;

d) SELECT * FROM article 
WHERE DESIGNATION like '%sachet%';

e) SELECT * FROM article WHERE LOWER(designation) LIKE LOWER('%sachet%');

f)SELECT PRIX, ID_FOU
FROM article
INNER JOIN fournisseur on article.id_fou = id_fou
ORDER BY ID_FOU ASC, prix DESC;

g) SELECT * 
FROM fournisseur
INNER JOIN article on fournisseur.id = article.ID_FOU
WHERE ID_FOU = 3;

h) SELECT id_fou, avg(article.PRIX) 
from fournisseur, article
where fournisseur.id = article.ID_FOU
AND fournisseur.id = 3;

i) SELECT id_fou, avg(article.PRIX) 
from fournisseur, article
where fournisseur.id = article.ID_FOU
group by id_fou;

SELECT fournisseur.id, AVG(article.prix) AS moyenne_prix
FROM fournisseur
INNER JOIN article ON fournisseur.id = article.ID_FOU
GROUP BY fournisseur.id;

j) SELECT * FROM bon
where date_cmde BETWEEN '2019/03/01' AND '2019/04/05' 
AND HOUR (date_cmde) < 12;

k) SELECT *
FROM bon
INNER JOIN compo ON bon.id = compo.id_bon
INNER JOIN article ON article.id = compo.id_art
INNER JOIN fournisseur ON fournisseur.id = bon.id_fou
WHERE article.designation LIKE '%boulon%'

l) SELECT *
FROM bon
INNER JOIN compo ON bon.id = compo.id_bon
INNER JOIN article ON article.id = compo.id_art
INNER JOIN fournisseur ON fournisseur.id = bon.id_fou
WHERE article.designation LIKE '%boulon%'
ORDER BY fournisseur.nom;

m) SELECT compo.ID_BON, sum(article.PRIX * compo.QTE) FROM compo
INNER JOIN article on article.ID = compo.ID_ART
group by compo.ID_BON;

n) SELECT compo.ID_BON, COUNT(*) FROM compo
group by compo.ID_BON;

o) 





