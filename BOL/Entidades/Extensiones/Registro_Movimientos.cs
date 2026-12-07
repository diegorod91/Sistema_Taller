using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using BOL.Controladoras;
using Utilities;

namespace BOL.Entidades
{
    public partial class Registro_Movimientos
    {
        public int RegistroMovimiento_Save(LoginXML usuario)
        {
            return  CRegistro_Movimientos.RegistroMovimiento_Save(this, usuario);
        }
        public int RegistroMovimiento_SaveConEquipo(Equipo_Orden equipo, List<Revision_Equipo> revisiones, LoginXML usuario)
        {
            return CRegistro_Movimientos.RegistroMovimiento_SaveConEquipo(this, equipo, revisiones, usuario);
        }
        public int RegistroMovimiento_Update(LoginXML usuario)
        {
            return  CRegistro_Movimientos.RegistroMovimiento_Update(this, usuario);
        }
        public int RegistroMovimiento_UpdateConFallaReportada(string fallaReportada, LoginXML usuario)
        {
            return CRegistro_Movimientos.RegistroMovimiento_UpdateConFallaReportada(this, fallaReportada, usuario);
        }
        public static List<Registro_Movimientos> GetListadoOrdenes()
        {
            return CRegistro_Movimientos.GetListadoOrdenes();
        }

        public static Registro_Movimientos GetById(int idOrden)
        {
            return CRegistro_Movimientos.GetById(idOrden);
        }
        public static List<Catalogo_PuntoRevision> GetPuntosRevision()
        {
            return CRegistro_Movimientos.GetPuntosRevision();
        }

        public static int ActualizarEstado(string Orden, string  usuario)
        {
            return CRegistro_Movimientos.ActualizarEstado(Orden, usuario);
        }
    }
}
