namespace RemObjects.Elements.Tensors;

// The previous compiler can still bootstrap Echoes without tensor syntax.
// Build with tensor support to publish a single shared CLR identity for each
// descriptor and each fixed-size numeric block.
{$IF ELEMENTS_TENSORS}
type
  // Sequential fields give an inline buffer with no array header. A pair
  // doubles its child's size. An odd block appends one primitive element.
  // The compiler builds one generic level per bit in the element count.
  [System.Runtime.InteropServices.StructLayout(System.Runtime.InteropServices.LayoutKind.Sequential)]
  TensorUnit<T> = public record
  public
    field First: T;
  end;

  [System.Runtime.InteropServices.StructLayout(System.Runtime.InteropServices.LayoutKind.Sequential)]
  TensorPair<T> = public record
  public
    field First: T;
    field Second: T;
  end;

  [System.Runtime.InteropServices.StructLayout(System.Runtime.InteropServices.LayoutKind.Sequential)]
  TensorOdd<T, U> = public record
  public
    field First: T;
    field Second: T;
    field Last: U;
  end;

  // The dimension parameter is only a type tag. Distinct shapes with an
  // equal byte count must still have distinct CLR overload signatures.
  [System.Runtime.InteropServices.StructLayout(System.Runtime.InteropServices.LayoutKind.Sequential)]
  TensorAxis<TDimension, TValue> = public record
  public
    field First: TValue;
  end;

  // EMBED_TENSOR_RUNTIME supplies these classes from the compiler's own
  // numeric implementation. Use their ordinary CLR names so an older
  // bootstrap compiler can parse this file even in an inactive branch.
  TensorViews = public static class
  public
    class method View(aBuffer: not nullable array of Single; params aShape: array of Integer): not nullable TensorSingle;
    begin
      exit TensorSingle.View(aBuffer, clone(aShape));
    end;

    class method View(aBuffer: not nullable array of Double; params aShape: array of Integer): not nullable TensorDouble;
    begin
      exit TensorDouble.View(aBuffer, clone(aShape));
    end;
  end;
{$ENDIF}

end.
