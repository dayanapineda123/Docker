// Este script se ejecuta durante la inicialización (solo la primera vez que arranca el contenedor).
// Crea un usuario de aplicación con permisos sobre la base de datos 'mydb' y añade un documento de ejemplo.

const dbName = 'mydb';
const appUser = 'appuser';
const appPass = 'apppassword';

print('Initializing database:', dbName);

// Usamos el 'db' global que apunta a 'test' por defecto; cambiamos a la DB objetivo.
const mydb = db.getSiblingDB(dbName);

// Crear usuario de aplicación con rol readWrite en la base de datos mydb
try {
  mydb.createUser({
    user: appUser,
    pwd: appPass,
    roles: [{ role: 'readWrite', db: dbName }]
  });
  print('Created user:', appUser);
} catch (e) {
  print('User creation error (maybe already exists):', e);
}

// Crear colección y agregar documentos de ejemplo
try {
  mydb.items.insertMany([
    { name: 'prueba', value: 10, createdAt: new Date() },
    { name: 'otro', value: 42, createdAt: new Date() }
  ]);
  print('Inserted example documents into mydb.items');
} catch (e) {
  print('Insert error (maybe already initialized):', e);
}