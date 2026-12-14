
I)
    2) SELECT libelle, sum(recette) from livraison right join moto on id_moto=moto.id;
    3) SELECT ( sum(recette)-sum(carburant) ) as benefice , date_livraison from livraison group by date_livraison;
    4) SELECT id , (max(recette-carburant)) as rentable , date_livraison from livraison group by date_livraison; 
II ) 
    1) SELECT DISTINCT libele FROM livraison JOIN moto on id_moto = moto.id WHERE date_livraison > dateDebut and date_livraison < dateFin
    2) SELECT libele from moto where id not in (select id_moto from panne where (date_debut<dateDebut and) )
    -- dateDebut = le date recherche
    -- dateFin = le date recherche
    SELECT DISTINCT from panne group by id_moto where date_debut < dateDebut and date_fin > dateFin
