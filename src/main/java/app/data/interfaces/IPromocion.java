package app.data.interfaces;

import java.util.List;
import app.modelos.Promocion;

public interface IPromocion extends ICRUD<Promocion> {
	public List<Promocion> listarFiltrado(String categoria, String ubicacion);
}
