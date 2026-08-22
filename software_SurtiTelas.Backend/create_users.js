const bcrypt = require('bcryptjs');
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function createUsers() {
  const asesorHash = await bcrypt.hash('asesor123', 12);
  const domiciliarioHash = await bcrypt.hash('domiciliario123', 12);

  await prisma.user.upsert({
    where: { email: 'asesor@surtitelas.com' },
    update: {},
    create: {
      email: 'asesor@surtitelas.com',
      nombre: 'Ana Asesor',
      passwordHash: asesorHash,
      role: 'ASESOR',
      estado: 'ACTIVO',
    },
  });

  await prisma.user.upsert({
    where: { email: 'domiciliario@surtitelas.com' },
    update: {},
    create: {
      email: 'domiciliario@surtitelas.com',
      nombre: 'Maria Repartidor',
      passwordHash: domiciliarioHash,
      role: 'DOMICILIARIO',
      estado: 'ACTIVO',
    },
  });

  console.log('Asesor and domiciliario users created');
  await prisma.$disconnect();
}

createUsers().catch(e => {
  console.error(e);
  process.exit(1);
});
