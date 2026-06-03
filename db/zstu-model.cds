namespace zstu;
using { managed } from '@sap/cds/common';

entity student : managed {
  key id : Integer;
  name : String(100);
  age : Integer;
  grade : String(10);
}