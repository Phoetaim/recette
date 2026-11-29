CREATE TABLE recipeTypes(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  color INTEGER,
  UNIQUE(name)
);

ALTER TABLE recipes ADD COLUMN isVegetarian INTEGER NOT NULL DEFAULT 1;
ALTER TABLE recipes ADD COLUMN type INTEGER DEFAULT 2;

UPDATE recipes
    SET isVegetarian = 0
    WHERE id IN (
        SELECT DISTINCT R.recipeId
        FROM recipesIngredientsWithQuantity R
            JOIN ingredientWithQuantity IWQ ON IWQ.id = R.ingredientWithQuantityId
            JOIN ingredients I ON i.id = IWQ.ingredientId
        WHERE I.type IN (2, 3, 4)
);