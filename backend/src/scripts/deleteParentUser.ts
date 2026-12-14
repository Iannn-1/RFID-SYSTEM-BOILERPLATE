import { sequelize } from '../config/database';
import User from '../models/User';

/**
 * Script to delete a parent user by email
 * Usage: npx ts-node src/scripts/deleteParentUser.ts
 */

async function deleteParentUser() {
  const emailToDelete = 'iansalva420@gmail.com';

  try {
    // Connect to database
    await sequelize.authenticate();
    console.log('✓ Database connected');

    // Find the user first
    const user = await User.findOne({ where: { email: emailToDelete } });

    if (!user) {
      console.log(`✗ User with email "${emailToDelete}" not found`);
      process.exit(0);
    }

    console.log(`Found user: ${user.name} (${user.email}) - ID: ${user.id}`);

    // Confirm deletion
    const readline = await import('readline');
    const rl = readline.createInterface({
      input: process.stdin,
      output: process.stdout,
    });

    rl.question(
      `Are you sure you want to delete this user? This action cannot be undone. (yes/no): `,
      async (answer) => {
        if (answer.toLowerCase() === 'yes') {
          await user.destroy();
          console.log(`✓ User "${emailToDelete}" has been successfully deleted`);
          console.log('The email is now available for new registration');
        } else {
          console.log('✗ Deletion cancelled');
        }
        rl.close();
        process.exit(0);
      }
    );
  } catch (error) {
    console.error('✗ Error:', error);
    process.exit(1);
  }
}

deleteParentUser();
