const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function main() {
  console.log('Start seeding...');
  
  const user1 = await prisma.user.upsert({
    where: { userId: 'user_001' },
    update: {},
    create: {
      id: 'uuid-user-001', // You can use a real UUID generator here if preferred
      userId: 'user_001',
      name: 'Alice Smith',
      password: 'hashed_password_123',
      email: 'alice@example.com',
      phoneNumber: '1234567890',
      updatedAt: new Date(),
    },
  });

  const user2 = await prisma.user.upsert({
    where: { userId: 'user_002' },
    update: {},
    create: {
      id: 'uuid-user-002',
      userId: 'user_002',
      name: 'Bob Jones',
      password: 'hashed_password_456',
      email: 'bob@example.com',
      weekOff: 'Saturday',
      updatedAt: new Date(),
    },
  });

  console.log(`Created users: ${user1.name} and ${user2.name}`);
  console.log('Seeding finished.');
}

main()
  .then(async () => {
    await prisma.$disconnect();
  })
  .catch(async (e) => {
    console.error(e);
    await prisma.$disconnect();
    process.exit(1);
  });
