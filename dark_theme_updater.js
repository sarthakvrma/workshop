const fs = require('fs');
const path = require('path');

const directories = [
  'd:\\anitgravity\\src\\pages\\admin',
  'd:\\anitgravity\\src\\pages\\teacher',
  'd:\\anitgravity\\src\\pages\\student'
];

function processDirectory(dir) {
  const files = fs.readdirSync(dir);
  
  files.forEach(file => {
    const fullPath = path.join(dir, file);
    if (fs.statSync(fullPath).isDirectory()) {
      processDirectory(fullPath);
    } else if (fullPath.endsWith('.jsx')) {
      let content = fs.readFileSync(fullPath, 'utf8');
      
      // Perform dark theme replacements
      content = content.replace(/bg-white/g, 'bg-[#1e293b]');
      content = content.replace(/border-gray-100/g, 'border-gray-800');
      content = content.replace(/border-white/g, 'border-gray-800');
      content = content.replace(/text-gray-800/g, 'text-white');
      content = content.replace(/text-gray-900/g, 'text-white');
      content = content.replace(/text-gray-600/g, 'text-gray-400');
      content = content.replace(/text-gray-500/g, 'text-gray-400');
      content = content.replace(/bg-gray-50/g, 'bg-gray-800');
      content = content.replace(/bg-gray-100/g, 'bg-gray-800');
      content = content.replace(/hover:bg-gray-100/g, 'hover:bg-gray-700');
      content = content.replace(/border-b\b(?! border-)/g, 'border-b border-gray-800'); // border-b without color
      content = content.replace(/bg-\[#f8fafc\]/g, 'bg-gray-900');
      content = content.replace(/bg-\[#EEF2FF\]/g, 'bg-gray-900');
      content = content.replace(/border-blue-100/g, 'border-gray-700');
      content = content.replace(/shadow-3d/g, 'shadow-lg');
      
      // Fix input borders and text colors
      content = content.replace(/className="border rounded-lg/g, 'className="border border-gray-700 bg-gray-900 text-white rounded-lg');
      
      // Admin dashboard specific:
      content = content.replace(/cursor=\{\{fill: '#f3f4f6'\}\}/g, "cursor={{fill: '#334155'}}");
      
      fs.writeFileSync(fullPath, content, 'utf8');
      console.log(`Updated ${file}`);
    }
  });
}

directories.forEach(dir => {
  if (fs.existsSync(dir)) {
    processDirectory(dir);
  }
});

console.log("Dark theme update complete.");
