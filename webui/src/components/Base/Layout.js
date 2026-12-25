import React from 'react';
import { Helmet } from 'react-helmet';

export default function Layout({ children }) {
  return (
    <>
      <Helmet>
        <title>EU-5G-Core</title>
      </Helmet>
      {children}
    </>
  );
}
