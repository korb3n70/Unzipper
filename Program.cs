using System;
using System.Windows.Forms;

namespace EstrattoreZipAvanzato
{
    internal static class Program
    {
        [STAThread]
        static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            Application.Run(new MainForm()); // avvia il form principale
        }
    }
}

