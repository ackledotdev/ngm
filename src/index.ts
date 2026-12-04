#!/usr/bin/env node

import yargs from 'yargs';
import { hideBin } from 'yargs/helpers';

const args = hideBin(process.argv);

const cmd = yargs(args)
	.scriptName('ngm')
	.usage('$0 <command> [options]')
	.commandDir('commands', { extensions: ['ts', 'js'] })
	.help()
	.strict()
	// .recommendCommands()
	.alias('h', 'help')
	.alias('v', 'version');

await cmd.parse();
if (args.length === 0) process.stdout.write((await cmd.getHelp()) + '\n');
