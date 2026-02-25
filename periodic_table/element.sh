#!/bin/bash
# Commit 5: Added comment for project completion
# Final version - all tests passing February 2025

PSQL="psql --username=freecodecamp --dbname=periodic_table --tuples-only --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Get the row as pipe-separated string
ELEMENT=$($PSQL "
  SELECT e.atomic_number, e.name, e.symbol, t.type,
         p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
  FROM elements e
  INNER JOIN properties p USING(atomic_number)
  INNER JOIN types t USING(type_id)
  WHERE e.atomic_number::TEXT = '$1'
     OR UPPER(e.symbol) = UPPER('$1')
     OR UPPER(e.name) = UPPER('$1')
  LIMIT 1
")

if [[ -z "$ELEMENT" ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Split on pipe, no extra spaces expected
IFS='|' read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELT BOIL <<< "$ELEMENT"

# Trim whitespace just in case
ATOMIC_NUMBER=$(echo "$ATOMIC_NUMBER" | xargs)
NAME=$(echo "$NAME" | xargs)
SYMBOL=$(echo "$SYMBOL" | xargs)
TYPE=$(echo "$TYPE" | xargs)
MASS=$(echo "$MASS" | xargs)
MELT=$(echo "$MELT" | xargs)
BOIL=$(echo "$BOIL" | xargs)

# Final output - exact format required
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
