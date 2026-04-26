const fs = require('fs');
const path = require('path');

const publicFiles = [
  'd:\\anitgravity\\src\\pages\\public\\LoginPage.jsx',
  'd:\\anitgravity\\src\\pages\\public\\RegisterStudent.jsx',
  'd:\\anitgravity\\src\\pages\\public\\RegisterTeacher.jsx',
  'd:\\anitgravity\\src\\pages\\public\\AboutPage.jsx'
];

publicFiles.forEach(fullPath => {
  if (fs.existsSync(fullPath)) {
    let content = fs.readFileSync(fullPath, 'utf8');
    
    // Tokyo Night transformations
    content = content.replace(/bg-\[#0f172a\]/g, 'bg-[#1a1b26]');
    content = content.replace(/bg-\[#1e293b\]/g, 'bg-[#1f2335]');
    content = content.replace(/border-gray-800/g, 'border-[#292e42]');
    content = content.replace(/border-gray-700/g, 'border-[#292e42]');
    content = content.replace(/bg-gray-900/g, 'bg-[#1a1b26]');
    content = content.replace(/bg-blue-600/g, 'bg-[#7aa2f7]');
    content = content.replace(/hover:bg-blue-700/g, 'hover:bg-[#8eb0f8]');
    content = content.replace(/text-blue-500/g, 'text-[#7aa2f7]');
    content = content.replace(/text-white font-bold py-3.5/g, 'text-[#1a1b26] font-bold py-3.5');
    
    // Some specific register blocks
    content = content.replace(/bg-\[#334155\]/g, 'bg-[#1f2335]');
    
    fs.writeFileSync(fullPath, content, 'utf8');
    console.log(`Updated ${path.basename(fullPath)}`);
  }
});
