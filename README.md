# Echoes.dll

`Echoes.dll` is a small library that can be optionally used in Elements projects for the .NET platform to support the `Dynamic` type.

`Echoes.dll` ships precompiled with the [Elements](http://elementscompiler.com). Should you need to add a reference to it to your project, you can do so via the [Add References](http://docs.elementscompiler.com/Projects/References) dialog in Fire or Visual Studio, where the `Echoes.dll.` library should show automatically.

`Echoes.dll` used to be called `Remobjects.Elements.Dynamic.dll`.

The code for this library is open source and available under a liberal license. We appreciate contributions.

## Sharing tensors across assemblies

Build each library and its caller with a tensor-aware Elements compiler
and a reference to the same build of `Echoes.dll`. A dynamic tensor can
share a managed array directly. For example, in Oxygene with
`RemObjects.Elements.Tensors` in scope,

```pascal
var lSamples := new Single[10];
var lFrames := TensorViews.View(lSamples, 2, 5);
lFrames[1, 3] := 7;
// lSamples[8] is now 7.
```

`View` retains the numeric array and takes a private copy of the dimensions.
Use the same overload with a Double array for double precision. Static
tensors use sequential generic records chosen by the compiler. Their
values remain inline, and assignment copies the numbers.

The Elements build uses an older compiler for the bootstrap pass. The
final build with a tensor-aware compiler supplies the tensor classes using
`EMBED_TENSOR_RUNTIME` and enables the shared storage declarations.
A bootstrap DLL alone cannot supply these types.

## See Also

* [RemObjects Elements Homepage](http://www.elementscompiler.com/)
* [RemObjects Elements Docs](http://docs.elementscompiler.com/)
* [Dynamic Type API Reference](http://docs.elementscompiler.com/API/StandardTypes/Dynamic/) on docs.elementscompiler.com
