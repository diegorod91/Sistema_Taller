using BOL.Entidades;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Utilities;

namespace BOL.Controladoras
{
    internal class CRegistro_Movimientos
    {
        internal static int ActualizarEstado(string xmlDoc, string xmlUsr)
        {
            // Ejecuta el procedimiento almacenado pasando los XMLs mapeados en el EDMX
            int respuesta = DAO.Current.RegistroMovimiento_CambiarEstado(xmlDoc, xmlUsr).FirstOrDefault() ?? 0;

            return respuesta;
        }

        internal static Registro_Movimientos GetById(int idOrden)
        {
            var response = (from o in DAO.Current.Registro_Movimientos.Include("TipoOperacion").Include("Cliente")
                            .Include("Estado")
                            .Include("Equipo_Orden.Revision_Equipo.Catalogo_PuntoRevision")
                            where o.Id == idOrden
                            select o).FirstOrDefault();
            return response;
        }

        internal static List<Registro_Movimientos> GetListadoOrdenes()
        {
            var response = (from o in DAO.Current.Registro_Movimientos.Include("TipoOperacion").Include("Cliente")
                            .Include("Estado").Include("TipoOperacion")
                            .Include("Equipo_Orden.Revision_Equipo.Catalogo_PuntoRevision")
                            select o).ToList();
            return response;

        }

        internal static int RegistroMovimiento_Update(Registro_Movimientos registro_Movimientos, Utilities.LoginXML usuario)
        {
            int response = DAO.Current.RegistroMovimiento_Update(registro_Movimientos.Serialize(), usuario.Serialize()).FirstOrDefault() ?? 0;
            return response;
        }

        internal static int RegistroMovimiento_UpdateConFallaReportada(Registro_Movimientos movimiento,
            string fallaReportada, Utilities.LoginXML usuario)
        {
            var db = DAO.Current;
            using (var tx = db.Database.BeginTransaction())
            {
                try
                {
                    int respuesta = db.RegistroMovimiento_Update(movimiento.Serialize(), usuario.Serialize()).FirstOrDefault() ?? 0;
                    if (respuesta <= 0)
                    {
                        tx.Rollback();
                        return respuesta;
                    }

                    var equipo = db.Equipo_Orden.FirstOrDefault(e => e.IdRegistroMovimiento == movimiento.Id);
                    if (equipo == null)
                    {
                        equipo = new Equipo_Orden
                        {
                            IdRegistroMovimiento = movimiento.Id,
                            FechaAlta = DateTime.Now
                        };
                        db.Equipo_Orden.Add(equipo);
                    }
                    equipo.FallaReportada = fallaReportada;
                    db.SaveChanges();

                    tx.Commit();
                    return respuesta;
                }
                catch
                {
                    tx.Rollback();
                    throw;
                }
            }
        }
        internal static int RegistroMovimiento_Save(Registro_Movimientos registro_Movimientos, Utilities.LoginXML usuario)
        {
            int response = DAO.Current.RegistroMovimiento_Save(registro_Movimientos.Serialize(), usuario.Serialize()).FirstOrDefault() ?? 0;
            return response;
        }

        internal static int RegistroMovimiento_SaveConEquipo(Registro_Movimientos movimiento, Equipo_Orden equipo,
            List<Revision_Equipo> revisiones, Utilities.LoginXML usuario)
        {
            var db = DAO.Current;
            using (var tx = db.Database.BeginTransaction())
            {
                try
                {
                    int idOrden = db.RegistroMovimiento_Save(movimiento.Serialize(), usuario.Serialize()).FirstOrDefault() ?? 0;
                    if (idOrden <= 0) return idOrden;

                    equipo.IdRegistroMovimiento = idOrden;
                    db.Equipo_Orden.Add(equipo);
                    db.SaveChanges();

                    if (revisiones != null)
                    {
                        foreach (var revision in revisiones)
                            revision.IdEquipoOrden = equipo.Id;
                        db.Revision_Equipo.AddRange(revisiones);
                        db.SaveChanges();
                    }

                    tx.Commit();
                    return idOrden;
                }
                catch
                {
                    tx.Rollback();
                    throw;
                }
            }
        }

        internal static List<Catalogo_PuntoRevision> GetPuntosRevision()
        {
            return DAO.Current.Catalogo_PuntoRevision.Where(x => x.Activo).OrderBy(x => x.Orden).ToList();
        }
    }
}
