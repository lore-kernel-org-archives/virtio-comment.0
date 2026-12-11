Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973748;
	b=DAv5hhqmHN4JPWLwWsNYuhD1qXJhEnL/zy4ERB1q0VxpJZzU1Irm+0kcqJKUxjz+Nx1s
	 H8hzRO5Tg77VPP1/9DDlPMn67pgnWdtfUbgb64E2eojk8nuxm6gslvu4jTLvUvNl/sLWa
	 X6jmWmCl9MzZXCBOQyQmhg7Y6bAzRC8YtxPA/+sFPSKc/Oz7A0elMLteeZpfkCPglQB+z
	 NSq5Ch0yq5rPxH91mexmSunMg4HYuAjQtm42xOj4OJV6AC6ghbnio1rxJ4HGtjXeU3RNJ
	 YFjTTa5xNI6yA0VXZBg+yfqn5QGxpdwTGI9Ei5NPNc6FkUa2h+a2mVrgnPoVH3ilVNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973748;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cMiMiLNoOIlPewxNfwl/fPN6lEF9zr2SD65H7RNYk3k=;
	b=PXiITwoxUem+rNblY4aYC1Jtp5bQqBeG6M3AtjyoCMldCNwqrNz0JhFO94IqC6PRj0zJ
	 cIYE+1UUshwaJd2cKB7XbkqeyFwNpOQxa0cFU8hgHUqQLTkQ6ZYk2n7fkk2OCXLQmHbLX
	 KD2Jq6b4fY7hS+khsRkygQOjkrtvzsWiPdgHvjxz4JQxjRm9AAuAqwsQeA2oweiinzAz3
	 wJWhdAnCfWE7lknjWq3pb178yZ8q3ZTaNB4ev6jnDK5I5aGdFr4gzYEfwnRicE7PeYnO/
	 vAyR55g2k/9FXnTF/Qwsufqz70aLx/aRJOV4iuSF5ITWpDezh0NMW3ncSyN0CEhHh8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Mq4n/F+t";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.20
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012020.outbound.protection.outlook.com [52.101.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6508606A33C
	for <virtio-comment@lists.linux.dev>; Fri, 11 Dec 2026 07:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6508606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mq4n/F+t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lvrYxHGbh8gbdUo5Qs1EcCXwW9imF/66OTju+sdFVxJCjBespVF8T24zmU+Ijb2+I0JmMeiKkx9Ro6+ZMdjfLaycgB3/I4fgzHFbRRlBMmj+HOunfqOkPSX1OMlM/NYVinzSigHJVuwkCGCPFX+A1hD6U1KjUBgKmzWxU3ufvFanYRt65xyrbWU3bxSSLVycAUm0qS2F31P+mzI8ZRfyTxZ5Q59CgrjXzAcpgnx2m+FYaQI1lUDcDzqdQrjqFdEsxF4woAE7/xwo5+lkzRv407fYxoh6X2jYTPtF7NRjqgRgSif/hKD0MGaSeHKXCPh6RLhBhB6s+6/ySZv2LcUEJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cMiMiLNoOIlPewxNfwl/fPN6lEF9zr2SD65H7RNYk3k=;
 b=kB+sq9T2wuotPRRI2N8h3J1fjbV1DBMXh8niXWeM1gFNQnwr+rkXejUMueIuYgtDpprlkY4dZAor66fIlaycU5aRa+JsjC+AjoxNRQO2WCHoHNI0WvR33csN6YeWKmnTfxslycvDTt0OwwtftwFuWAn+vPom15eU7PBa7ToTRTFJww1/hQZDXsPa81yV03aWHaHP06PwX9dPN8CJtWe1vr4XSXeQ3nvx/kidw6mcZUhDvTglWMnfS902TS6vAqZYQf6W5nxlCPlEGB/k2U/IaRrl1pIRiiYmdBExAjRsZQI6+XB63WzwxMRzqTlRCaAeR+bkQZ5BqO3EeYLh7C73+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cMiMiLNoOIlPewxNfwl/fPN6lEF9zr2SD65H7RNYk3k=;
 b=Mq4n/F+tErMiKCSTmk6ldb6P10uaLSafLEE3usdHT5UfbzD89xr8fcvKFEFr6DOJFrVHF6xlB+N9qJ7QI96kngyAItZEYukaJgU4rk2pKA0gIDntmmQbgb5CEb5/870RIUsFYgPOgDqm3SslY0GSgNf+1yToCn5eXo4tQwAFLIdcoTvluGxCsc26I15fR/5ak4ZG9k5vxZaUgtuvJ41E95yPZ4BbnUEBcIEmvUpR89diUqJdWzEjtEnDfM9UoBkKyMlqauMdE0VexvteAqzkY80fOZ8nrmZq5kCap/LenwFW/JSNn6nKimIBD98YQiI6pYXCc9lpGy3cDOinR31c0Q==
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com (2603:10b6:a03:478::7)
 by CY8PR12MB7220.namprd12.prod.outlook.com (2603:10b6:930:58::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 07:22:24 +0000
Received: from SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6]) by SJ0PR12MB6806.namprd12.prod.outlook.com
 ([fe80::3981:4d43:82f5:adf6%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 07:22:24 +0000
From: Parav Pandit <parav@nvidia.com>
To: Joe Hattori <hattorij@google.com>, "virtio-comment@lists.linux.dev"
	<virtio-comment@lists.linux.dev>
CC: "keiichiw@google.com" <keiichiw@google.com>
Subject: RE: [PATCH] virtqueue: require a driver memory barrier before reading
 used buffers
Thread-Topic: [PATCH] virtqueue: require a driver memory barrier before
 reading used buffers
Thread-Index: AQHdiTO1FafREilpqkez7oiDcP4Sm7dXbYnw
Date: Fri, 11 Dec 2026 07:22:23 +0000
Message-ID:
 <SJ0PR12MB68067380B185F4709F2910DADC532@SJ0PR12MB6806.namprd12.prod.outlook.com>
References: <20261211055004.115165-1-hattorij@google.com>
In-Reply-To: <20261211055004.115165-1-hattorij@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB6806:EE_|CY8PR12MB7220:EE_
x-ms-office365-filtering-correlation-id: d1521826-edfe-4803-dfd5-08df57578091
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261028144727099003|261021121427099003|10067099003|261026140227099003|261102123227099003|261022105027099003;
x-microsoft-antispam-message-info:
 6skL4n5PRPcrZaS2CqgeEZUSTTxDDtIwxIIe518pMLpTDU9mqzsXbBrgDi5sZTnHFj2aiDxHdxb+p7RYYKIKww1a9Zza2SUEuA/y/0/IThl/pQHZLPaBjIgg42MhqoOooe8LrzXJzQHAJb9GXYzL3OJUXKMj5MSOz8Pusom3hIQeCfO9Im3UXzPGSOjcu7icCt8x7o1jE0Km/Yco1/t9WQK6UwrLci5nnXJI+6ti3tRsRwCs3AY71RRoK+A+GY5ZmqTqso97qrOd4yp/I3ueKKsemlBvy4iyg/wX3FwgsM5YZ/xzHPnp0SBlTTwb1Muf+19Qk7WW5Sw9FtIuyWcjaEz3LMMtsajb7hxdyRXgFngmu03VsHKcnXPSVpSIdYL+pK0KzzNDOSqb3UPjotmaevJ4zgVkVyIa0FLFE+zgdDjRwkZyfYdWiMdRuNVG67NEqaD725hjcfdq3PsgHHE8ziZQxDVwxRKFxCGa+pYuIMyayj/sCTYkyNgwbUQ5GB3OfS0jMUOU3tqbV6wLpWVDABKQ1rb0kU7KEBRKaeWEoz+Dn5QDl8bvRGlr8tPZJVZiDCX1M28UqI6+3HuzCpyhpk5DRv3siQo4feAbo+BT4BjG4/iKpTK4bOC2TzU+K07FpUtdUD+GIDKwuvYc5k+2pHTBpz//s1XySWBD1fedI3iAa0mUZEzw5lgY6A8gGBguEX6HoTiq4t5OdCW6QHVRMDz0yh7e4WzF47CTurAf1uI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6806.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(10067099003)(261026140227099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?gU7gUZ4C1xyy2y4qRUgBfC5fYzQjryxr5DwSb4YkNnRawc/htHvI9n0QYtJ2?=
 =?us-ascii?Q?1gcZLAuil9qdgyXi6HV7sL08CE2Oce5vG7pSpc6yaupkZGU09Zztm2/y608u?=
 =?us-ascii?Q?fW8DAZVTRKjWDjdyXsCYT1NDUpFnTmGf7B2EVxJ8Tz6hMQII/MRjej7Ri324?=
 =?us-ascii?Q?sz3afeSec8D3TI/v8AukCTpHuDuEhgHAPakF2doL60m/UzRxWqHxRVCv7slV?=
 =?us-ascii?Q?eDF7oCCTl1jttGnl2k1ph+UyhPwcRo4/a0Cg3AufW2EZI3qPykvfdGDis0jY?=
 =?us-ascii?Q?exNF23sRt+hJeP5buDhcl3job7YggVM6VHkjdbcScbmI5Zdwj90AJtKY6Dzg?=
 =?us-ascii?Q?kY4RvuYDKzMcjiCSRzIqZb5mmbVDd0N/Dsg4PUaLp0nsWyWQjpvwktItZpQ3?=
 =?us-ascii?Q?khFd4hfop+vEttiSlpsdH5eE3u8UcCf+jaFrC4yq8MhUeQ9n2GfdyN1/60sG?=
 =?us-ascii?Q?2yNHnavMvgNpiHz8/iv9VVG3CB8eMJr4WoaBk7eOOUeVBGrrUiKkzUh8mv+r?=
 =?us-ascii?Q?TxJoHsnqWxEyFfRCDcZkRYCThyYhE+xj4lOrTcrafJLCZnGUkTP9PE1guczx?=
 =?us-ascii?Q?x7U8eOfU65QIWZsuoimfBaHwiHsGwyaFuaYELdLGwhvt1sFerUh/zaZ3ESGF?=
 =?us-ascii?Q?lc2TD49Rd21DU3ZdcwUmu0TrqbeOeSoV6vjh9jUzZRaMWoRU8oDDC3DANspt?=
 =?us-ascii?Q?SEDXlD2/nDUwyZ2RtYNYuptjIATI9ANMIoWT0PP32SHkAZSMIVNpR/KBJh0w?=
 =?us-ascii?Q?zttDRQUDuY4cLbervnuhKXFC6/Dj5VoQn+KzTpvfllwrVYOZ4izRmzfY09aF?=
 =?us-ascii?Q?htw7TFxRHDxksuhny8amar6Ja/l86NiUHv3++sd/QnBagUhziSYp7VFLV9NJ?=
 =?us-ascii?Q?m9x2MOtV3cnTNSPlRMvqv6MhChR5EOAkHDkt8wKit8W+L647hYrXkSocqozE?=
 =?us-ascii?Q?qHVQIGCV3uQowsAye+N7A8TpP/8LuuTH5cflIqV0K2h2J/b4VAerRlfmnuIt?=
 =?us-ascii?Q?+SSPuNjuVgk1ybOkc+tCKkQSETZRuC8zTtK/Lt6Gn/nx5I3CLu5sfbfFmOAP?=
 =?us-ascii?Q?59J/OKdQcVxZJH2ilfXHexTd6iOnCzI9tmr89HWQZSTL8k5bZoTUXCSh4WrB?=
 =?us-ascii?Q?CfEg6asma5iZwHfyoM3UReluV2PVulKIce+AVzsuELKS4kGHFurxlPlRYcyy?=
 =?us-ascii?Q?LEdAl/jty+/jmJ/3s04XgStq4QuHQWLQxvWvzhfGcTrLvrHt9qx5clwest8f?=
 =?us-ascii?Q?lvYLeTxcYigbNkfteYWtFcRvQWqxDdCixU6k9y4NfnKp6BhkJidoBN392nAG?=
 =?us-ascii?Q?/gIfP5Pd6GE2GDWSVl6ZgHIADsNwdWsWtSuD/lqLJuKTkg3xzWwtQJB3X0dj?=
 =?us-ascii?Q?woP8a2OihJWAHM0f3Kz65IrY79toUDfhlYcUVhQUozeevrrDVx7rhutcfOKE?=
 =?us-ascii?Q?Z+1kVAT2oAHXGC9BSt9oTZzaUJpkVhIFnjfBO38XEURxUmjI/hsFl4vINFQa?=
 =?us-ascii?Q?CyRjlwsM7oBOEkKtUZN8ogFAK5mFURtABl3qBrlnWTtYSjTQWoqvxcuyDLox?=
 =?us-ascii?Q?OvOR2wxSzoH3bc39VLrmObl5gLXlRi0PPZPYfVd7p5debFxEwkSw83FNV71i?=
 =?us-ascii?Q?7B5V5P1H6yTXkn27SMbMYanoyWFoHaNya3pDPr5bwyqEIpc1Z3xKeZIZnVuV?=
 =?us-ascii?Q?ZOOJjZnIBIvty6XapInOgdDHfRpPgMn8Eh5x9dCysKUstWIj?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6806.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1521826-edfe-4803-dfd5-08df57578091
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:22:24.0126
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DYxX7vOZ3U6lGPkRmTHqFoCkgJLZ9ExZseN9EPtiA1Mjg8neolDINmGVqIF4aQ2jrYslGb6A5j5WMbsOJC7o+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7220



> From: Joe Hattori <hattorij@google.com>
> Sent: 11 December 2026 11:20 AM
> To: virtio-comment@lists.linux.dev
> Cc: keiichiw@google.com; hattorij@google.com
> Subject: [PATCH] virtqueue: require a driver memory barrier before readin=
g used buffers
>=20
> The spec requires driver memory barriers when making buffers available,
> but not when receiving used buffers. Without a barrier after reading the
> used idx (split) or the flags of a used descriptor (packed), the driver
> can read a stale used entry or stale buffer contents.
>=20
> Add this requirement for both ring layouts, and add the missing rmb() to
> the split example, matching read_memory_barrier() in the packed example.
>=20
> Signed-off-by: Joe Hattori <hattorij@google.com>
> ---
>  conformance.tex | 1 +
>  packed-ring.tex | 6 ++++++
>  split-ring.tex  | 6 ++++++
>  3 files changed, 13 insertions(+)
>=20
> diff --git a/conformance.tex b/conformance.tex
> index 9af31e2..d10d093 100644
> --- a/conformance.tex
> +++ b/conformance.tex
> @@ -101,6 +101,7 @@ \section{Conformance Targets}\label{sec:Conformance /=
 Conformance Targets}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / The Virtqueue Descriptor Table / Indirect
> Descriptors}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Supplying Buffers to The Device / Updating flags}
>  \item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Supplying Buffers to The Device / Sending Available
> Buffer Notifications}
> +\item \ref{drivernormative:Basic Facilities of a Virtio Device / Packed =
Virtqueues / Receiving Used Buffers From The Device}
>  \item \ref{drivernormative:General Initialization And Device Operation /=
 Device Initialization}
>  \item \ref{drivernormative:General Initialization And Device Operation /=
 Device Cleanup}
>  \item \ref{drivernormative:Reserved Feature Bits}
> diff --git a/packed-ring.tex b/packed-ring.tex
> index 3ee55a1..43e0554 100644
> --- a/packed-ring.tex
> +++ b/packed-ring.tex
> @@ -729,3 +729,9 @@ \subsection{Receiving Used Buffers From The Device}\l=
abel{sec:Basic Facilities o
>          process_buffer(d);
>  }
>  \end{lstlisting}
> +
> +\drivernormative{\subsubsection}{Receiving Used Buffers From The Device}=
{Basic Facilities of a Virtio Device / Packed Virtqueues /
> Receiving Used Buffers From The Device}
> +The driver MUST perform a suitable memory barrier after reading
> +\field{flags} of a used descriptor and before reading its \field{id}
> +or \field{len} or the buffers it refers to, to ensure it sees the
> +data the device wrote before updating \field{flags}.

Since the driver also can update the flags, a minor edit below reads more e=
xplicit to me.


The driver MUST perform a suitable memory barrier after reading
\field{flags} of a used descriptor and before reading its \field{id}
or \field{len} or the buffers it refers to, to ensure it sees the
data the device wrote before the device wrote \field{flags}.


> diff --git a/split-ring.tex b/split-ring.tex
> index de94038..27a1c9b 100644
> --- a/split-ring.tex
> +++ b/split-ring.tex
> @@ -473,6 +473,11 @@ \subsubsection{Legacy Interface: The Virtqueue Used
>  The driver MUST NOT make assumptions about data in device-writable buffe=
rs
>  beyond the first \field{len} bytes, and SHOULD ignore this data.
>=20
> +The driver MUST perform a suitable memory barrier after reading the used
> +\field{idx} and before reading the used ring entries or the buffers they
> +refer to, to ensure it sees the data the device wrote before updating
> +the used \field{idx}.
> +
>  \subsection{In-order use of descriptors}
>  \label{sec:Basic Facilities of a Virtio Device / Virtqueues / In-order u=
se of descriptors}
>=20
> @@ -728,6 +733,7 @@ \subsection{Receiving Used Buffers From The Device}\l=
abel{sec:Basic Facilities o
>                  virtq_disable_used_buffer_notifications(vq);
>          }
>=20
> +        rmb();
>          struct virtq_used_elem *e =3D virtq.used->ring[vq->last_seen_use=
d%vsz];
>          process_buffer(e);
>          vq->last_seen_used++;
> --
> 2.56.1.987.g2ec0ab4260-goog
>=20

Reviewed-by: Parav Pandit <parav@nvidia.com>
