// Test Script Virtual Functions Module Header
import void TestScriptVirtualFuncs();
import int GetTestScriptVirtualFuncsCount();

managed struct BaseVirtualType
{
  // Appends a tag to the string
  import overridable String VF(String s);
  // Appends a tag to the string and then calls F_CallVF (which calls VF)
  import overridable String VF_CallF(String s);
  
  // Appends a tag to the string and then calls VF_public
  import String F_CallVF(String s);
  
  int dummy; // must have data to be able to call 'new'
};

managed struct ChildVirtualType extends BaseVirtualType
{
  // Appends a tag to the string
  import override String VF(String s);
  // Appends a tag to the string and then calls F_CallVF (which calls VF)
  import override String VF_CallF(String s);
};

managed struct ChildVirtualTypeCallsBase extends BaseVirtualType
{
  // Appends a tag to the string and then calls base.VF
  import override String VF(String s);
  // Appends a tag to the string and then calls base.VF_CallF (which calls F_CallVF, which calls VF)
  import override String VF_CallF(String s);
};

import BaseVirtualType* RoomVirtualChildObject;

managed struct BaseWithAttribute
{
  import overridable attribute int Attrib;
  
  int _value;
};

managed struct ChildWithAttribute extends BaseWithAttribute
{
  import override attribute int Attrib;
};

managed struct ChildCallBaseWithAttribute extends BaseWithAttribute
{
  import override attribute int Attrib;
};
